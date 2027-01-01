#include "chatdatabasebackup.h"
#include "chathistory.h"
#include "datamigration.h"
#include "documentarchive.h"

#include <QFile>
#include <QDir>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSqlError>
#include <QSqlQuery>
#include <QTemporaryDir>
#include <QTest>
#include <QUuid>

namespace
{
class TestDatabase
{
public:
    explicit TestDatabase(const QString &path)
        : name(QUuid::createUuid().toString()), database(QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), name))
    {
        database.setConnectOptions(QStringLiteral("QSQLITE_OPEN_URI"));
        database.setDatabaseName(path);
    }

    ~TestDatabase()
    {
        database = {};
        QSqlDatabase::removeDatabase(name);
    }

    const QString name;
    QSqlDatabase database;
};

void exec(QSqlQuery &query, const QString &sql)
{
    QVERIFY2(query.exec(sql), qPrintable(query.lastError().text()));
}

void createSchema(QSqlQuery &query, const QString &reasoningColumn)
{
    exec(query, QStringLiteral("CREATE TABLE conversations(character_id TEXT PRIMARY KEY, context_json TEXT NOT NULL, "
                               "request_context_json TEXT NOT NULL, updated_at TEXT NOT NULL)"));
    exec(query, QStringLiteral("CREATE TABLE chat_messages(character_id TEXT NOT NULL, sequence INTEGER NOT NULL, "
                               "kind TEXT NOT NULL, text TEXT NOT NULL, %1 created_at TEXT NOT NULL, "
                               "UNIQUE(character_id, sequence))").arg(reasoningColumn));
}

QByteArray contents(const QString &path)
{
    QFile file(path);
    return file.open(QIODevice::ReadOnly) ? file.readAll() : QByteArray();
}
}

class ChatBackupTest : public QObject
{
    Q_OBJECT

private slots:
    void restoresBackup_data();
    void restoresBackup();
    void opensOlderLiveDatabase();
    void damagedBackupPreservesChat();
    void appendsAndPagesWithoutRewriting();
    void selectsStaleCompletedTurnsForReview();
    void searchesHistoryAndRestoresPinnedMessages();
    void forksConversationsAtAnAnchorAndRestoresBranches();
    void compressesOlderContextAndKeepsItInsideTheBranchCutoff();
    void migratesBetweenDirectoriesAndRejectsDamage();
};

void ChatBackupTest::compressesOlderContextAndKeepsItInsideTheBranchCutoff()
{
    QTemporaryDir directory;
    TestDatabase fixture(directory.filePath(QStringLiteral("live.sqlite3")));
    QVERIFY(fixture.database.open());
    QSqlQuery query(fixture.database);
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    const auto owner = QStringLiteral("role");
    const auto stamp = QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
    const auto item = [&stamp](const QString &kind, const QString &text) {
        return QVariantMap{{QStringLiteral("kind"), kind}, {QStringLiteral("text"), text}, {QStringLiteral("time"), stamp}};
    };
    const auto safe = [](const QString &text) { return !text.contains(QStringLiteral("private-fixture")); };
    QJsonArray context;
    QVariantList transcript;
    for (int turn = 0; turn < 10; ++turn) {
        const auto question = turn == 1 ? QStringLiteral("private-fixture") : QStringLiteral("Question %1").arg(turn);
        const auto answer = QStringLiteral("Explanation %1: %2").arg(turn).arg(QString(300, u'x'));
        transcript.append(item(QStringLiteral("user"), question));
        transcript.append(item(QStringLiteral("assistant"), answer));
        ChatHistory::appendContextTurn(context, question, answer, safe);
    }
    const auto summary = ChatHistory::contextSummary(context);
    QCOMPARE(context.size(), 17);
    QCOMPARE(summary.size(), 1);
    QCOMPARE(summary.first().toObject().value(QStringLiteral("question")).toString(), QStringLiteral("Question 0"));
    const auto excerpt = summary.first().toObject().value(QStringLiteral("answer")).toString();
    QCOMPARE(excerpt.size(), 230);
    QVERIFY(excerpt.endsWith(u'…'));
    QVERIFY(ChatHistory::save(fixture.database, owner, transcript, context, {}).has_value());
    const auto early = ChatHistory::fork(fixture.database, owner, owner, 3, true, QStringLiteral("Before summary cutoff"));
    const auto recent = ChatHistory::fork(fixture.database, owner, owner, 7, true, QStringLiteral("After summary cutoff"));
    QVERIFY(early && recent);

    QVERIFY(query.prepare(QStringLiteral("SELECT context_json FROM conversations WHERE character_id=?")));
    query.bindValue(0, *early);
    QVERIFY(query.exec() && query.next());
    const auto earlyContext = QJsonDocument::fromJson(query.value(0).toByteArray()).array();
    QVERIFY(earlyContext.isEmpty());
    query.finish();
    query.bindValue(0, *recent);
    QVERIFY(query.exec() && query.next());
    const auto recentContext = QJsonDocument::fromJson(query.value(0).toByteArray()).array();
    QCOMPARE(ChatHistory::contextSummary(recentContext), summary);
    QCOMPARE(recentContext.size(), 5);
    query.finish();
    QCOMPARE(ChatHistory::page(fixture.database, owner, 80)->entries.size(), 20);

    QJsonArray longContext;
    const QString longMessage(4000, u'测');
    for (int turn = 0; turn < 15; ++turn)
        ChatHistory::appendContextTurn(longContext, longMessage, longMessage, safe);
    QCOMPARE(longContext.size(), 7);
    QCOMPARE(ChatHistory::contextSummary(longContext).size(), 8);
}

void ChatBackupTest::forksConversationsAtAnAnchorAndRestoresBranches()
{
    QTemporaryDir directory;
    TestDatabase fixture(directory.filePath(QStringLiteral("live.sqlite3")));
    QVERIFY(fixture.database.open());
    QSqlQuery query(fixture.database);
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    const QString owner = QStringLiteral("role");
    const QString stamp = QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
    const auto user = QStringLiteral("user");
    const auto assistant = QStringLiteral("assistant");
    const auto item = [&](const QString &kind, const QString &text) {
        return QVariantMap{{QStringLiteral("kind"), kind}, {QStringLiteral("text"), text}, {QStringLiteral("time"), stamp}};
    };
    const auto message = [](const QString &role, const QString &text) {
        return QJsonObject{{QStringLiteral("role"), role}, {QStringLiteral("content"), text}};
    };
    const auto first = QStringLiteral("Explain Qt layouts.");
    const auto answer = QStringLiteral("Layouts assign geometry to child elements.");
    const auto second = QStringLiteral("What are anchor margins?");
    const auto secondAnswer = QStringLiteral("They set spacing from an anchor line.");
    const QJsonArray history{message(user, first), message(assistant, answer), message(user, second), message(assistant, secondAnswer)};
    QVERIFY(ChatHistory::save(fixture.database, owner, {item(user, first), item(assistant, answer),
        item(user, second), item(assistant, secondAnswer)}, history, {}).has_value());
    QVERIFY(ChatHistory::setPinned(fixture.database, owner, 1, true));
    QVERIFY(ChatHistory::setPinned(fixture.database, owner, 3, true));
    QVERIFY(!ChatHistory::fork(fixture.database, owner, owner, 99, true, QStringLiteral("Missing")).has_value());
    const auto branch = ChatHistory::fork(fixture.database, owner, owner, 2, false, QStringLiteral("Edited follow-up"));
    QVERIFY(branch.has_value());
    QCOMPARE(ChatHistory::branchOwner(fixture.database, *branch), owner);
    QCOMPARE(ChatHistory::page(fixture.database, *branch, 20)->entries.size(), 2);
    QCOMPARE(ChatHistory::page(fixture.database, owner, 20)->entries.size(), 4);
    QCOMPARE(ChatHistory::pins(fixture.database, *branch).size(), 1);
    QVERIFY(query.prepare(QStringLiteral("SELECT context_json FROM conversations WHERE character_id=?")));
    query.addBindValue(*branch);
    QVERIFY(query.exec() && query.next());
    QCOMPARE(QJsonDocument::fromJson(query.value(0).toByteArray()).array(), QJsonArray({message(user, first), message(assistant, answer)}));
    query.finish();
    QVERIFY(ChatHistory::save(fixture.database, *branch, {item(user, QStringLiteral("New branch question"))}, {}, {}).has_value());
    const auto search = ChatHistory::search(fixture.database, owner, QStringLiteral("branch question"), 0);
    QVERIFY(search && search->size() == 1);
    QCOMPARE(search->first().toMap().value(QStringLiteral("branchTitle")).toString(), QStringLiteral("Edited follow-up"));
    QVERIFY(ChatHistory::renameBranch(fixture.database, owner, *branch, QStringLiteral("Updated title")));
    const auto child = ChatHistory::fork(fixture.database, owner, *branch, 2, true, QStringLiteral("Child"));
    QVERIFY(child.has_value());
    QVERIFY(!ChatHistory::deleteBranch(fixture.database, QStringLiteral("another-role"), *branch));
    const auto backup = directory.filePath(QStringLiteral("saved.sqlite3"));
    QVERIFY(ChatDatabaseBackup::save(fixture.database, backup));
    QVERIFY(ChatHistory::deleteBranch(fixture.database, owner, *branch));
    QCOMPARE(ChatHistory::page(fixture.database, *child, 20)->entries.size(), 3);
    QVERIFY(ChatDatabaseBackup::restore(fixture.database, backup, directory.filePath(QStringLiteral("previous.sqlite3"))));
    QCOMPARE(ChatHistory::branches(fixture.database, owner).size(), 2);
    QCOMPARE(ChatHistory::pins(fixture.database, *branch).size(), 1);
}

void ChatBackupTest::searchesHistoryAndRestoresPinnedMessages()
{
    QTemporaryDir directory;
    const auto path = directory.filePath(QStringLiteral("live.sqlite3"));
    TestDatabase fixture(path);
    QVERIFY(fixture.database.open());
    QSqlQuery query(fixture.database);
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    const auto owner = QStringLiteral("role-a");
    const auto other = QStringLiteral("role-b");
    const auto time = QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
    const auto entry = [&](const QString &kind, const QString &message) {
        return QVariantMap{{QStringLiteral("kind"), kind}, {QStringLiteral("text"), message}, {QStringLiteral("time"), time}};
    };
    const QVariantList source{entry(QStringLiteral("user"), QStringLiteral("Compare Qt layouts and anchor behavior.")),
        entry(QStringLiteral("assistant"), QStringLiteral("A Qt layout assigns size to its children.")),
        entry(QStringLiteral("local-assistant"), QStringLiteral("Local notes about Qt layouts.")),
        entry(QStringLiteral("note"), QStringLiteral("Qt layout operation complete."))};
    QVERIFY(ChatHistory::save(fixture.database, owner, source, {}, {}).has_value());
    QVERIFY(ChatHistory::save(fixture.database, other, {entry(QStringLiteral("user"), QStringLiteral("Qt layout margins."))}, {}, {}).has_value());

    const auto history = ChatHistory::search(fixture.database, owner, QStringLiteral("Qt Layout"), 0);
    QVERIFY(history.has_value());
    QCOMPARE(history->size(), 3);
    const auto all = ChatHistory::search(fixture.database, {}, QStringLiteral("Qt Layout"), 0);
    QVERIFY(all.has_value());
    QCOMPARE(all->size(), 4);
    const auto literal = ChatHistory::search(fixture.database, owner, QStringLiteral("%'_"), 0);
    QVERIFY(literal && literal->isEmpty());
    const auto around = ChatHistory::around(fixture.database, owner, 1, 1);
    QVERIFY(around.has_value());
    QCOMPARE(around->size(), 3);
    QCOMPARE(around->at(1).toMap().value(QStringLiteral("sequence")).toInt(), 1);
    QVERIFY(!ChatHistory::around(fixture.database, owner, 11, 1).has_value());

    QVERIFY(ChatHistory::setPinned(fixture.database, owner, 0, true));
    QVERIFY(ChatHistory::setPinned(fixture.database, owner, 0, true));
    QVERIFY(ChatHistory::setPinned(fixture.database, owner, 2, true));
    QVERIFY(!ChatHistory::setPinned(fixture.database, owner, 3, true));
    QCOMPARE(ChatHistory::pins(fixture.database, owner).size(), 2);
    for (const auto &pin : ChatHistory::pins(fixture.database, owner)) {
        const auto row = pin.toMap();
        QCOMPARE(row.value(QStringLiteral("context")).toBool(), row.value(QStringLiteral("sequence")).toInt() == 0);
    }
    QVERIFY(ChatHistory::pins(fixture.database, other).isEmpty());

    const auto snapshot = directory.filePath(QStringLiteral("snapshot.sqlite3"));
    QVERIFY(ChatDatabaseBackup::save(fixture.database, snapshot));
    QVERIFY(ChatHistory::clear(fixture.database, owner));
    QVERIFY(ChatHistory::pins(fixture.database, owner).isEmpty());
    QVERIFY(ChatDatabaseBackup::restore(fixture.database, snapshot, directory.filePath(QStringLiteral("old.sqlite3"))));
    QCOMPARE(ChatHistory::pins(fixture.database, owner).size(), 2);
    QVERIFY(ChatHistory::save(fixture.database, owner, {}, {}, {}, 2).has_value());
    QCOMPARE(ChatHistory::pins(fixture.database, owner).size(), 1);
}

void ChatBackupTest::restoresBackup_data()
{
    QTest::addColumn<QString>("reasoningColumn");
    QTest::addColumn<QString>("reasoningValue");
    QTest::addColumn<QString>("expectedReasoning");
    QTest::newRow("legacy_missing_column") << QString() << QString() << QString();
    QTest::newRow("legacy_null_reasoning") << QStringLiteral("reasoning TEXT,") << QStringLiteral("NULL,") << QString();
    QTest::newRow("modern_reasoning") << QStringLiteral("reasoning TEXT NOT NULL,")
        << QStringLiteral("'kept reasoning',") << QStringLiteral("kept reasoning");
}

void ChatBackupTest::restoresBackup()
{
    QFETCH(QString, reasoningColumn);
    QFETCH(QString, reasoningValue);
    QFETCH(QString, expectedReasoning);

    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const QString backup = directory.filePath(QStringLiteral("backup #1.sqlite3"));
    const QString previous = directory.filePath(QStringLiteral("previous.sqlite3"));
    {
        TestDatabase source(backup);
        QVERIFY(source.database.open());
        QSqlQuery query(source.database);
        createSchema(query, reasoningColumn);
        exec(query, QStringLiteral("INSERT INTO conversations VALUES ('pet','[]','[]','legacy')"));
        exec(query, QStringLiteral("INSERT INTO chat_messages VALUES ('pet',1,'assistant','saved chat',%1 'legacy')")
                        .arg(reasoningValue));
    }
    const auto originalBackup = contents(backup);
    QVERIFY(!originalBackup.isEmpty());

    TestDatabase live(directory.filePath(QStringLiteral("live.sqlite3")));
    QVERIFY(live.database.open());
    QSqlQuery query(live.database);
    exec(query, QStringLiteral("PRAGMA journal_mode=WAL"));
    query.finish();
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    exec(query, QStringLiteral("INSERT INTO conversations VALUES ('pet','[]','[]','today')"));
    exec(query, QStringLiteral("INSERT INTO chat_messages VALUES ('pet',0,'user','current chat','','today')"));
    exec(query, QStringLiteral("CREATE TRIGGER reject_restore BEFORE INSERT ON chat_messages "
                               "WHEN NEW.text='saved chat' BEGIN SELECT RAISE(ABORT,'fixture'); END"));

    QVERIFY(!ChatDatabaseBackup::restore(live.database, backup, previous));
    QVERIFY(QFile::exists(previous));
    exec(query, QStringLiteral("SELECT text FROM chat_messages"));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toString(), QStringLiteral("current chat"));
    query.finish();
    exec(query, QStringLiteral("DROP TRIGGER reject_restore"));

    QVERIFY(ChatDatabaseBackup::restore(live.database, backup, previous));
    exec(query, QStringLiteral("SELECT sequence, text, reasoning FROM chat_messages"));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toInt(), 1);
    QCOMPARE(query.value(1).toString(), QStringLiteral("saved chat"));
    QCOMPARE(query.value(2).toString(), expectedReasoning);
    QVERIFY(!query.value(2).isNull());
    QVERIFY(!query.next());
    query.finish();
    QCOMPARE(contents(backup), originalBackup);

    TestDatabase saved(previous);
    QVERIFY(saved.database.open());
    QSqlQuery snapshot(saved.database);
    exec(snapshot, QStringLiteral("SELECT text FROM chat_messages"));
    QVERIFY(snapshot.next());
    QCOMPARE(snapshot.value(0).toString(), QStringLiteral("current chat"));
}

void ChatBackupTest::damagedBackupPreservesChat()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const QString livePath = directory.filePath(QStringLiteral("live.sqlite3"));
    const QString damaged = directory.filePath(QStringLiteral("damaged.sqlite3"));
    const QString previous = directory.filePath(QStringLiteral("previous.sqlite3"));
    QFile file(damaged);
    QVERIFY(file.open(QIODevice::WriteOnly));
    QCOMPARE(file.write("plain text"), qint64(10));
    file.close();

    TestDatabase live(livePath);
    QVERIFY(live.database.open());
    QSqlQuery query(live.database);
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    exec(query, QStringLiteral("INSERT INTO conversations VALUES ('pet','[]','[]','today')"));
    exec(query, QStringLiteral("INSERT INTO chat_messages VALUES ('pet',0,'user','current chat','','today')"));
    QVERIFY(!ChatDatabaseBackup::save(live.database, livePath));
    QVERIFY(!ChatDatabaseBackup::restore(live.database, damaged, previous));
    QVERIFY(!ChatDatabaseBackup::restore(live.database, livePath, previous));
    QVERIFY(!QFile::exists(previous));
    exec(query, QStringLiteral("SELECT text FROM chat_messages"));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toString(), QStringLiteral("current chat"));
}

void ChatBackupTest::opensOlderLiveDatabase()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    TestDatabase live(directory.filePath(QStringLiteral("old-live.sqlite3")));
    QVERIFY(live.database.open());
    QSqlQuery query(live.database);
    createSchema(query, {});
    exec(query, QStringLiteral("INSERT INTO conversations VALUES ('pet','[]','[]','old')"));
    exec(query, QStringLiteral("INSERT INTO chat_messages VALUES ('pet',0,'user','old chat','old')"));
    QVERIFY(ChatDatabaseBackup::ensureReasoningColumn(live.database));
    QVERIFY(ChatDatabaseBackup::ensureReasoningColumn(live.database));
    exec(query, QStringLiteral("SELECT text, reasoning FROM chat_messages"));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toString(), QStringLiteral("old chat"));
    QCOMPARE(query.value(1).toString(), QString());
    QVERIFY(!query.value(1).isNull());
}

void ChatBackupTest::appendsAndPagesWithoutRewriting()
{
    QTemporaryDir directory;
    TestDatabase live(directory.filePath(QStringLiteral("history.sqlite3")));
    QVERIFY(live.database.open());
    QSqlQuery query(live.database);
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    QVariantList messages;
    for (int index = 0; index < 200; ++index)
        messages.append(QVariantMap{{QStringLiteral("kind"), QStringLiteral("assistant")},
            {QStringLiteral("text"), QString::number(index)}, {QStringLiteral("time"), QStringLiteral("fixture")}});
    const QVariantList evidence{QVariantMap{{QStringLiteral("source"), QStringLiteral("manual.pdf p. 3")},
                                            {QStringLiteral("excerpt"), QStringLiteral("verified source text")}}};
    auto answer = messages.first().toMap();
    answer.insert(QStringLiteral("evidence"), evidence);
    messages[0] = answer;
    QVERIFY(ChatHistory::save(live.database, QStringLiteral("pet"), messages, {}, {}));
    exec(query, QStringLiteral("CREATE TRIGGER reject_delete BEFORE DELETE ON chat_messages BEGIN SELECT RAISE(ABORT,'fixture'); END"));
    const auto first = ChatHistory::save(live.database, QStringLiteral("pet"), {messages.last()}, {}, {});
    QVERIFY(first);
    QCOMPARE(*first, qint64(200));
    const auto recent = ChatHistory::page(live.database, QStringLiteral("pet"), 80);
    QVERIFY(recent && recent->hasOlder);
    QCOMPARE(recent->entries.size(), 80);
    QCOMPARE(recent->entries.first().toMap().value(QStringLiteral("sequence")).toLongLong(), qint64(121));
    const auto earlier = ChatHistory::page(live.database, QStringLiteral("pet"), 80, 121);
    QVERIFY(earlier && earlier->hasOlder);
    QCOMPARE(earlier->entries.first().toMap().value(QStringLiteral("sequence")).toLongLong(), qint64(41));
    const auto oldest = ChatHistory::page(live.database, QStringLiteral("pet"), 80, 41);
    QVERIFY(oldest && !oldest->hasOlder);
    QCOMPARE(oldest->entries.size(), 41);
    QCOMPARE(oldest->entries.first().toMap().value(QStringLiteral("evidence")).toList(), evidence);
    const auto backup = directory.filePath(QStringLiteral("history-backup.sqlite3"));
    QVERIFY(ChatDatabaseBackup::save(live.database, backup));
    TestDatabase copy(backup);
    QVERIFY(copy.database.open());
    const auto copied = ChatHistory::page(copy.database, QStringLiteral("pet"), 80, 41);
    QVERIFY(copied);
    QCOMPARE(copied->entries.first().toMap().value(QStringLiteral("evidence")).toList(), evidence);
    QVERIFY(!ChatHistory::clear(live.database, QStringLiteral("pet")));
    exec(query, QStringLiteral("DROP TRIGGER reject_delete"));
    QVERIFY(ChatHistory::clear(live.database, QStringLiteral("pet")));
    QVERIFY(ChatHistory::page(live.database, QStringLiteral("pet"), 80)->entries.isEmpty());
}

void ChatBackupTest::selectsStaleCompletedTurnsForReview()
{
    QTemporaryDir directory;
    TestDatabase live(directory.filePath(QStringLiteral("review-chat.sqlite3")));
    QVERIFY(live.database.open());
    QSqlQuery query(live.database);
    createSchema(query, QStringLiteral("reasoning TEXT NOT NULL,"));
    const auto now = QDateTime::currentDateTimeUtc();
    const auto time = [&now](int days) { return now.addDays(days).toString(Qt::ISODate); };
    const auto message = [&time](const QString &kind, const QString &text, int days) {
        return QVariantMap{{QStringLiteral("kind"), kind}, {QStringLiteral("text"), text},
            {QStringLiteral("time"), time(days)}};
    };
    const auto user = QStringLiteral("user");
    const auto assistant = QStringLiteral("assistant");
    QVERIFY(ChatHistory::save(live.database, QStringLiteral("pet"), {
        message(user, QStringLiteral("What is an index?"), -14),
        message(assistant, QStringLiteral("An older explanation."), -14),
        message(user, QStringLiteral("How does WAL work?"), -13),
        message(assistant, QStringLiteral("A log records changes before checkpointing."), -13),
        message(user, QStringLiteral("What is an index？"), -1),
        message(assistant, QStringLiteral("A newer explanation."), -1),
        message(user, QStringLiteral("What happens when a request is canceled?"), -1)}, {}, {}));
    const auto turns = ChatHistory::reviewTurns(live.database, QStringLiteral("pet"), now.addDays(-7));
    QCOMPARE(turns.size(), 1);
    QCOMPARE(turns.first().question, QStringLiteral("How does WAL work?"));
    QCOMPARE(turns.first().answer, QStringLiteral("A log records changes before checkpointing."));
    QVERIFY(ChatHistory::reviewTurns(live.database, QStringLiteral("another-character"), now).isEmpty());
}

void ChatBackupTest::migratesBetweenDirectoriesAndRejectsDamage()
{
    QTemporaryDir isolated;
    QVERIFY(isolated.isValid());
    const QString secondVolume = qEnvironmentVariable("STUDYCOMPANION_MIGRATION_TEST_TARGET");
    QTemporaryDir destination(secondVolume.isEmpty() ? isolated.filePath(QStringLiteral("destination-XXXXXX"))
        : QDir(secondVolume).filePath(QStringLiteral("studycompanion-migration-test-XXXXXX")));
    QVERIFY(destination.isValid());
    const QDir source(isolated.filePath(QStringLiteral("旧电脑/data")));
    const QDir target(destination.filePath(QStringLiteral("新电脑/data")));
    QVERIFY(QDir().mkpath(source.filePath(QStringLiteral("avatars/角色"))));
    QVERIFY(QDir().mkpath(source.filePath(QStringLiteral("backups"))));
    const auto ideSettings = QStringLiteral("cpp-ide/profile/User/settings.json");
    const auto ideExtension = QStringLiteral("cpp-ide/extensions/local.sample/package.json");
    const auto ideLog = QStringLiteral("cpp-ide/profile/logs/editor.log");
    const auto exercise = QStringLiteral("cpp-practice/main.cpp");
    const auto privateSettings = QStringLiteral("studycompanion.ini");
    for (const auto &relative : {ideSettings, ideExtension, ideLog, exercise})
        QVERIFY(QDir().mkpath(QFileInfo(source.filePath(relative)).absolutePath()));
    QVERIFY(QDir().mkpath(target.path()));
    const auto write = [](const QString &path, const QByteArray &bytes) {
        QFile file(path);
        return file.open(QIODevice::WriteOnly) && file.write(bytes) == bytes.size() && file.flush();
    };
    const QString chat = source.filePath(QStringLiteral("studycompanion.sqlite3"));
    const auto fixture = QByteArray("\0\1\2", 3);
    QVERIFY(write(source.filePath(QStringLiteral("avatars/角色/test.bin")), fixture));
    QVERIFY(write(source.filePath(QStringLiteral("backups/earlier.txt")), "exclude"));
    QVERIFY(write(source.filePath(ideSettings), R"({"editor.tabSize": 4})"));
    QVERIFY(write(source.filePath(ideExtension), R"({"name": "sample"})"));
    QVERIFY(write(source.filePath(ideLog), "local log"));
    QVERIFY(write(source.filePath(exercise), "int main() {}"));
    QVERIFY(write(source.filePath(privateSettings), "[voice]\nlastSource=C:/private/recordings\n"));
    QVERIFY(write(target.filePath(QStringLiteral("old.txt")), "preserve"));
    TestDatabase conversation(chat);
    QVERIFY(conversation.database.open());
    QSqlQuery chatQuery(conversation.database);
    exec(chatQuery, QStringLiteral("PRAGMA journal_mode=WAL"));
    chatQuery.finish();
    createSchema(chatQuery, QStringLiteral("reasoning TEXT NOT NULL,"));
    exec(chatQuery, QStringLiteral("INSERT INTO conversations VALUES('pet','[]','[]','old')"));
    exec(chatQuery, QStringLiteral("INSERT INTO chat_messages VALUES('pet',0,'user','wal chat','','old')"));
    TestDatabase knowledge(source.filePath(QStringLiteral("knowledge.sqlite3")));
    QVERIFY(knowledge.database.open());
    QSqlQuery knowledgeQuery(knowledge.database);
    exec(knowledgeQuery, QStringLiteral("PRAGMA journal_mode=WAL"));
    knowledgeQuery.finish();
    exec(knowledgeQuery, QStringLiteral("CREATE TABLE blocks(id INTEGER PRIMARY KEY)"));
    exec(knowledgeQuery, QStringLiteral("CREATE TABLE documents(id INTEGER PRIMARY KEY)"));
    exec(knowledgeQuery, QStringLiteral("CREATE TABLE document_review_pages(body TEXT)"));
    exec(knowledgeQuery, QStringLiteral("INSERT INTO document_review_pages VALUES('pending review')"));
    const auto settings = QByteArray(R"({"format":"StudyCompanion-settings-v1","settings":{"focus/minutes":25}})");
    if (DocumentArchive::encryptedZipAvailable()) {
        const auto encrypted = isolated.filePath(QStringLiteral("私有迁移.zip"));
        const auto password = QStringLiteral("unit-test-backup-fixture-password");
        const auto encryptedResult = DataMigration::exportEncryptedBundle(source.path(), chat, settings, encrypted, password);
        QVERIFY2(encryptedResult.ok, qPrintable(encryptedResult.message));
        QVERIFY(!contents(encrypted).contains("cpp-practice/main.cpp"));
        QVERIFY(!DataMigration::previewEncryptedRestore(encrypted, target.path(), QStringLiteral("wrong password")).result.ok);
        const auto encryptedPreview = DataMigration::previewEncryptedRestore(encrypted, target.path(), password);
        QVERIFY2(encryptedPreview.result.ok, qPrintable(encryptedPreview.result.message));
        QCOMPARE(contents(encryptedPreview.staging->filePath(QStringLiteral("avatars/角色/test.bin"))), fixture);
        const auto drill = DataMigration::rehearseEncryptedRestore(encrypted, target.path(), password);
        QVERIFY2(drill.ok, qPrintable(drill.message));
        QVERIFY(!QFileInfo::exists(DataMigration::pendingPath(target.path())));
        QCOMPARE(contents(target.filePath(QStringLiteral("old.txt"))), QByteArray("preserve"));
        auto damaged = contents(encrypted);
        const auto archiveEnd = damaged.lastIndexOf(QByteArray("PK\x05\x06", 4));
        QVERIFY(archiveEnd > 0);
        damaged.truncate(archiveEnd);
        const auto truncated = isolated.filePath(QStringLiteral("truncated.zip"));
        QVERIFY(write(truncated, damaged));
        QVERIFY(!DataMigration::previewEncryptedRestore(truncated, target.path(), password).result.ok);
    }
    const QString bundle = isolated.filePath(QStringLiteral("portable export"));
    const auto exported = DataMigration::exportBundle(source.path(), chat, settings, bundle);
    QVERIFY2(exported.ok, qPrintable(exported.message));
    const QDir backup(bundle);
    QVERIFY(!QFile::exists(backup.filePath(QStringLiteral("backups/earlier.txt"))));
    QVERIFY(!QFile::exists(backup.filePath(ideLog)));
    QVERIFY(!QFile::exists(backup.filePath(privateSettings)));
    QCOMPARE(contents(backup.filePath(QStringLiteral("migration-settings.json"))), settings);
    const QString asset = backup.filePath(QStringLiteral("avatars/角色/test.bin"));
    QVERIFY(write(asset, "tampered"));
    QVERIFY(!DataMigration::prepareRestore(bundle, target.path()).ok);
    QVERIFY(!QFileInfo::exists(DataMigration::pendingPath(target.path())));
    QCOMPARE(contents(target.filePath(QStringLiteral("old.txt"))), QByteArray("preserve"));
    QVERIFY(write(asset, fixture));
    {
        const auto discarded = DataMigration::previewRestore(bundle, target.path());
        QVERIFY2(discarded.result.ok, qPrintable(discarded.result.message));
        QVERIFY(!QFileInfo::exists(DataMigration::pendingPath(target.path())));
    }
    const auto preview = DataMigration::previewRestore(bundle, target.path());
    QVERIFY2(preview.result.ok, qPrintable(preview.result.message));
    QVERIFY(!QFileInfo::exists(DataMigration::pendingPath(target.path())));
    QVERIFY(write(asset, "changed after preview"));
    const auto prepared = DataMigration::scheduleRestore(preview.staging, target.path());
    QVERIFY2(prepared.ok, qPrintable(prepared.message));
    QCOMPARE(contents(target.filePath(QStringLiteral("old.txt"))), QByteArray("preserve"));
    const auto activated = DataMigration::activateRestore(target.path());
    QVERIFY2(activated.ok, qPrintable(activated.message));
    QCOMPARE(contents(target.filePath(QStringLiteral("avatars/角色/test.bin"))), fixture);
    QCOMPARE(contents(target.filePath(ideSettings)), contents(source.filePath(ideSettings)));
    QCOMPARE(contents(target.filePath(ideExtension)), contents(source.filePath(ideExtension)));
    QCOMPARE(contents(target.filePath(exercise)), contents(source.filePath(exercise)));
    QCOMPARE(contents(target.path() + QStringLiteral(".before-migration/old.txt")), QByteArray("preserve"));
    QCOMPARE(contents(DataMigration::pendingSettings(target.path())), settings);
    TestDatabase restoredChat(target.filePath(QStringLiteral("studycompanion.sqlite3")));
    QVERIFY(restoredChat.database.open());
    QCOMPARE(ChatHistory::page(restoredChat.database, QStringLiteral("pet"), 80)->entries.first().toMap()
        .value(QStringLiteral("text")).toString(), QStringLiteral("wal chat"));
    TestDatabase restoredKnowledge(target.filePath(QStringLiteral("knowledge.sqlite3")));
    QVERIFY(restoredKnowledge.database.open());
    QSqlQuery draft(restoredKnowledge.database);
    exec(draft, QStringLiteral("SELECT body FROM document_review_pages"));
    QVERIFY(draft.next());
    QCOMPARE(draft.value(0).toString(), QStringLiteral("pending review"));
}

QTEST_GUILESS_MAIN(ChatBackupTest)

#include "chat_backup_test.moc"
