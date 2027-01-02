#include "knowledgestore.h"
#include "reviewschedule.h"

#include <QCryptographicHash>
#include <QDateTime>
#include <QDir>
#include <QFileInfo>
#include <QHash>
#include <QIODevice>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRegularExpression>
#include <QSet>
#include <QSqlQuery>
#include <QSqlError>
#include <QThread>
#include <QUuid>

#include <algorithm>
#include <cmath>
#include <cstring>

namespace
{
QString now()
{
    return QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
}

const QString memoryColumns = QStringLiteral("SELECT id,layer,kind,content,source,confidence,active,updated FROM memories ");
const QString memoryEventQuery = QStringLiteral("SELECT id,kind,detail,created FROM events WHERE kind IN "
    "('focus','quiz','correction','preference','project','quiet','accept','decline') ORDER BY id DESC");

QVariantMap memoryEntry(const QSqlQuery &query)
{
    return {{QStringLiteral("id"), QString::number(query.value(0).toLongLong())}, {QStringLiteral("layer"), query.value(1)},
        {QStringLiteral("kind"), query.value(2)}, {QStringLiteral("content"), query.value(3)},
        {QStringLiteral("source"), query.value(4)}, {QStringLiteral("confidence"), query.value(5)},
        {QStringLiteral("active"), query.value(6).toBool()}, {QStringLiteral("updated"), query.value(7)}};
}

QVariantMap memoryEvent(const QSqlQuery &query)
{
    return {{QStringLiteral("id"), QString::number(query.value(0).toLongLong())}, {QStringLiteral("kind"), query.value(1)},
        {QStringLiteral("content"), query.value(2)}, {QStringLiteral("created"), query.value(3)}};
}

QString digest(const QString &text)
{
    return QString::fromLatin1(QCryptographicHash::hash(text.toUtf8(), QCryptographicHash::Sha256).toHex());
}

bool exec(const QSqlDatabase &db, const QString &sql, const QVariantList &values = {})
{
    QSqlQuery query(db);
    if (!query.prepare(sql))
        return false;
    for (const auto &value : values)
        query.addBindValue(value);
    return query.exec();
}

bool hasFtsIndex(const QSqlDatabase &db)
{
    return exec(db, QStringLiteral("SELECT rowid FROM knowledge_fts_v1 WHERE knowledge_fts_v1 MATCH 'probe' LIMIT 0"));
}

const QStringList ftsTriggers{QStringLiteral("knowledge_fts_insert_v1"),
    QStringLiteral("knowledge_fts_delete_v1"), QStringLiteral("knowledge_fts_update_v1")};

bool ftsTriggersPresent(const QSqlDatabase &db)
{
    QSqlQuery query(db);
    return query.exec(QStringLiteral("SELECT count(*) FROM sqlite_master WHERE type='trigger' "
        "AND name IN ('knowledge_fts_insert_v1','knowledge_fts_delete_v1','knowledge_fts_update_v1')"))
        && query.next() && query.value(0).toInt() == ftsTriggers.size();
}

bool initializeFtsIndex(QSqlDatabase &db, bool force = false, qint64 document = 0)
{
    const bool ready = hasFtsIndex(db) && ftsTriggersPresent(db);
    if (ready && !force)
        return true;
    if (!db.transaction())
        return false;
    const auto rebuild = [&] {
        const QVariantList scope = document && ready ? QVariantList{document} : QVariantList{};
        const QString deleteSql = scope.isEmpty() ? QStringLiteral("DELETE FROM knowledge_fts_v1") : QStringLiteral(
            "DELETE FROM knowledge_fts_v1 WHERE rowid IN (SELECT id FROM blocks WHERE document_id=?)");
        const QString select = QStringLiteral("INSERT INTO knowledge_fts_v1(rowid,document,heading,excerpt) "
            "SELECT b.id,d.name,b.heading,b.excerpt FROM blocks b JOIN documents d ON d.id=b.document_id");
        return exec(db, deleteSql, scope) && exec(db, select + (scope.isEmpty() ? QString() : QStringLiteral(" WHERE b.document_id=?")), scope);
    };
    const QStringList statements{
        QStringLiteral("CREATE VIRTUAL TABLE IF NOT EXISTS knowledge_fts_v1 USING fts5(document,heading,excerpt,tokenize='trigram')"),
        QStringLiteral("CREATE TRIGGER IF NOT EXISTS knowledge_fts_insert_v1 AFTER INSERT ON blocks BEGIN "
                       "INSERT INTO knowledge_fts_v1(rowid,document,heading,excerpt) "
                       "SELECT new.id,name,new.heading,new.excerpt FROM documents WHERE id=new.document_id; END"),
        QStringLiteral("CREATE TRIGGER IF NOT EXISTS knowledge_fts_delete_v1 AFTER DELETE ON blocks BEGIN "
                       "DELETE FROM knowledge_fts_v1 WHERE rowid=old.id; END"),
        QStringLiteral("CREATE TRIGGER IF NOT EXISTS knowledge_fts_update_v1 AFTER UPDATE OF heading,excerpt ON blocks BEGIN "
                       "UPDATE knowledge_fts_v1 SET heading=new.heading,excerpt=new.excerpt WHERE rowid=old.id; END")};
    for (const auto &statement : statements) {
        if (!exec(db, statement)) {
            db.rollback();
            return false;
        }
    }
    if (rebuild() && (!force || exec(db, QStringLiteral("UPDATE blocks SET embedding=NULL,embedding_model=NULL "
            "WHERE (?=0 OR document_id=?) AND (embedding IS NOT NULL OR embedding_model IS NOT NULL)"), {document, document}))
        && !QThread::currentThread()->isInterruptionRequested() && db.commit())
        return true;
    db.rollback();
    return false;
}

QHash<QString, int> terms(const QString &input)
{
    static const QRegularExpression token(QStringLiteral(R"([\p{Han}]+|[a-z0-9][a-z0-9_+.#-]*)"),
                                          QRegularExpression::UseUnicodePropertiesOption);
    static const QSet<QString> stop{QStringLiteral("请问"), QStringLiteral("什么"), QStringLiteral("怎么"),
        QStringLiteral("如何"), QStringLiteral("知道"), QStringLiteral("文档"), QStringLiteral("一下"),
        QStringLiteral("告诉"), QStringLiteral("哪些"), QStringLiteral("是不是"), QStringLiteral("的"),
        QStringLiteral("吗"), QStringLiteral("呢"), QStringLiteral("请"), QStringLiteral("什么是"),
        QStringLiteral("你"), QStringLiteral("我"), QStringLiteral("the"), QStringLiteral("what"),
        QStringLiteral("this"), QStringLiteral("how"), QStringLiteral("and"), QStringLiteral("is"),
        QStringLiteral("where"), QStringLiteral("when"), QStringLiteral("a"), QStringLiteral("of")};
    QHash<QString, int> result;
    auto matches = token.globalMatch(input.toLower());
    while (matches.hasNext()) {
        const QString word = matches.next().captured();
        if (word.isEmpty())
            continue;
        const bool chinese = word.front().script() == QChar::Script_Han;
        if (!chinese) {
            if (!stop.contains(word))
                ++result[word];
            continue;
        }
        for (int length = 2; length >= 1; --length) {
            for (qsizetype start = 0; start + length <= word.size(); ++start) {
                const QString term = word.mid(start, length);
                if (!stop.contains(term))
                    ++result[term];
            }
        }
    }
    return result;
}

QStringList keywords(const QHash<QString, int> &frequencies)
{
    QStringList rank = frequencies.keys();
    std::sort(rank.begin(), rank.end(), [&frequencies](const QString &a, const QString &b) {
        const int scoreA = frequencies.value(a) * qMin(4, int(a.size()));
        const int scoreB = frequencies.value(b) * qMin(4, int(b.size()));
        return scoreA == scoreB ? a < b : scoreA > scoreB;
    });
    return rank.mid(0, 8);
}

QVector<float> localVector(const QHash<QString, int> &features)
{
    QVector<float> vector(256, 0.0f);
    for (auto it = features.constBegin(); it != features.constEnd(); ++it) {
        const auto hash = QCryptographicHash::hash(it.key().toUtf8(), QCryptographicHash::Sha256);
        const auto slot = static_cast<unsigned char>(hash[0]);
        const float weight = it.key().size() > 1 ? 1.0f : 0.22f;
        vector[slot] += (hash[1] & 1 ? weight : -weight) * std::sqrt(float(it.value()));
    }
    return vector;
}

QByteArray vectorBytes(const QVector<float> &vector)
{
    return QByteArray(reinterpret_cast<const char *>(vector.constData()), vector.size() * sizeof(float));
}

double cosine(const QVector<float> &a, const QByteArray &blob)
{
    if (a.isEmpty() || blob.size() != a.size() * qsizetype(sizeof(float)))
        return 0.0;
    double dot = 0, aa = 0, bb = 0;
    for (qsizetype i = 0; i < a.size(); ++i) {
        float b;
        std::memcpy(&b, blob.constData() + i * sizeof(float), sizeof(float));
        if (!std::isfinite(b) || !std::isfinite(a[i]))
            return 0.0;
        dot += a[i] * b;
        aa += a[i] * a[i];
        bb += b * b;
    }
    return aa > 0 && bb > 0 ? dot / std::sqrt(aa * bb) : 0.0;
}

QString summary(const QString &text)
{
    const QString line = text.simplified();
    static const QRegularExpression sentence(QStringLiteral(R"([。！？!?；;]|\.(?=\s|$))"));
    const auto end = sentence.match(line);
    if (end.hasMatch() && end.capturedEnd() <= 220)
        return line.left(end.capturedEnd());
    return line.size() <= 220 ? line : line.left(219) + u'…';
}

QList<KnowledgeBlock> splitDocument(const QString &name, QString source, int page)
{
    source.replace(QStringLiteral("\r\n"), QStringLiteral("\n"));
    source.replace(u'\r', u'\n');
    const auto lines = QStringView(source).split(u'\n');
    static const QRegularExpression headingPattern(QStringLiteral(R"(^\s{0,3}#{1,6}\s+(.+)$)"));
    QList<KnowledgeBlock> blocks;
    QString heading = QFileInfo(name).completeBaseName();
    QString pending;
    int first = 1, last = 1;
    const auto flush = [&] {
        if (!pending.trimmed().isEmpty())
            blocks.append({0, name, heading, pending, summary(pending), {}, first, last, 0, 0.0, page});
        pending.clear();
    };
    for (qsizetype i = 0; i < lines.size(); ++i) {
        const auto line = lines[i];
        const auto visible = line.trimmed();
        if (visible.isEmpty()) {
            flush();
            continue;
        }
        if (visible.startsWith(u'#')) {
            const auto match = headingPattern.match(line.toString());
            if (match.hasMatch()) {
                flush();
                heading = match.captured(1).trimmed().left(160);
            }
        }
        if (!pending.isEmpty() && pending.size() + 1 + line.size() > 1400)
            flush();
        for (qsizetype offset = 0; offset < line.size();) {
            qsizetype length = qMin(qsizetype(1400), line.size() - offset);
            if (length < line.size() - offset) {
                const auto cut = line.sliced(offset, length).lastIndexOf(u' ');
                if (cut > 1000)
                    length = cut + 1;
                if (line[offset + length - 1].isHighSurrogate())
                    --length;
            }
            if (pending.isEmpty())
                first = int(i) + 1;
            else
                pending += u'\n';
            pending += line.sliced(offset, length);
            last = int(i) + 1;
            offset += length;
            if (offset < line.size())
                flush();
        }
    }
    flush();
    return blocks;
}

bool possibleConflict(const QString &a, const QString &b)
{
    static const QRegularExpression number(QStringLiteral(R"(\d+(?:\.\d+)?\s*(?:GB|MB|ms|%|天|秒|分钟|小时|次|元|个|条)?)"));
    static const QRegularExpression negative(QStringLiteral(R"(禁止|不允许|不能|不得|无需|不必|不支持|\bnot\b|\bnever\b)"),
                                             QRegularExpression::CaseInsensitiveOption);
    const auto numbers = [](const QString &value) {
        QStringList result;
        auto found = number.globalMatch(value);
        while (found.hasNext())
            result.append(found.next().captured().simplified());
        return result;
    };
    const auto left = numbers(a);
    const auto right = numbers(b);
    return (!left.isEmpty() && left.size() == right.size() && left != right)
        || negative.match(a).hasMatch() != negative.match(b).hasMatch();
}

KnowledgeBlock blockFromQuery(const QSqlQuery &query)
{
    return {query.value(0).toLongLong(), query.value(1).toString(), query.value(2).toString(),
            query.value(3).toString(), query.value(4).toString(), query.value(5).toString().split(u'\n', Qt::SkipEmptyParts),
            query.value(6).toInt(), query.value(7).toInt(), query.value(8).toInt(), 0.0, query.value(15).toInt(), query.value(16).toLongLong(), query.value(17).toString()};
}

const QString blockColumns = QStringLiteral("SELECT b.id,d.name,b.heading,b.excerpt,b.summary,b.keywords,"
    "b.first_line,b.last_line,b.confidence,b.lexical,b.embedding,b.embedding_model,b.digest,"
    "EXISTS(SELECT 1 FROM conflicts c JOIN blocks peer ON peer.id=CASE WHEN c.old_block=b.id THEN c.new_block ELSE c.old_block END "
    "JOIN documents src ON src.id=peer.document_id WHERE c.preferred=b.id AND peer.active=1 AND src.enabled=1),"
    "EXISTS(SELECT 1 FROM conflicts c JOIN blocks peer ON peer.id=c.preferred "
    "JOIN documents src ON src.id=peer.document_id WHERE c.preferred!=b.id AND peer.active=1 AND src.enabled=1 "
    "AND (c.old_block=b.id OR c.new_block=b.id)), "
    "COALESCE((SELECT page FROM block_pages p WHERE p.block_id=b.id),0),d.id,d.created");
const QString blocksFrom = QStringLiteral(" FROM blocks b JOIN documents d ON b.document_id=d.id ");
const QString reviewCardsFrom = blocksFrom + QStringLiteral(
    "JOIN (SELECT block_id,term,due,1-recalled AS missed FROM quiz_schedule "
    "UNION ALL SELECT block_id,term,updated,1 FROM quiz_review_gaps g WHERE NOT EXISTS("
    "SELECT 1 FROM quiz_schedule s WHERE s.block_id=g.block_id AND s.term=g.term)) card ON card.block_id=b.id "
    "WHERE b.active=1 AND d.enabled=1 ");
const QString selectBlocks = blockColumns + blocksFrom;
constexpr int DocumentSlice = 12000;
const QString checkedPdfPrefix = QStringLiteral("pdf-images-checked:");
const QString pagedPrefix = QStringLiteral("paged:");
}

KnowledgeStore::~KnowledgeStore() { close(); }

void KnowledgeStore::close()
{
    m_ready = false;
    if (m_connection.isEmpty())
        return;
    m_db.close();
    m_db = QSqlDatabase();
    QSqlDatabase::removeDatabase(m_connection);
    m_connection.clear();
}

bool KnowledgeStore::open(const QString &path, bool readOnly)
{
    close();
    m_ftsReady = false;
    if (path.isEmpty() || (!readOnly && !QDir().mkpath(QFileInfo(path).absolutePath())))
        return false;
    m_connection = QStringLiteral("knowledge-") + QUuid::createUuid().toString(QUuid::WithoutBraces);
    m_db = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), m_connection);
    m_db.setDatabaseName(path);
    if (readOnly)
        m_db.setConnectOptions(QStringLiteral("QSQLITE_OPEN_READONLY;QSQLITE_BUSY_TIMEOUT=1500"));
    if (!m_db.open())
        return false;
    if (readOnly) {
        m_ready = exec(m_db, QStringLiteral("SELECT id FROM blocks LIMIT 0"));
        m_ftsReady = m_ready && hasFtsIndex(m_db) && ftsTriggersPresent(m_db);
        return m_ready;
    }
    const QStringList schema{
        QStringLiteral("PRAGMA journal_mode=WAL"), QStringLiteral("PRAGMA busy_timeout=5000"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS documents(id INTEGER PRIMARY KEY,name TEXT NOT NULL,"
                       "digest TEXT NOT NULL,original TEXT NOT NULL,created TEXT NOT NULL,origin TEXT NOT NULL DEFAULT '',"
                       "UNIQUE(name,digest))"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS blocks(id INTEGER PRIMARY KEY,document_id INTEGER REFERENCES documents,"
                       "heading TEXT,excerpt TEXT NOT NULL,summary TEXT,keywords TEXT,first_line INTEGER,last_line INTEGER,"
                       "digest TEXT,lexical BLOB,embedding BLOB,embedding_model TEXT,confidence INTEGER NOT NULL DEFAULT 0,"
                       "created TEXT NOT NULL,last_used TEXT,active INTEGER NOT NULL DEFAULT 1)"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS blocks_digest ON blocks(digest)"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS blocks_topic ON blocks(heading)"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS blocks_active_topic ON blocks(heading,id DESC) WHERE active=1"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS blocks_active_recent ON blocks(id DESC) WHERE active=1"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_sources(document_id INTEGER PRIMARY KEY REFERENCES documents,"
                       "sha256 TEXT NOT NULL,pages INTEGER NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_pages(document_id INTEGER NOT NULL,"
                       "page INTEGER NOT NULL,body TEXT NOT NULL,PRIMARY KEY(document_id,page)) WITHOUT ROWID"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS blocks_document ON blocks(document_id,id)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_review_replacements(review_id INTEGER PRIMARY KEY,"
                       "document_id INTEGER NOT NULL REFERENCES documents)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS block_pages(block_id INTEGER PRIMARY KEY REFERENCES blocks,"
                       "page INTEGER NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_reviews(id INTEGER PRIMARY KEY AUTOINCREMENT,"
                       "label TEXT NOT NULL,sha256 TEXT NOT NULL,pages INTEGER NOT NULL,pdf_images_checked INTEGER NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_review_pages(review_id INTEGER NOT NULL "
                       "REFERENCES document_reviews DEFERRABLE INITIALLY DEFERRED,"
                       "page_index INTEGER NOT NULL,body TEXT NOT NULL,reference_text TEXT,needs_review INTEGER NOT NULL,"
                       "PRIMARY KEY(review_id,page_index)) WITHOUT ROWID"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_review_edits(review_id INTEGER NOT NULL,"
                       "page_index INTEGER NOT NULL,text TEXT NOT NULL,deferred INTEGER NOT NULL,"
                       "PRIMARY KEY(review_id,page_index)) WITHOUT ROWID"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS document_review_sources(review_id INTEGER PRIMARY KEY,"
                       "path TEXT NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS conflicts(id INTEGER PRIMARY KEY,old_block INTEGER,new_block INTEGER,"
                       "preferred INTEGER,created TEXT,UNIQUE(old_block,new_block))"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS conflicts_new_block ON conflicts(new_block)"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS conflicts_preferred ON conflicts(preferred)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS memories(id INTEGER PRIMARY KEY,layer TEXT,kind TEXT,"
                       "content TEXT,source TEXT,confidence INTEGER,seen INTEGER DEFAULT 1,created TEXT,"
                       "updated TEXT,active INTEGER DEFAULT 1,manual_hold INTEGER NOT NULL DEFAULT 0,UNIQUE(layer,kind,content))"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS memories_layer_updated ON memories(layer,updated DESC,id DESC)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS memory_versions(id INTEGER PRIMARY KEY AUTOINCREMENT,"
                       "memory_id INTEGER NOT NULL REFERENCES memories,content TEXT NOT NULL,active INTEGER NOT NULL,"
                       "manual_hold INTEGER NOT NULL,reason TEXT NOT NULL,created TEXT NOT NULL)"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS memory_versions_entry ON memory_versions(memory_id,id DESC)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS patches(id INTEGER PRIMARY KEY,block_id INTEGER,delta INTEGER,reason TEXT,created TEXT)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS memory_patches(id INTEGER PRIMARY KEY,layer TEXT NOT NULL,kind TEXT NOT NULL,"
                       "previous TEXT NOT NULL,current TEXT NOT NULL,reason TEXT NOT NULL,created TEXT NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS relationship_changes(id INTEGER PRIMARY KEY,kind TEXT NOT NULL,"
                       "previous TEXT NOT NULL,proposed TEXT NOT NULL,source TEXT NOT NULL,mode TEXT NOT NULL,"
                       "created TEXT NOT NULL,resolved TEXT,accepted INTEGER)"),
        QStringLiteral("CREATE UNIQUE INDEX IF NOT EXISTS active_relationship_proposal ON "
                       "relationship_changes(kind,proposed) WHERE resolved IS NULL"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS behavior_observations(signal TEXT NOT NULL,context TEXT NOT NULL,"
                       "created TEXT NOT NULL,PRIMARY KEY(signal,context))"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS interaction_policy(kind TEXT PRIMARY KEY,next_allowed TEXT NOT NULL,"
                       "rejections INTEGER NOT NULL DEFAULT 0,last_context TEXT NOT NULL DEFAULT '')"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS idle_review_history(context TEXT PRIMARY KEY,next_allowed TEXT NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS quiz_review_gaps(block_id INTEGER NOT NULL REFERENCES blocks,"
                       "term TEXT NOT NULL,updated TEXT NOT NULL,PRIMARY KEY(block_id,term)) WITHOUT ROWID"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS quiz_schedule(block_id INTEGER NOT NULL REFERENCES blocks,"
                       "term TEXT NOT NULL,stability REAL NOT NULL,difficulty REAL NOT NULL,reviewed TEXT NOT NULL,"
                       "due TEXT NOT NULL,recalled INTEGER NOT NULL,PRIMARY KEY(block_id,term)) WITHOUT ROWID"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS quiz_schedule_due ON quiz_schedule(due)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS study_tasks(id INTEGER PRIMARY KEY AUTOINCREMENT,kind TEXT NOT NULL,"
                       "title TEXT NOT NULL,due TEXT NOT NULL,completed TEXT NOT NULL DEFAULT '',"
                       "start_time TEXT NOT NULL DEFAULT '',weekly INTEGER NOT NULL DEFAULT 0,reminded TEXT NOT NULL DEFAULT '')"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS study_tasks_due ON study_tasks(due,id)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS study_recurring_completions(task_id INTEGER NOT NULL,due TEXT NOT NULL,"
                       "next_due TEXT NOT NULL,completed TEXT NOT NULL,PRIMARY KEY(task_id,due)) WITHOUT ROWID"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS study_occurrences_completed ON study_recurring_completions(completed)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS study_notes(block_id INTEGER PRIMARY KEY REFERENCES blocks,"
                       "highlighted INTEGER NOT NULL,note TEXT NOT NULL,updated TEXT NOT NULL)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS study_activity(day TEXT PRIMARY KEY,focus_seconds INTEGER NOT NULL DEFAULT 0,"
                       "focus_sessions INTEGER NOT NULL DEFAULT 0,reviews INTEGER NOT NULL DEFAULT 0,"
                       "recalled INTEGER NOT NULL DEFAULT 0,due_reviewed INTEGER NOT NULL DEFAULT 0) WITHOUT ROWID"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS events(id INTEGER PRIMARY KEY,kind TEXT,detail TEXT,created TEXT)"),
        QStringLiteral("CREATE INDEX IF NOT EXISTS events_library_history ON events(id DESC) WHERE kind IN "
                       "('learn','library_duplicate','library_replace','library_enable','library_disable','library_delete','library_ocr')"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS state(key TEXT PRIMARY KEY,value TEXT)")};
    for (const QString &sql : schema) {
        if (!exec(m_db, sql))
            return false;
    }
    struct Column { QString table; QString name; QString definition; };
    const Column migrations[]{
        {QStringLiteral("documents"), QStringLiteral("enabled"), QStringLiteral("INTEGER NOT NULL DEFAULT 1")},
        {QStringLiteral("documents"), QStringLiteral("origin"), QStringLiteral("TEXT NOT NULL DEFAULT ''")},
        {QStringLiteral("documents"), QStringLiteral("remote_allowed"), QStringLiteral("INTEGER NOT NULL DEFAULT 1")},
        {QStringLiteral("blocks"), QStringLiteral("remote_allowed"), QStringLiteral("INTEGER NOT NULL DEFAULT 1")},
        {QStringLiteral("memories"), QStringLiteral("manual_hold"), QStringLiteral("INTEGER NOT NULL DEFAULT 0")},
        {QStringLiteral("study_tasks"), QStringLiteral("start_time"), QStringLiteral("TEXT NOT NULL DEFAULT ''")},
        {QStringLiteral("study_tasks"), QStringLiteral("weekly"), QStringLiteral("INTEGER NOT NULL DEFAULT 0")},
        {QStringLiteral("study_tasks"), QStringLiteral("reminded"), QStringLiteral("TEXT NOT NULL DEFAULT ''")}
    };
    QSqlQuery columns(m_db);
    for (const auto &column : migrations) {
        const auto probe = QStringLiteral("SELECT %1 FROM %2 LIMIT 0").arg(column.name, column.table);
        if (!columns.exec(probe) && !exec(m_db, QStringLiteral("ALTER TABLE %1 ADD COLUMN %2 %3")
                .arg(column.table, column.name, column.definition)) && !columns.exec(probe))
            return false;
        columns.finish();
    }
    m_ftsReady = initializeFtsIndex(m_db);
    if (!m_ftsReady) {
        // A copy of this database can be opened with a Qt SQLite build without FTS5.
        // Remove index writers so imports remain usable. Rebuild when FTS5 is available again.
        if (!m_db.transaction())
            return false;
        for (const auto &trigger : ftsTriggers) {
            if (!exec(m_db, QStringLiteral("DROP TRIGGER IF EXISTS ") + trigger)) {
                m_db.rollback();
                return false;
            }
        }
        if (!m_db.commit()) {
            m_db.rollback();
            return false;
        }
    }
    m_ready = true;
    return true;
}

bool KnowledgeStore::ready() const { return m_ready; }

QVariantList KnowledgeStore::keywordDocuments(const QString &filter) const
{
    return documents(filter, 0, false);
}

QVariantList KnowledgeStore::documents(const QString &filter, int offset, bool includeDisabled,
                                       const QString &source, const QString &type, const QString &status) const
{
    QSqlQuery query(m_db);
    QVariantList documents;
    if (!m_ready || !query.prepare(QStringLiteral("WITH catalog AS (SELECT d.id,d.name,d.created,d.enabled,coalesce(s.pages,0) pages,"
            "(SELECT count(*) FROM blocks blk WHERE blk.document_id=d.id AND blk.active=1) AS blocks,"
            "coalesce(nullif(d.origin,''),CASE WHEN instr(d.name,'!/')>0 THEN 'archive' "
            "WHEN s.sha256 IS NOT NULL THEN 'file' ELSE 'unknown' END) AS source, "
            "CASE WHEN lower(d.name) LIKE '%.pdf' AND s.sha256 IS NOT NULL THEN 'pdf' "
            "WHEN s.pages>0 THEN 'paged' ELSE 'text' END AS type FROM documents d "
            "LEFT JOIN document_sources s ON s.document_id=d.id "
            "WHERE instr(lower(d.name),lower(?))>0 AND (d.enabled=1 OR ?)) "
            "SELECT id,name,created,enabled,pages,source,type,blocks FROM catalog "
            "WHERE (?='' OR source=?) AND (?='' OR type=?) AND "
            "(?='' OR enabled=(?='enabled')) ORDER BY id DESC LIMIT ? OFFSET ?")))
        return documents;
    const auto orEmpty = [](const QString &value) { return value.isNull() ? QStringLiteral("") : value; };
    for (const auto &value : QVariantList{orEmpty(filter.left(500)), includeDisabled, orEmpty(source), orEmpty(source),
             orEmpty(type), orEmpty(type), orEmpty(status), orEmpty(status), includeDisabled ? 13 : 50, qMax(0, offset)})
        query.addBindValue(value);
    if (query.exec()) {
        while (query.next()) {
            const auto id = query.value(0).toString();
            const auto name = query.value(1).toString();
            const auto created = QDateTime::fromString(query.value(2).toString(), Qt::ISODateWithMs);
            const auto label = created.isValid() ? name + QStringLiteral(" · ")
                + created.toLocalTime().toString(QStringLiteral("yyyy-MM-dd HH:mm:ss")) : name;
            documents.append(QVariantMap{{QStringLiteral("id"), id}, {QStringLiteral("name"), name},
                {QStringLiteral("label"), label}, {QStringLiteral("enabled"), query.value(3)},
                {QStringLiteral("pages"), query.value(4)}, {QStringLiteral("source"), query.value(5)},
                {QStringLiteral("type"), query.value(6)}, {QStringLiteral("blocks"), query.value(7)}});
        }
    }
    return documents;
}

bool KnowledgeStore::setDocumentEnabled(qint64 id, bool enabled)
{
    if (!m_ready || !m_db.transaction())
        return false;
    QSqlQuery query(m_db);
    if (query.prepare(QStringLiteral("UPDATE documents SET enabled=? WHERE id=?"))) {
        query.addBindValue(enabled);
        query.addBindValue(id);
        if (query.exec() && query.numRowsAffected() == 1) {
            query.finish();
            if (exec(m_db, QStringLiteral("INSERT INTO events(kind,detail,created) SELECT ?,name,? FROM documents WHERE id=?"),
                    {enabled ? QStringLiteral("library_enable") : QStringLiteral("library_disable"), now(), id}) && m_db.commit())
                return true;
        }
    }
    query.finish();
    m_db.rollback();
    return false;
}

bool KnowledgeStore::setDocumentBlockActive(qint64 document, qint64 block, bool active)
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("UPDATE blocks SET active=?,last_used=CASE WHEN ?=1 THEN ? ELSE last_used END "
                                                "WHERE document_id=? AND id=?")))
        return false;
    query.addBindValue(active);
    query.addBindValue(active);
    query.addBindValue(now());
    query.addBindValue(document);
    query.addBindValue(block);
    return query.exec() && query.numRowsAffected() == 1;
}

bool KnowledgeStore::setDocumentRemoteAllowed(qint64 id, bool allowed)
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("UPDATE documents SET remote_allowed=? WHERE id=?")))
        return false;
    query.addBindValue(allowed);
    query.addBindValue(id);
    return query.exec() && query.numRowsAffected() == 1;
}

bool KnowledgeStore::setBlockRemoteAllowed(qint64 document, qint64 block, bool allowed)
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("UPDATE blocks SET remote_allowed=? WHERE document_id=? AND id=?")))
        return false;
    query.addBindValue(allowed);
    query.addBindValue(document);
    query.addBindValue(block);
    return query.exec() && query.numRowsAffected() == 1;
}

bool KnowledgeStore::mayShareDocument(qint64 id) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT remote_allowed=1 AND NOT EXISTS(SELECT 1 FROM blocks "
                                                  "WHERE document_id=d.id AND remote_allowed!=1) FROM documents d WHERE id=?")))
        return false;
    query.addBindValue(id);
    return query.exec() && query.next() && query.value(0).toBool();
}

bool KnowledgeStore::mayShareBlocks(const QList<qint64> &ids) const
{
    QSqlQuery query(m_db);
    if (!m_ready || ids.isEmpty() || !query.prepare(QStringLiteral("SELECT count(*) FROM blocks b JOIN documents d ON "
        "d.id=b.document_id WHERE d.enabled=1 AND d.remote_allowed=1 AND b.active=1 AND b.remote_allowed=1 AND b.id IN (")
        + QStringList(ids.size(), QStringLiteral("?")).join(u',') + u')'))
        return false;
    for (const auto id : ids)
        query.addBindValue(id);
    return query.exec() && query.next() && query.value(0).toLongLong() == ids.size();
}

QVariantMap KnowledgeStore::libraryCapacity() const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.exec(QStringLiteral("SELECT (SELECT count(*) FROM documents),"
        "(SELECT count(*) FROM documents WHERE enabled=1),count(*),"
        "coalesce(sum(b.active=1 AND d.enabled=1),0) FROM blocks b JOIN documents d ON d.id=b.document_id")) || !query.next())
        return {};
    const auto database = m_db.databaseName();
    return {{QStringLiteral("documents"), query.value(0)}, {QStringLiteral("enabled"), query.value(1)},
        {QStringLiteral("blocks"), query.value(2)}, {QStringLiteral("searchable"), query.value(3)},
        {QStringLiteral("bytes"), QFileInfo(database).size() + QFileInfo(database + QStringLiteral("-wal")).size()}};
}

QVariantList KnowledgeStore::libraryHistory(int offset) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT kind,detail,created FROM events WHERE kind IN "
        "('learn','library_duplicate','library_replace','library_enable','library_disable','library_delete','library_ocr') "
        "ORDER BY id DESC LIMIT 13 OFFSET ?")))
        return {};
    query.addBindValue(qMax(0, offset));
    if (!query.exec())
        return {};
    QVariantList history;
    while (query.next()) {
        history.append(QVariantMap{{QStringLiteral("kind"), query.value(0)}, {QStringLiteral("name"), query.value(1)},
            {QStringLiteral("time"), query.value(2)}});
    }
    return history;
}

bool KnowledgeStore::rebuildLibraryIndex(qint64 document)
{
    if (!m_ready || document < 0 || (document && !documentLength(document)))
        return false;
    m_ftsReady = initializeFtsIndex(m_db, true, document);
    if (!m_ftsReady) {
        refreshSearchIndex();
        return false;
    }
    return true;
}

void KnowledgeStore::refreshSearchIndex()
{
    m_ftsReady = m_ready && hasFtsIndex(m_db) && ftsTriggersPresent(m_db);
}

std::optional<QString> KnowledgeStore::deleteDocument(qint64 id)
{
    if (!m_ready || id <= 0 || !m_db.transaction())
        return std::nullopt;
    const auto fail = [this]() -> std::optional<QString> { m_db.rollback(); return std::nullopt; };
    QSqlQuery source(m_db);
    if (!source.prepare(QStringLiteral("SELECT coalesce(s.sha256,''),d.name FROM documents d "
            "LEFT JOIN document_sources s ON s.document_id=d.id WHERE d.id=?")))
        return fail();
    source.addBindValue(id);
    if (!source.exec() || !source.next())
        return fail();
    const QString hash = source.value(0).toString();
    const QString name = source.value(1).toString();
    source.finish();

    // Historical citations and queued embeddings must never point at newly imported rows.
    if (!exec(m_db, QStringLiteral("INSERT INTO state(key,value) VALUES "
            "('deletedDocumentId',?),('deletedBlockId',(SELECT coalesce(max(id),0) FROM blocks WHERE document_id=?)) "
            "ON CONFLICT(key) DO UPDATE SET value=max(cast(state.value AS INTEGER),cast(excluded.value AS INTEGER))"), {id, id})
        || !exec(m_db, QStringLiteral("DELETE FROM conflicts WHERE old_block IN (SELECT id FROM blocks WHERE document_id=?) "
            "OR new_block IN (SELECT id FROM blocks WHERE document_id=?)"), {id, id})
        || !exec(m_db, QStringLiteral("DELETE FROM idle_review_history WHERE context='document:' || ? "
            "OR context IN (SELECT 'quiz:' || id FROM blocks WHERE document_id=?)"), {id, id}))
        return fail();
    for (const auto &statement : {
             QStringLiteral("DELETE FROM patches WHERE block_id IN (SELECT id FROM blocks WHERE document_id=?)"),
             QStringLiteral("DELETE FROM quiz_review_gaps WHERE block_id IN (SELECT id FROM blocks WHERE document_id=?)"),
             QStringLiteral("DELETE FROM quiz_schedule WHERE block_id IN (SELECT id FROM blocks WHERE document_id=?)"),
             QStringLiteral("DELETE FROM study_notes WHERE block_id IN (SELECT id FROM blocks WHERE document_id=?)"),
             QStringLiteral("DELETE FROM block_pages WHERE block_id IN (SELECT id FROM blocks WHERE document_id=?)"),
             QStringLiteral("DELETE FROM blocks WHERE document_id=?"),
             QStringLiteral("DELETE FROM document_review_replacements WHERE document_id=?"),
             QStringLiteral("DELETE FROM document_pages WHERE document_id=?"),
             QStringLiteral("DELETE FROM document_sources WHERE document_id=?"),
             QStringLiteral("DELETE FROM documents WHERE id=?")}) {
        if (!exec(m_db, statement, {id}))
            return fail();
    }
    QString unreferencedHash;
    if (!hash.isEmpty()) {
        if (!source.prepare(QStringLiteral("SELECT NOT EXISTS(SELECT 1 FROM document_sources WHERE sha256=?) "
                "AND NOT EXISTS(SELECT 1 FROM document_reviews WHERE sha256=?)")))
            return fail();
        source.addBindValue(hash);
        source.addBindValue(hash);
        if (!source.exec() || !source.next())
            return fail();
        if (source.value(0).toBool())
            unreferencedHash = hash;
        source.finish();
    }
    return logEvent(QStringLiteral("library_delete"), name) && m_db.commit() ? std::optional<QString>(unreferencedHash) : fail();
}

QVariantMap KnowledgeStore::documentPage(qint64 id, int page) const
{
    if (!m_ready || page < 1)
        return {};
    QSqlQuery meta(m_db);
    if (!meta.prepare(QStringLiteral("SELECT d.name,d.enabled,d.created,coalesce(s.pages,0),"
            "coalesce(s.sha256,''),lower(d.name) LIKE '%.pdf',"
            "CASE WHEN coalesce(s.pages,0)=0 THEN length(d.original) ELSE 0 END,d.remote_allowed "
            "FROM documents d LEFT JOIN document_sources s ON s.document_id=d.id WHERE d.id=?")))
        return {};
    meta.addBindValue(id);
    if (!meta.exec() || !meta.next())
        return {};
    const int pages = meta.value(3).toInt();
    const int count = pages > 0 ? pages : qMax(1, (meta.value(6).toInt() + DocumentSlice - 1) / DocumentSlice);
    if (page > count)
        return {};
    const auto hash = meta.value(4).toString();
    QVariantMap result{{QStringLiteral("id"), QString::number(id)}, {QStringLiteral("name"), meta.value(0)},
        {QStringLiteral("enabled"), meta.value(1)}, {QStringLiteral("created"), meta.value(2)},
        {QStringLiteral("remoteAllowed"), meta.value(7).toBool()},
        {QStringLiteral("page"), page}, {QStringLiteral("pageCount"), count},
        {QStringLiteral("paged"), pages > 0}, {QStringLiteral("sha256"), hash},
        {QStringLiteral("pdf"), pages > 0 && !hash.isEmpty() && meta.value(5).toBool()}};
    meta.finish();

    QSqlQuery body(m_db);
    QString text;
    int firstLine = 1;
    if (pages > 0) {
        body.prepare(QStringLiteral("SELECT body FROM document_pages WHERE document_id=? AND page=?"));
        body.addBindValue(id);
        body.addBindValue(page);
        if (!body.exec())
            return {};
        if (body.next()) {
            text = body.value(0).toString();
        } else {
            body.finish();
            body.prepare(QStringLiteral("SELECT original FROM documents WHERE id=?"));
            body.addBindValue(id);
            if (!body.exec() || !body.next())
                return {};
            text = body.value(0).toString().section(u'\f', page - 1, page - 1);
        }
    } else {
        body.prepare(QStringLiteral("SELECT substr(original,?+1,?),?+1-length(replace(substr(original,1,?),char(10),'')) "
                                     "FROM documents WHERE id=?"));
        const auto offset = (page - 1) * DocumentSlice;
        body.addBindValue(offset);
        body.addBindValue(DocumentSlice);
        body.addBindValue(offset);
        body.addBindValue(offset);
        body.addBindValue(id);
        if (!body.exec() || !body.next())
            return {};
        text = body.value(0).toString();
        firstLine = body.value(1).toInt();
    }
    result.insert(QStringLiteral("text"), text);
    body.finish();
    QSqlQuery sources(m_db);
    sources.prepare(QStringLiteral("SELECT b.heading,b.summary,b.first_line,b.last_line,b.confidence,b.active,b.id,"
        "coalesce(n.highlighted,0),coalesce(n.note,''),b.excerpt,b.remote_allowed FROM blocks b LEFT JOIN block_pages p ON p.block_id=b.id "
        "LEFT JOIN study_notes n ON n.block_id=b.id WHERE b.document_id=? AND "
        "coalesce(p.page,0)=? AND (?=1 OR (b.last_line>=? AND b.first_line<=?)) ORDER BY b.id"));
    sources.addBindValue(id);
    sources.addBindValue(pages > 0 ? page : 0);
    sources.addBindValue(pages > 0);
    sources.addBindValue(firstLine);
    sources.addBindValue(firstLine + text.count(u'\n'));
    QVariantList blocks;
    if (!sources.exec())
        return {};
    while (sources.next()) {
        blocks.append(QVariantMap{{QStringLiteral("heading"), sources.value(0)}, {QStringLiteral("summary"), sources.value(1)},
            {QStringLiteral("firstLine"), sources.value(2)}, {QStringLiteral("lastLine"), sources.value(3)},
            {QStringLiteral("confidence"), sources.value(4)}, {QStringLiteral("active"), sources.value(5)},
            {QStringLiteral("id"), QString::number(sources.value(6).toLongLong())},
            {QStringLiteral("highlighted"), sources.value(7).toBool()}, {QStringLiteral("note"), sources.value(8)},
            {QStringLiteral("excerpt"), sources.value(9)}, {QStringLiteral("remoteAllowed"), sources.value(10).toBool()}});
    }
    if (sources.lastError().isValid())
        return {};
    result.insert(QStringLiteral("blocks"), blocks);
    return result;
}

int KnowledgeStore::documentPageForLine(qint64 id, int line) const
{
    if (!m_ready || line <= 1)
        return 1;
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("SELECT original FROM documents WHERE id=?")))
        return 1;
    query.addBindValue(id);
    if (!query.exec() || !query.next())
        return 1;
    const auto text = query.value(0).toString();
    qsizetype offset = 0;
    for (int number = 1; number < line; ++number) {
        const auto newline = text.indexOf(u'\n', offset);
        if (newline < 0 || newline + 1 >= text.size())
            break;
        offset = newline + 1;
    }
    const auto end = text.cbegin() + offset;
    const auto codepoints = offset - std::count_if(text.cbegin(), end, [](QChar ch) { return ch.isLowSurrogate(); });
    return int(codepoints / DocumentSlice) + 1;
}

std::optional<qsizetype> KnowledgeStore::documentLength(qint64 id) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT length(original) FROM documents WHERE id=?")))
        return std::nullopt;
    query.addBindValue(id);
    return query.exec() && query.next() ? std::optional<qsizetype>(query.value(0).toLongLong()) : std::nullopt;
}

QVariantMap KnowledgeStore::keywordDocument(qint64 id) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT d.name,d.original,coalesce(s.pages,0) FROM documents d "
            "LEFT JOIN document_sources s ON s.document_id=d.id WHERE d.id=?")))
        return {};
    query.addBindValue(id);
    if (!query.exec() || !query.next())
        return {};
    return {{QStringLiteral("name"), query.value(0)}, {QStringLiteral("text"), query.value(1)},
            {QStringLiteral("paged"), query.value(2).toInt() > 0}};
}

qint64 KnowledgeStore::documentSourceId(const QString &name, const QString &sha256, bool pdfImagesChecked) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT d.id FROM documents d JOIN document_sources s "
            "ON s.document_id=d.id WHERE d.name=? AND s.sha256=? AND (?=0 OR d.digest=?) ORDER BY d.id DESC LIMIT 1")))
        return 0;
    query.addBindValue(name);
    query.addBindValue(sha256);
    query.addBindValue(pdfImagesChecked);
    query.addBindValue(checkedPdfPrefix + sha256);
    return query.exec() && query.next() ? query.value(0).toLongLong() : 0;
}

KnowledgeImport KnowledgeStore::learn(const QString &name, const QString &text, int pages,
                                      const QString &sourceHash, bool pdfImagesChecked, qint64 replaces)
{
    return learnDocument(name, text, pages, sourceHash, pdfImagesChecked, 0, replaces);
}

KnowledgeImport KnowledgeStore::learnReviewedDocument(const DocumentImport::Review &review)
{
    if (review.id <= 0 || !review.checks.isEmpty())
        return {};
    return learnDocument(review.label, review.pages.join(u'\f'), review.pagesInSource,
                         review.hash, review.pdfImagesChecked, review.id, review.replaces);
}

KnowledgeImport KnowledgeStore::learnChatSummary(const QString &title, const QString &summary)
{
    return learnDocument(title, summary, 0, {}, false, 0, 0, QStringLiteral("chat"));
}

KnowledgeImport KnowledgeStore::learnDocument(const QString &name, const QString &text, int pages,
                                              const QString &sourceHash, bool pdfImagesChecked, qint64 reviewId,
                                              qint64 replaces, const QString &origin)
{
    if (!m_ready || QThread::currentThread()->isInterruptionRequested())
        return {};
    const QString fingerprint = pages > 0 ? (pdfImagesChecked ? checkedPdfPrefix : pagedPrefix) + sourceHash : digest(text);
    if (pages > 0 && (sourceHash.isEmpty() || text.count(u'\f') != pages - 1))
        return {};
    // Check a repeated file before chunking. The unique constraint is checked
    // again on insert because another connection can learn the same file.
    QSqlQuery existing(m_db);
    existing.prepare(QStringLiteral("SELECT id FROM documents WHERE name=? AND digest=?"));
    existing.addBindValue(name);
    existing.addBindValue(fingerprint);
    if (!existing.exec())
        return {};
    const qint64 duplicate = existing.next() ? existing.value(0).toLongLong() : 0;
    existing.finish();
    if (duplicate && reviewId == 0 && !replaces) {
        logEvent(QStringLiteral("library_duplicate"), name);
        return {true, true, 0, 0, {}, duplicate};
    }

    QList<KnowledgeBlock> blocks;
    if (pages > 0) {
        int page = 0;
        for (const auto textOnPage : QStringView(text).split(u'\f')) {
            if (QThread::currentThread()->isInterruptionRequested())
                return {};
            blocks.append(splitDocument(name, textOnPage.toString(), ++page));
        }
    } else {
        blocks = splitDocument(name, text, 0);
    }
    if (blocks.isEmpty())
        return {};

    QList<QByteArray> lexical;
    QStringList digests;
    lexical.reserve(blocks.size());
    digests.reserve(blocks.size());
    for (auto &block : blocks) {
        if (QThread::currentThread()->isInterruptionRequested())
            return {};
        const auto frequencies = terms(block.text);
        block.keywords = keywords(frequencies);
        lexical.append(vectorBytes(localVector(frequencies)));
        digests.append(digest(block.text));
    }
    if (!m_db.transaction())
        return {};
    const auto fail = [this]() -> KnowledgeImport { m_db.rollback(); return {}; };
    if (reviewId && !removeDocumentReview(reviewId, true))
        return fail();
    const QString created = now();
    QString sourceType = origin;
    if (sourceType.isEmpty()) {
        sourceType = sourceHash.isEmpty() ? QStringLiteral("text")
            : name.contains(QStringLiteral("!/")) ? QStringLiteral("archive") : QStringLiteral("file");
    }
    QSqlQuery document(m_db);
    if (!document.prepare(QStringLiteral("INSERT INTO documents(id,name,digest,original,created,origin,remote_allowed) VALUES ("
                                         "max(coalesce((SELECT max(id) FROM documents),0),"
                                         "coalesce((SELECT cast(value AS INTEGER) FROM state WHERE key='deletedDocumentId'),0))+1,?,?,?,?,?,?) "
                                         "ON CONFLICT(name,digest) DO NOTHING")))
        return fail();
    document.addBindValue(name);
    document.addBindValue(fingerprint);
    document.addBindValue(text);
    document.addBindValue(created);
    document.addBindValue(sourceType);
    document.addBindValue(!replaces || mayShareDocument(replaces));
    if (!document.exec())
        return fail();
    if (!document.numRowsAffected()) {
        document.finish();
        if (replaces)
            return fail();
        existing.bindValue(0, name);
        existing.bindValue(1, fingerprint);
        if (!existing.exec() || !existing.next())
            return fail();
        const auto documentId = existing.value(0).toLongLong();
        existing.finish();
        if (!logEvent(QStringLiteral("library_duplicate"), name) || !m_db.commit())
            return fail();
        return {true, true, 0, 0, {}, documentId};
    }
    const qint64 source = document.lastInsertId().toLongLong();
    document.finish();
    if (replaces) {
        QSqlQuery previous(m_db);
        if (!previous.prepare(QStringLiteral("UPDATE documents SET enabled=0 WHERE id=?")))
            return fail();
        previous.addBindValue(replaces);
        if (!previous.exec() || previous.numRowsAffected() != 1)
            return fail();
        previous.finish();
    }
    if (pages > 0) {
        QSqlQuery page(m_db);
        if (!page.prepare(QStringLiteral("INSERT INTO document_pages(document_id,page,body) VALUES(?,?,?)")))
            return fail();
        int number = 0;
        for (const auto slice : QStringView(text).split(u'\f')) {
            if (QThread::currentThread()->isInterruptionRequested())
                return fail();
            page.bindValue(0, source);
            page.bindValue(1, ++number);
            page.bindValue(2, slice.isEmpty() ? QStringLiteral("") : slice.toString());
            if (!page.exec())
                return fail();
            page.finish();
        }
    }
    if (!sourceHash.isEmpty() && !exec(m_db, QStringLiteral(
            "INSERT INTO document_sources(document_id,sha256,pages) VALUES (?,?,?)"), {source, sourceHash, pages}))
        return fail();
    // Supersede any earlier extraction of the same PDF in search. Keep the prior
    // text and source metadata so the correction remains traceable.
    if (pdfImagesChecked && !exec(m_db, QStringLiteral("UPDATE blocks SET active=0 WHERE active=1 "
            "AND document_id=(SELECT id FROM documents WHERE name=? AND digest=?)"),
            {name, pagedPrefix + sourceHash}))
        return fail();

    QSqlQuery saved(m_db), located(m_db), identical(m_db), sameTopic(m_db), otherTopic(m_db);
    if (!saved.prepare(QStringLiteral("INSERT INTO blocks(id,document_id,heading,excerpt,summary,keywords,first_line,"
            "last_line,digest,lexical,created) VALUES ("
            "max(coalesce((SELECT max(id) FROM blocks),0),"
            "coalesce((SELECT cast(value AS INTEGER) FROM state WHERE key='deletedBlockId'),0))+1,?,?,?,?,?,?,?,?,?,?)"))
        || !located.prepare(QStringLiteral("INSERT INTO block_pages(block_id,page) VALUES (?,?)"))
        || !identical.prepare(QStringLiteral("SELECT 1 FROM blocks WHERE digest IN (?,?) AND excerpt=? "
                                             "AND document_id!=? AND active=1 AND document_id IN (SELECT id FROM documents WHERE enabled=1) LIMIT 1"))
        || !sameTopic.prepare(QStringLiteral("SELECT id,summary,lexical FROM blocks WHERE heading=? AND document_id!=? "
                                            "AND active=1 AND document_id IN (SELECT id FROM documents WHERE enabled=1) ORDER BY id DESC LIMIT 120"))
        || !otherTopic.prepare(QStringLiteral("SELECT id,summary,lexical FROM blocks WHERE (heading!=? OR heading IS NULL) "
                                             "AND document_id!=? AND active=1 AND document_id IN (SELECT id FROM documents WHERE enabled=1) ORDER BY id DESC LIMIT ?")))
        return fail();
    struct Candidate { qint64 id; QString summary; QByteArray lexical; double threshold; };
    QList<Candidate> candidates;
    QString cachedHeading;
    bool hasCachedHeading = false;
    const auto readCandidates = [&candidates](QSqlQuery &query, double threshold) {
        if (!query.exec())
            return false;
        while (query.next())
            candidates.append({query.value(0).toLongLong(), query.value(1).toString(), query.value(2).toByteArray(), threshold});
        const bool valid = !query.lastError().isValid();
        query.finish();
        return valid;
    };
    QSet<QString> seenTopics;
    KnowledgeImport result;
    for (qsizetype i = 0; i < blocks.size(); ++i) {
        if (QThread::currentThread()->isInterruptionRequested())
            return fail();
        const auto &block = blocks.at(i);
        const QVariantList values{source, block.heading, block.text, block.summary, block.keywords.join(u'\n'),
            block.firstLine, block.lastLine, digests.at(i), lexical.at(i), created};
        for (qsizetype column = 0; column < values.size(); ++column)
            saved.bindValue(int(column), values.at(column));
        if (!saved.exec())
            return fail();
        const auto blockId = saved.lastInsertId().toLongLong();
        saved.finish();
        if (block.page > 0) {
            located.bindValue(0, blockId);
            located.bindValue(1, block.page);
            if (!located.exec())
                return fail();
            located.finish();
        }
        if (!seenTopics.contains(block.heading)) {
            seenTopics.insert(block.heading);
            result.topics.append(block.heading);
        }
        ++result.blocks;
        if (sourceType == QStringLiteral("chat"))
            continue;
        // Keep each source location, but do not generate conflicts for a passage
        // already present verbatim. Older databases used a normalized digest.
        identical.bindValue(0, digests.at(i));
        identical.bindValue(1, digest(block.text.simplified().toLower()));
        identical.bindValue(2, block.text);
        identical.bindValue(3, source);
        if (!identical.exec())
            return fail();
        const bool knownPassage = identical.next();
        if (identical.lastError().isValid())
            return fail();
        identical.finish();
        if (knownPassage)
            continue;
        if (!hasCachedHeading || cachedHeading != block.heading) {
            sameTopic.bindValue(0, block.heading);
            sameTopic.bindValue(1, source);
            candidates.clear();
            if (!readCandidates(sameTopic, 0.65))
                return fail();
            if (candidates.size() < 120) {
                otherTopic.bindValue(0, block.heading);
                otherTopic.bindValue(1, source);
                otherTopic.bindValue(2, 120 - candidates.size());
                if (!readCandidates(otherTopic, 0.84))
                    return fail();
            }
            cachedHeading = block.heading;
            hasCachedHeading = true;
        }
        if (candidates.isEmpty())
            continue;
        QVector<float> vector(256);
        std::memcpy(vector.data(), lexical.at(i).constData(), lexical.at(i).size());
        for (const auto &candidate : candidates) {
            if (cosine(vector, candidate.lexical) < candidate.threshold
                || !possibleConflict(candidate.summary, block.summary))
                continue;
            if (!exec(m_db, QStringLiteral("INSERT INTO conflicts(old_block,new_block,created) VALUES (?,?,?)"),
                      {candidate.id, blockId, created}) || !adjustConfidence(candidate.id, -1, QStringLiteral("新文档中发现可能冲突")))
                return fail();
            ++result.conflicts;
        }
    }
    const QString action = replaces ? QStringLiteral("library_replace")
        : reviewId ? QStringLiteral("library_ocr") : QStringLiteral("learn");
    if (QThread::currentThread()->isInterruptionRequested() || !logEvent(action, name) || !m_db.commit())
        return fail();
    result.saved = true;
    result.documentId = source;
    return result;
}

std::optional<QList<DocumentImport::Review>> KnowledgeStore::documentReviews() const
{
    QSqlQuery query(m_db);
    query.setForwardOnly(true);
    if (!m_ready || !query.exec(QStringLiteral("SELECT r.id,r.label,r.sha256,r.pages,r.pdf_images_checked,"
            "p.page_index,p.body,p.reference_text,p.needs_review,s.path,e.text,e.deferred,x.document_id FROM document_reviews r "
            "LEFT JOIN document_review_pages p ON p.review_id=r.id "
            "LEFT JOIN document_review_sources s ON s.review_id=r.id "
            "LEFT JOIN document_review_edits e ON e.review_id=p.review_id AND e.page_index=p.page_index "
            "LEFT JOIN document_review_replacements x ON x.review_id=r.id "
            "ORDER BY r.id,p.page_index")))
        return std::nullopt;

    QList<DocumentImport::Review> reviews;
    while (query.next()) {
        if (query.isNull(5))
            return std::nullopt;
        const qint64 id = query.value(0).toLongLong();
        if (reviews.isEmpty() || reviews.last().id != id) {
            reviews.append({query.value(1).toString(), query.value(2).toString(), {}, {},
                            query.value(3).toInt(), {}, query.value(4).toBool(), id, query.value(9).toString()});
        }
        auto &review = reviews.last();
        review.replaces = query.value(12).toLongLong();
        const int page = query.value(5).toInt();
        if (page != review.pages.size())
            return std::nullopt;
        review.pages.append(query.value(6).toString());
        if (!query.isNull(7))
            review.selectableText.insert(page, query.value(7).toString());
        if (query.value(8).toBool()) {
            review.checks.append(page);
            if (!query.isNull(10))
                review.edits.insert(page, {query.value(10).toString(), query.value(11).toBool()});
        }
    }
    for (const auto &review : reviews) {
        if (review.pages.size() != qMax(1, review.pagesInSource))
            return std::nullopt;
    }
    if (query.lastError().isValid())
        return std::nullopt;
    return reviews;
}

bool KnowledgeStore::addDocumentReview(const DocumentImport::Review &review)
{
    if (!m_ready || review.pages.size() != qMax(1, review.pagesInSource) || review.checks.isEmpty()
        || !m_db.transaction())
        return false;
    const auto fail = [this] { m_db.rollback(); return false; };
    QSqlQuery header(m_db), page(m_db);
    if (!header.prepare(QStringLiteral("INSERT INTO document_reviews(label,sha256,pages,pdf_images_checked) "
            "SELECT ?,?,?,? WHERE (SELECT COUNT(*) FROM document_reviews)<32"))
        || !page.prepare(QStringLiteral("INSERT INTO document_review_pages VALUES(?,?,?,?,?)")))
        return fail();
    header.addBindValue(review.label);
    header.addBindValue(review.hash);
    header.addBindValue(review.pagesInSource);
    header.addBindValue(review.pdfImagesChecked);
    if (!header.exec() || header.numRowsAffected() != 1)
        return fail();
    const qint64 id = header.lastInsertId().toLongLong();
    header.finish();
    if (!review.sourcePath.isEmpty() && !setDocumentReviewSource(id, review.sourcePath))
        return fail();
    if (review.replaces && !exec(m_db, QStringLiteral("INSERT INTO document_review_replacements VALUES(?,?)"),
                                 {id, review.replaces}))
        return fail();
    auto check = review.checks.cbegin();
    for (int index = 0; index < review.pages.size(); ++index) {
        const bool needsReview = check != review.checks.cend() && *check == index;
        if (needsReview)
            ++check;
        const auto &body = review.pages.at(index);
        page.bindValue(0, id);
        page.bindValue(1, index);
        page.bindValue(2, body.isNull() ? QStringLiteral("") : body);
        page.bindValue(3, review.selectableText.value(index));
        page.bindValue(4, needsReview);
        if (!page.exec())
            return fail();
        page.finish();
    }
    return check == review.checks.cend() && m_db.commit() ? true : fail();
}

bool KnowledgeStore::hasDocumentReview(const QString &name, const QString &hash) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT 1 FROM document_reviews WHERE label=? AND sha256=?")))
        return false;
    query.addBindValue(name);
    query.addBindValue(hash);
    return query.exec() && query.next();
}

bool KnowledgeStore::setDocumentReviewSource(qint64 id, const QString &path)
{
    return m_ready && exec(m_db, QStringLiteral("INSERT OR REPLACE INTO document_review_sources "
        "SELECT id,? FROM document_reviews WHERE id=?"), {path, id});
}

bool KnowledgeStore::saveDocumentReviewEdits(qint64 id, const QHash<int, DocumentImport::ReviewEdit> &edits)
{
    if (!m_ready || edits.isEmpty() || !m_db.transaction())
        return false;
    const auto fail = [this] { m_db.rollback(); return false; };
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("INSERT OR REPLACE INTO document_review_edits "
            "SELECT review_id,page_index,?,? FROM document_review_pages "
            "WHERE review_id=? AND page_index=? AND needs_review=1")))
        return fail();
    for (auto edit = edits.cbegin(); edit != edits.cend(); ++edit) {
        query.bindValue(0, edit->text.isNull() ? QStringLiteral("") : edit->text);
        query.bindValue(1, edit->deferred);
        query.bindValue(2, id);
        query.bindValue(3, edit.key());
        if (!query.exec() || query.numRowsAffected() != 1) {
            query.finish();
            return fail();
        }
        query.finish();
    }
    return m_db.commit() ? true : fail();
}

bool KnowledgeStore::confirmDocumentReviewPage(qint64 id, int page, const QString &text)
{
    return saveDocumentReviewPages(id, {{page, text}}, true);
}

bool KnowledgeStore::confirmDocumentReviewPages(qint64 id, const QHash<int, QString> &pages)
{
    return saveDocumentReviewPages(id, pages, false);
}

bool KnowledgeStore::saveDocumentReviewPages(qint64 id, const QHash<int, QString> &pages, bool firstOnly)
{
    if (!m_ready || pages.isEmpty() || !m_db.transaction())
        return false;
    const auto fail = [this] { m_db.rollback(); return false; };
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("UPDATE document_review_pages SET body=?,needs_review=0,reference_text=NULL "
            "WHERE review_id=? AND page_index=? AND needs_review=1 "
            "AND (?=0 OR page_index=(SELECT MIN(page_index) FROM document_review_pages "
            "WHERE review_id=? AND needs_review=1))")))
        return fail();
    for (auto page = pages.cbegin(); page != pages.cend(); ++page) {
        query.bindValue(0, page.value());
        query.bindValue(1, id);
        query.bindValue(2, page.key());
        query.bindValue(3, firstOnly);
        query.bindValue(4, id);
        if (!query.exec() || query.numRowsAffected() != 1) {
            query.finish();
            return fail();
        }
        query.finish();
        if (!exec(m_db, QStringLiteral("DELETE FROM document_review_edits WHERE review_id=? AND page_index=?"),
                  {id, page.key()}))
            return fail();
    }
    return m_db.commit() ? true : fail();
}

bool KnowledgeStore::removeDocumentReview(qint64 id, bool confirmedOnly)
{
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("DELETE FROM document_reviews WHERE id=? AND (?=0 OR NOT EXISTS("
            "SELECT 1 FROM document_review_pages WHERE review_id=? AND needs_review=1))")))
        return false;
    query.addBindValue(id);
    query.addBindValue(confirmedOnly);
    query.addBindValue(id);
    if (!query.exec() || query.numRowsAffected() != 1)
        return false;
    query.finish();
    return exec(m_db, QStringLiteral("DELETE FROM document_review_pages WHERE review_id=?"), {id})
        && exec(m_db, QStringLiteral("DELETE FROM document_review_edits WHERE review_id=?"), {id})
        && exec(m_db, QStringLiteral("DELETE FROM document_review_sources WHERE review_id=?"), {id})
        && exec(m_db, QStringLiteral("DELETE FROM document_review_replacements WHERE review_id=?"), {id});
}

bool KnowledgeStore::discardDocumentReview(qint64 id)
{
    if (!m_ready || !m_db.transaction())
        return false;
    if (removeDocumentReview(id, false) && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

QList<KnowledgeBlock> KnowledgeStore::search(const QString &question, int limit,
                                           const QString &model, const QVector<float> &embedding,
                                           const QList<qint64> &documentIds, double minimumEvidence) const
{
    const auto queryTerms = terms(question);
    if (queryTerms.isEmpty() || !m_ready)
        return {};
    const auto vector = localVector(queryTerms);
    const auto attention = memories(QStringLiteral("structured"), QStringLiteral("high_attention"), 40);
    QHash<QString, double> weights;
    double total = 0;
    double unindexedWeight = 0;
    QStringList indexedTerms;
    for (auto it = queryTerms.constBegin(); it != queryTerms.constEnd(); ++it) {
        const double weight = it.key().size() > 1 ? qMin(5, int(it.key().size())) : 0.08;
        weights.insert(it.key(), weight);
        total += weight;
        if (it.key().size() >= 3)
            indexedTerms.append(u'"' + it.key() + u'"');
        else
            unindexedWeight += weight;
    }
    if (total < 1.0 && embedding.isEmpty())
        return {};
    const auto matchedWeight = [&weights](const QString &text) {
        const QString field = text.toLower();
        double found = 0;
        for (auto it = weights.constBegin(); it != weights.constEnd(); ++it) {
            if (field.contains(it.key()))
                found += it.value();
        }
        return found;
    };

    // Keep the shortlist and full scorer on the same SQLite snapshot.
    QSqlDatabase database = m_db;
    const QString scope = documentIds.isEmpty() ? QString()
        : QStringLiteral(" AND b.document_id IN (") + QStringList(documentIds.size(), QStringLiteral("?")).join(u',') + u')';
    const bool indexed = m_ftsReady && !indexedTerms.isEmpty() && unindexedWeight < 1.0;
    const bool canShortlist = (indexed || embedding.isEmpty()) && database.transaction();
    bool shortlisted = false;
    QList<qint64> candidateIds;
    if (canShortlist) {
        constexpr qsizetype MaxCandidates = 256;
        QSqlQuery candidates(database);
        candidates.setForwardOnly(true);
        const QString source = indexed ? QStringLiteral(" FROM knowledge_fts_v1 "
            "JOIN blocks b ON b.id=knowledge_fts_v1.rowid JOIN documents d ON d.id=b.document_id "
            "WHERE knowledge_fts_v1 MATCH ? AND b.active=1 AND d.enabled=1")
            : QStringLiteral(" FROM blocks b JOIN documents d ON d.id=b.document_id WHERE b.active=1 AND d.enabled=1");
        if (candidates.prepare(QStringLiteral("SELECT b.id,d.name,b.heading,b.excerpt") + source + scope)) {
            if (indexed)
                candidates.addBindValue(indexedTerms.join(QStringLiteral(" OR ")));
            for (const auto id : documentIds)
                candidates.addBindValue(id);
        }
        if (candidates.exec()) {
            while (!QThread::currentThread()->isInterruptionRequested() && candidates.next()) {
                if (matchedWeight(candidates.value(1).toString() + u' ' + candidates.value(2).toString()
                                  + u' ' + candidates.value(3).toString()) >= 1.0) {
                    candidateIds.append(candidates.value(0).toLongLong());
                    if (candidateIds.size() > MaxCandidates)
                        break;
                }
            }
            shortlisted = !candidates.lastError().isValid() && candidateIds.size() <= MaxCandidates;
        }
        candidates.finish();
        if (shortlisted && !embedding.isEmpty()) {
            QSet<qint64> known(candidateIds.cbegin(), candidateIds.cend());
            QSqlQuery dense(database);
            dense.setForwardOnly(true);
            if (!dense.prepare(QStringLiteral("SELECT b.id,b.embedding") + blocksFrom
                + QStringLiteral("WHERE b.active=1 AND d.enabled=1 AND b.embedding_model=?") + scope)) {
                shortlisted = false;
            } else {
                dense.addBindValue(model);
                for (const auto id : documentIds)
                    dense.addBindValue(id);
                shortlisted = dense.exec();
                while (shortlisted && !QThread::currentThread()->isInterruptionRequested() && dense.next()) {
                    const auto id = dense.value(0).toLongLong();
                    if (!known.contains(id) && cosine(embedding, dense.value(1).toByteArray()) >= 0.64) {
                        candidateIds.append(id);
                        shortlisted = candidateIds.size() <= MaxCandidates;
                    }
                }
                shortlisted = shortlisted && !dense.lastError().isValid();
            }
        }
    }
    if ((shortlisted && candidateIds.isEmpty()) || QThread::currentThread()->isInterruptionRequested()) {
        if (canShortlist)
            database.rollback();
        return {};
    }
    QString sql = selectBlocks + QStringLiteral("WHERE b.active=1 AND d.enabled=1");
    sql += scope;
    if (shortlisted)
        sql += QStringLiteral(" AND b.id IN (") + QStringList(candidateIds.size(), QStringLiteral("?")).join(u',') + u')';
    sql += QStringLiteral(" ORDER BY b.id DESC");
    QSqlQuery query(database);
    query.setForwardOnly(true);
    const bool prepared = query.prepare(sql);
    if (prepared) {
        for (const auto id : documentIds)
            query.addBindValue(id);
    }
    if (prepared && shortlisted) {
        for (const qint64 id : std::as_const(candidateIds))
            query.addBindValue(id);
    }
    if (!prepared || !query.exec()) {
        if (canShortlist)
            database.rollback();
        return {};
    }
    const int maxMatches = qBound(1, limit, 20);
    QList<KnowledgeBlock> matches;
    while (!QThread::currentThread()->isInterruptionRequested() && query.next()) {
        const QString heading = query.value(2).toString();
        const QString excerpt = query.value(3).toString();
        const double found = matchedWeight(query.value(1).toString() + u' ' + heading + u' ' + excerpt);
        const double semantic = !embedding.isEmpty() && query.value(11).toString() == model
            ? cosine(embedding, query.value(10).toByteArray()) : 0.0;
        if (found < 1.0 && semantic < 0.64)
            continue;
        const double textSimilarity = qMax(0.0, cosine(vector, query.value(9).toByteArray())) * 0.22;
        const double semanticSimilarity = qMax(0.0, semantic) * 0.42;
        const double evidence = minimumEvidence > 0.0
            ? matchedWeight(excerpt) / qMax(1.0, total) * 0.67 + textSimilarity + semanticSimilarity : 0.0;
        if (evidence < minimumEvidence)
            continue;
        double score = found / qMax(1.0, total) * 0.67 + textSimilarity + semanticSimilarity
            + query.value(8).toInt() * 0.018
            + (query.value(13).toBool() ? 0.14 : 0.0) - (query.value(14).toBool() ? 0.12 : 0.0);
        if (attention.contains(heading))
            score += 0.04;
        if (score < 0.13 || (matches.size() == maxMatches && score <= matches.last().score))
            continue;
        auto block = blockFromQuery(query);
        block.score = score;
        const auto position = std::upper_bound(matches.cbegin(), matches.cend(), score,
            [](double score, const KnowledgeBlock &entry) { return score > entry.score; });
        const auto index = position - matches.cbegin();
        matches.insert(index, block);
        if (matches.size() > maxMatches)
            matches.removeLast();
    }
    const bool valid = !query.lastError().isValid();
    query.finish();
    if (canShortlist)
        database.rollback();
    return valid && !QThread::currentThread()->isInterruptionRequested() ? matches : QList<KnowledgeBlock>{};
}

QList<KnowledgeBlock> KnowledgeStore::activeBlocks(const QList<qint64> &ids) const
{
    QSqlQuery query(m_db);
    QList<KnowledgeBlock> blocks;
    if (!m_ready || ids.isEmpty() || !query.prepare(selectBlocks
        + QStringLiteral("WHERE b.active=1 AND d.enabled=1 AND b.id IN (")
        + QStringList(ids.size(), QStringLiteral("?")).join(u',') + u')'))
        return blocks;
    for (const auto id : ids)
        query.addBindValue(id);
    if (query.exec()) {
        while (query.next())
            blocks.append(blockFromQuery(query));
    }
    return blocks;
}

QList<KnowledgeBlock> KnowledgeStore::documentOverviewBlocks(const QList<qint64> &documentIds, int limit) const
{
    QList<KnowledgeBlock> blocks;
    if (!m_ready || documentIds.isEmpty() || limit <= 0 || QThread::currentThread()->isInterruptionRequested())
        return blocks;
    QList<qint64> unique;
    for (const auto id : documentIds) {
        if (id > 0 && !unique.contains(id))
            unique.append(id);
    }
    for (qsizetype documentIndex = 0; documentIndex < unique.size(); ++documentIndex) {
        if (blocks.size() >= limit || QThread::currentThread()->isInterruptionRequested())
            break;
        const qint64 document = unique.at(documentIndex);
        const int remainingDocuments = int(unique.size() - documentIndex);
        const int remainingSlots = limit - int(blocks.size());
        const int wanted = qBound(1, (remainingSlots + remainingDocuments - 1) / remainingDocuments, remainingSlots);
        int total = 0;
        QSqlQuery count(m_db);
        if (count.prepare(QStringLiteral("SELECT count(*) FROM blocks b JOIN documents d ON d.id=b.document_id "
                                         "WHERE b.document_id=? AND b.active=1 AND d.enabled=1"))) {
            count.addBindValue(document);
            if (count.exec() && count.next())
                total = count.value(0).toInt();
        }
        count.finish();
        if (total <= 0)
            continue;
        QList<int> offsets;
        if (total <= wanted) {
            for (int index = 0; index < total; ++index)
                offsets.append(index);
        } else if (wanted == 1) {
            offsets.append(0);
        } else {
            for (int index = 0; index < wanted; ++index) {
                const int offset = int(qRound(double(index) * double(total - 1) / double(wanted - 1)));
                if (!offsets.contains(offset))
                    offsets.append(offset);
            }
        }
        for (const int offset : offsets) {
            if (blocks.size() >= limit)
                break;
            QSqlQuery query(m_db);
            if (!query.prepare(selectBlocks
                    + QStringLiteral("WHERE b.document_id=? AND b.active=1 AND d.enabled=1 ORDER BY b.id ASC LIMIT 1 OFFSET ?")))
                continue;
            query.addBindValue(document);
            query.addBindValue(offset);
            if (query.exec() && query.next())
                blocks.append(blockFromQuery(query));
            query.finish();
        }
    }
    return blocks;
}

QVariantList KnowledgeStore::conflicts(const QList<KnowledgeBlock> &related) const
{
    QSqlQuery query(m_db);
    QVariantList rows;
    QString sql = QStringLiteral("SELECT c.id,old.name,a.summary,newer.name,b.summary,a.id,b.id "
        "FROM conflicts c JOIN blocks a ON a.id=c.old_block JOIN blocks b ON b.id=c.new_block "
        "JOIN documents old ON old.id=a.document_id JOIN documents newer ON newer.id=b.document_id "
        "WHERE c.preferred IS NULL AND old.enabled=1 AND newer.enabled=1 AND a.active=1 AND b.active=1");
    if (!related.isEmpty()) {
        const QString ids = QStringList(related.size(), QStringLiteral("?")).join(u',');
        sql += QStringLiteral(" AND (c.old_block IN (%1) OR c.new_block IN (%1))").arg(ids);
    }
    if (!m_ready || !query.prepare(sql + (related.isEmpty() ? QStringLiteral(" ORDER BY c.id DESC") : QStringLiteral(" ORDER BY c.id DESC LIMIT 1"))))
        return {};
    for (int side = 0; side < 2; ++side) {
        for (const auto &block : related)
            query.addBindValue(block.id);
    }
    if (query.exec()) {
        while (query.next())
            rows.append(QVariantMap{{QStringLiteral("id"), query.value(0)}, {QStringLiteral("oldDocument"), query.value(1)},
                {QStringLiteral("oldText"), query.value(2)}, {QStringLiteral("newDocument"), query.value(3)},
                {QStringLiteral("newText"), query.value(4)}, {QStringLiteral("oldId"), query.value(5)},
                {QStringLiteral("newId"), query.value(6)}});
    }
    return rows;
}

int KnowledgeStore::pendingConflictCount() const
{
    QSqlQuery query(m_db);
    return m_ready && query.exec(QStringLiteral("SELECT count(*) FROM conflicts c "
        "JOIN blocks a ON a.id=c.old_block JOIN blocks b ON b.id=c.new_block "
        "JOIN documents old ON old.id=a.document_id JOIN documents newer ON newer.id=b.document_id "
        "WHERE c.preferred IS NULL AND old.enabled=1 AND newer.enabled=1 AND a.active=1 AND b.active=1")) && query.next()
        ? query.value(0).toInt() : 0;
}

QList<KnowledgeBlock> KnowledgeStore::recentBlocks(int limit) const
{
    QList<KnowledgeBlock> blocks;
    if (!m_ready)
        return blocks;
    QSqlQuery query(m_db);
    query.prepare(selectBlocks + QStringLiteral("WHERE b.active=1 AND d.enabled=1 ORDER BY b.id DESC LIMIT ?"));
    query.addBindValue(limit);
    if (query.exec()) {
        while (query.next())
            blocks.append(blockFromQuery(query));
    }
    return blocks;
}

QList<KnowledgeBlock> KnowledgeStore::reviewBlocks(const QDateTime &before) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(selectBlocks + QStringLiteral(
        "WHERE b.id IN (SELECT min(k.id) FROM blocks k JOIN documents doc ON doc.id=k.document_id "
        "WHERE k.active=1 AND k.confidence>=0 AND doc.enabled=1 "
        "AND NOT EXISTS(SELECT 1 FROM idle_review_history h WHERE h.context='document:' || doc.id AND h.next_allowed>?) "
        "AND NOT EXISTS(SELECT 1 FROM conflicts c WHERE c.preferred IS NULL AND c.new_block=k.id) "
        "AND NOT EXISTS(SELECT 1 FROM conflicts c WHERE c.preferred IS NULL AND c.old_block=k.id) "
        "GROUP BY doc.id HAVING max(coalesce(k.last_used,k.created))<=? "
        "ORDER BY max(coalesce(k.last_used,k.created)) DESC LIMIT 16) ORDER BY b.created DESC,b.id DESC")))
        return {};
    query.addBindValue(now());
    query.addBindValue(before.toUTC().toString(Qt::ISODateWithMs));
    QList<KnowledgeBlock> blocks;
    if (query.exec()) {
        while (query.next())
            blocks.append(blockFromQuery(query));
    }
    return query.lastError().isValid() ? QList<KnowledgeBlock>{} : blocks;
}

QList<KnowledgeBlock> KnowledgeStore::unreviewedBlocks(const QDateTime &before) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(selectBlocks + QStringLiteral(
        "WHERE b.id IN (SELECT min(k.id) FROM blocks k JOIN documents doc ON doc.id=k.document_id "
        "WHERE k.active=1 AND k.confidence>=0 AND k.last_used IS NULL AND k.created<=? AND doc.enabled=1 "
        "AND EXISTS(SELECT 1 FROM blocks seen WHERE seen.document_id=doc.id AND seen.active=1 AND seen.last_used IS NOT NULL) "
        "AND NOT EXISTS(SELECT 1 FROM idle_review_history h WHERE h.context='document:' || doc.id AND h.next_allowed>?) "
        "AND NOT EXISTS(SELECT 1 FROM conflicts c WHERE c.preferred IS NULL AND (c.old_block=k.id OR c.new_block=k.id)) "
        "GROUP BY doc.id ORDER BY max(k.created) DESC LIMIT 16) ORDER BY b.created DESC,b.id DESC")))
        return {};
    query.addBindValue(before.toUTC().toString(Qt::ISODateWithMs));
    query.addBindValue(now());
    QList<KnowledgeBlock> blocks;
    if (query.exec()) {
        while (query.next())
            blocks.append(blockFromQuery(query));
    }
    return query.lastError().isValid() ? QList<KnowledgeBlock>{} : blocks;
}

QList<QuizReviewGap> KnowledgeStore::quizReviewGaps() const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(blockColumns + QStringLiteral(",gap.terms,gap.missed") + blocksFrom + QStringLiteral(
        "JOIN (SELECT block_id,group_concat(term,'、') AS terms,min(due) AS due,max(missed) AS missed FROM ("
        "SELECT block_id,term,due,1-recalled AS missed FROM quiz_schedule WHERE due<=? "
        "UNION ALL SELECT block_id,term,updated,1 FROM quiz_review_gaps g WHERE NOT EXISTS("
        "SELECT 1 FROM quiz_schedule s WHERE s.block_id=g.block_id AND s.term=g.term)) "
        "GROUP BY block_id) gap ON gap.block_id=b.id WHERE b.active=1 AND d.enabled=1 "
        "AND NOT EXISTS(SELECT 1 FROM idle_review_history h "
        "WHERE h.context='quiz:' || b.id AND h.next_allowed>?) "
        "ORDER BY gap.missed DESC,gap.due,b.id DESC LIMIT 16")))
        return {};
    query.addBindValue(now());
    query.addBindValue(now());
    QList<QuizReviewGap> gaps;
    if (query.exec()) {
        while (query.next())
            gaps.append({blockFromQuery(query), query.value(18).toString(), query.value(19).toBool()});
    }
    return query.lastError().isValid() ? QList<QuizReviewGap>{} : gaps;
}

QList<QuizReviewCard> KnowledgeStore::quizReviewCards(bool missedOnly, int limit, qint64 document) const
{
    QSqlQuery query(m_db);
    const auto condition = missedOnly ? QStringLiteral("AND card.missed=1 ") : QStringLiteral("AND card.due<=? ");
    if (!m_ready || !query.prepare(blockColumns + QStringLiteral(",card.term,card.due,card.missed") + reviewCardsFrom
        + condition + QStringLiteral("AND (?=0 OR b.document_id=?) ORDER BY card.due,card.block_id,card.term LIMIT ?")))
        return {};
    if (!missedOnly)
        query.addBindValue(now());
    query.addBindValue(document);
    query.addBindValue(document);
    query.addBindValue(qBound(1, limit, 501));
    QList<QuizReviewCard> cards;
    if (query.exec()) {
        while (query.next())
            cards.append({blockFromQuery(query), query.value(18).toString(), query.value(19).toString(), query.value(20).toBool()});
    }
    return query.lastError().isValid() ? QList<QuizReviewCard>{} : cards;
}

int KnowledgeStore::dueQuizReviewCount() const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT count(*)") + reviewCardsFrom + QStringLiteral("AND card.due<=?")))
        return 0;
    query.addBindValue(now());
    return query.exec() && query.next() ? query.value(0).toInt() : 0;
}

int KnowledgeStore::completedDueReviews(const QDate &date) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT due_reviewed FROM study_activity WHERE day=?")))
        return 0;
    query.addBindValue(date.toString(Qt::ISODate));
    return query.exec() && query.next() ? query.value(0).toInt() : 0;
}

bool KnowledgeStore::updateQuizReviewGap(qint64 block, const QString &term, bool needsReview)
{
    if (!m_ready || term.isEmpty())
        return false;
    if (!needsReview)
        return exec(m_db, QStringLiteral("DELETE FROM quiz_review_gaps WHERE block_id=? AND term=?"), {block, term});
    return exec(m_db, QStringLiteral("INSERT INTO quiz_review_gaps(block_id,term,updated) VALUES(?,?,?) "
        "ON CONFLICT(block_id,term) DO UPDATE SET updated=excluded.updated"), {block, term, now()});
}

bool KnowledgeStore::scheduleQuizReview(qint64 block, const QString &term, bool recalled)
{
    if (!m_ready || term.isEmpty() || !m_db.transaction())
        return false;
    const auto save = [&] {
        QSqlQuery query(m_db);
        if (!query.prepare(QStringLiteral("SELECT stability,difficulty,reviewed,due FROM quiz_schedule "
                                          "WHERE block_id=? AND term=?")))
            return false;
        query.addBindValue(block);
        query.addBindValue(term);
        if (!query.exec())
            return false;
        ReviewSchedule::Card card;
        const auto current = QDateTime::currentDateTimeUtc();
        int elapsedDays = 0;
        bool wasDue = false;
        if (query.next()) {
            card = {query.value(0).toDouble(), query.value(1).toDouble()};
            elapsedDays = int(qMax<qint64>(0, QDateTime::fromString(query.value(2).toString(),
                Qt::ISODateWithMs).secsTo(current) / 86400));
            wasDue = query.value(3).toString() <= current.toString(Qt::ISODateWithMs);
        } else {
            QSqlQuery legacy(m_db);
            legacy.prepare(QStringLiteral("SELECT 1 FROM quiz_review_gaps WHERE block_id=? AND term=?"));
            legacy.addBindValue(block);
            legacy.addBindValue(term);
            if (!legacy.exec())
                return false;
            wasDue = legacy.next();
        }
        query.finish();
        card = ReviewSchedule::review(card, elapsedDays, recalled);
        QSqlQuery update(m_db);
        if (!update.prepare(QStringLiteral("INSERT INTO quiz_schedule(block_id,term,stability,difficulty,reviewed,due,recalled) "
            "SELECT id,?,?,?,?,?,? FROM blocks WHERE id=? "
            "ON CONFLICT(block_id,term) DO UPDATE SET stability=excluded.stability,difficulty=excluded.difficulty,"
            "reviewed=excluded.reviewed,due=excluded.due,recalled=excluded.recalled")))
            return false;
        const QVariantList values{term, card.stability, card.difficulty, current.toString(Qt::ISODateWithMs),
             current.addDays(ReviewSchedule::interval(card)).toString(Qt::ISODateWithMs), recalled, block};
        for (const auto &value : values)
            update.addBindValue(value);
        return update.exec() && update.numRowsAffected() == 1 && updateQuizReviewGap(block, term, false)
            && exec(m_db, QStringLiteral("DELETE FROM idle_review_history WHERE context=?"),
                    {QStringLiteral("quiz:%1").arg(block)})
            && exec(m_db, QStringLiteral("INSERT INTO study_activity(day,reviews,recalled,due_reviewed) VALUES(?,1,?,?) "
                "ON CONFLICT(day) DO UPDATE SET reviews=reviews+1,recalled=recalled+excluded.recalled,"
                "due_reviewed=due_reviewed+excluded.due_reviewed"),
                {current.toLocalTime().date().toString(Qt::ISODate), recalled, wasDue});
    };
    if (save() && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::discardQuizReview(qint64 block, const QString &term)
{
    return m_ready && exec(m_db, QStringLiteral("DELETE FROM quiz_schedule WHERE block_id=? AND term=?"), {block, term});
}

QVariantList KnowledgeStore::studyPlan(bool todayOnly, int offset, bool courseSchedule) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT id,kind,title,due,completed,start_time,weekly,"
        "EXISTS(SELECT 1 FROM study_recurring_completions r WHERE r.task_id=t.id AND r.next_due=t.due) "
        "FROM study_tasks t WHERE (?=0 OR (kind='class' AND completed='')) "
        "AND (?=0 OR (due<=? AND completed='') OR completed=?) "
        "ORDER BY (completed!=''),due,start_time,id LIMIT 21 OFFSET ?")))
        return {};
    const auto today = QDate::currentDate().toString(Qt::ISODate);
    query.addBindValue(courseSchedule);
    query.addBindValue(todayOnly);
    query.addBindValue(today);
    query.addBindValue(today);
    query.addBindValue(qMax(0, offset));
    if (!query.exec())
        return {};
    QVariantList result;
    while (query.next()) {
        result.append(QVariantMap{{QStringLiteral("id"), QString::number(query.value(0).toLongLong())},
            {QStringLiteral("kind"), query.value(1)}, {QStringLiteral("title"), query.value(2)},
            {QStringLiteral("date"), query.value(3)}, {QStringLiteral("done"), !query.value(4).toString().isEmpty()},
            {QStringLiteral("time"), query.value(5)}, {QStringLiteral("weekly"), query.value(6).toBool()},
            {QStringLiteral("canUndo"), query.value(7).toBool()}});
    }
    return result;
}

bool KnowledgeStore::saveStudyTask(qint64 id, const QString &kind, const QString &title, const QDate &date,
                                  const QTime &time, bool weekly)
{
    const QString name = title.simplified();
    if (!m_ready || id < 0 || name.isEmpty() || name.size() > 160 || !date.isValid()
        || (kind != QStringLiteral("task") && kind != QStringLiteral("goal") && kind != QStringLiteral("class")))
        return false;
    if (weekly && kind != QStringLiteral("class"))
        return false;
    const QString due = date.toString(Qt::ISODate);
    const QString start = time.isValid() ? time.toString(QStringLiteral("HH:mm")) : QStringLiteral("");
    if (!id)
        return exec(m_db, QStringLiteral("INSERT INTO study_tasks(kind,title,due,start_time,weekly) VALUES(?,?,?,?,?)"),
                    {kind, name, due, start, weekly});
    return exec(m_db, QStringLiteral("UPDATE study_tasks SET reminded=CASE WHEN due=? AND start_time=? THEN reminded ELSE '' END,"
        "kind=?,title=?,due=?,start_time=?,weekly=? WHERE id=?"),
        {due, start, kind, name, due, start, weekly, id});
}

bool KnowledgeStore::completeStudyTask(qint64 id, bool complete)
{
    if (!m_ready || id <= 0 || !m_db.transaction())
        return false;
    const auto update = [&] {
        QSqlQuery task(m_db);
        task.prepare(QStringLiteral("SELECT due,weekly,completed FROM study_tasks WHERE id=?"));
        task.addBindValue(id);
        if (!task.exec() || !task.next())
            return false;
        const QString due = task.value(0).toString();
        const bool weekly = task.value(1).toBool() && task.value(2).toString().isEmpty();
        task.finish();
        const QDate today = QDate::currentDate();
        if (!weekly)
            return exec(m_db, QStringLiteral("UPDATE study_tasks SET completed=CASE WHEN ? "
                "THEN coalesce(nullif(completed,''),?) ELSE '' END WHERE id=?"), {complete, today.toString(Qt::ISODate), id});
        if (!complete) {
            QSqlQuery occurrence(m_db);
            occurrence.prepare(QStringLiteral("SELECT due FROM study_recurring_completions WHERE task_id=? AND next_due=? "
                                              "ORDER BY due DESC LIMIT 1"));
            occurrence.addBindValue(id);
            occurrence.addBindValue(due);
            if (!occurrence.exec() || !occurrence.next())
                return false;
            const QString previous = occurrence.value(0).toString();
            occurrence.finish();
            return exec(m_db, QStringLiteral("DELETE FROM study_recurring_completions WHERE task_id=? AND due=?"), {id, previous})
                && exec(m_db, QStringLiteral("UPDATE study_tasks SET due=? WHERE id=?"), {previous, id});
        }
        const QDate current = QDate::fromString(due, Qt::ISODate);
        if (!current.isValid() || current > today)
            return false;
        const auto occurrence = current.addDays((current.daysTo(today) / 7) * 7);
        const auto next = occurrence.addDays(7).toString(Qt::ISODate);
        return exec(m_db, QStringLiteral("INSERT INTO study_recurring_completions(task_id,due,next_due,completed) VALUES(?,?,?,?)"),
                    {id, occurrence.toString(Qt::ISODate), next, today.toString(Qt::ISODate)})
            && exec(m_db, QStringLiteral("UPDATE study_tasks SET due=? WHERE id=?"), {next, id});
    };
    if (update() && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::deleteStudyTask(qint64 id)
{
    return m_ready && id > 0 && exec(m_db, QStringLiteral("DELETE FROM study_tasks WHERE id=?"), {id});
}

QVariantMap KnowledgeStore::pendingStudyReminder(const QDateTime &localTime) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !localTime.isValid() || !query.prepare(QStringLiteral("SELECT id,title,kind,next_date||'T'||start_time FROM ("
        "SELECT id,title,kind,start_time,reminded,CASE WHEN weekly=1 AND due<=? "
        "THEN date(?, '-' || ((CAST(julianday(?) - julianday(due) AS INTEGER)) % 7) || ' days') ELSE due END next_date "
        "FROM study_tasks WHERE completed='' AND start_time!='') WHERE next_date||'T'||start_time BETWEEN ? AND ? "
        "AND reminded != next_date||'T'||start_time ORDER BY next_date,start_time,id LIMIT 1")))
        return {};
    const auto date = localTime.date().toString(Qt::ISODate);
    const auto format = QStringLiteral("yyyy-MM-dd'T'HH:mm");
    for (const auto &value : QVariantList{date, date, date, localTime.addSecs(-3 * 60 * 60).toString(format), localTime.toString(format)})
        query.addBindValue(value);
    if (!query.exec() || !query.next())
        return {};
    return {{QStringLiteral("id"), QString::number(query.value(0).toLongLong())}, {QStringLiteral("title"), query.value(1)},
        {QStringLiteral("kind"), query.value(2)}, {QStringLiteral("scheduled"), query.value(3)}};
}

bool KnowledgeStore::markStudyReminder(qint64 id, const QString &scheduled)
{
    return m_ready && id > 0 && !scheduled.isEmpty() && exec(m_db, QStringLiteral("UPDATE study_tasks SET reminded=? WHERE id=?"),
                                                           {scheduled, id});
}

bool KnowledgeStore::saveStudyNote(qint64 block, bool highlighted, const QString &note)
{
    const QString content = note.trimmed();
    if (!m_ready || block <= 0 || content.size() > 4000)
        return false;
    if (!highlighted && content.isEmpty())
        return exec(m_db, QStringLiteral("DELETE FROM study_notes WHERE block_id=?"), {block});
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("INSERT INTO study_notes(block_id,highlighted,note,updated) "
        "SELECT id,?,?,? FROM blocks WHERE id=? ON CONFLICT(block_id) DO UPDATE SET "
        "highlighted=excluded.highlighted,note=excluded.note,updated=excluded.updated")))
        return false;
    for (const auto &value : QVariantList{highlighted, content, now(), block})
        query.addBindValue(value);
    return query.exec() && query.numRowsAffected() == 1;
}

QVariantList KnowledgeStore::studyNotes(int offset) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT b.id,d.id,d.name,coalesce(p.page,0),b.first_line,b.summary,"
        "n.highlighted,n.note,d.enabled FROM study_notes n JOIN blocks b ON b.id=n.block_id "
        "JOIN documents d ON d.id=b.document_id LEFT JOIN block_pages p ON p.block_id=b.id "
        "ORDER BY n.updated DESC,b.id DESC LIMIT 21 OFFSET ?")))
        return {};
    query.addBindValue(qMax(0, offset));
    if (!query.exec())
        return {};
    QVariantList result;
    while (query.next()) {
        result.append(QVariantMap{{QStringLiteral("id"), QString::number(query.value(0).toLongLong())},
            {QStringLiteral("documentId"), QString::number(query.value(1).toLongLong())},
            {QStringLiteral("name"), query.value(2)}, {QStringLiteral("page"), query.value(3)},
            {QStringLiteral("firstLine"), query.value(4)}, {QStringLiteral("summary"), query.value(5)},
            {QStringLiteral("highlighted"), query.value(6)}, {QStringLiteral("note"), query.value(7)},
            {QStringLiteral("enabled"), query.value(8)}});
    }
    return result;
}

bool KnowledgeStore::recordStudyFocus(int seconds)
{
    return m_ready && seconds > 0 && exec(m_db, QStringLiteral("INSERT INTO study_activity(day,focus_seconds,focus_sessions) "
        "VALUES(?,?,1) ON CONFLICT(day) DO UPDATE SET focus_seconds=focus_seconds+excluded.focus_seconds,"
        "focus_sessions=focus_sessions+1"), {QDate::currentDate().toString(Qt::ISODate), seconds});
}

QVariantMap KnowledgeStore::studyReport(const QDate &from, const QDate &through) const
{
    if (!m_ready || !from.isValid() || !through.isValid() || through < from)
        return {};
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("SELECT coalesce(sum(focus_seconds),0),coalesce(sum(focus_sessions),0),"
        "coalesce(sum(reviews),0),coalesce(sum(recalled),0),coalesce(sum(due_reviewed),0),"
        "((SELECT count(*) FROM study_tasks WHERE completed BETWEEN :first AND :last) + "
        "(SELECT count(*) FROM study_recurring_completions WHERE completed BETWEEN :first AND :last)),"
        "(SELECT count(*) FROM study_tasks WHERE due BETWEEN :first AND :last AND completed=''),"
        "(SELECT count(DISTINCT nullif(b.heading,'')) FROM blocks b JOIN documents d ON d.id=b.document_id "
        "WHERE b.active=1 AND d.enabled=1 AND substr(b.created,1,10)<=:last),"
        "(SELECT count(DISTINCT nullif(b.heading,'')) FROM blocks b JOIN documents d ON d.id=b.document_id "
        "WHERE b.active=1 AND d.enabled=1 AND substr(b.created,1,10) BETWEEN :first AND :last) "
        "FROM study_activity WHERE day BETWEEN :first AND :last")))
        return {};
    query.bindValue(QStringLiteral(":first"), from.toString(Qt::ISODate));
    query.bindValue(QStringLiteral(":last"), through.toString(Qt::ISODate));
    if (!query.exec() || !query.next())
        return {};
    return {{QStringLiteral("from"), from.toString(Qt::ISODate)}, {QStringLiteral("through"), through.toString(Qt::ISODate)},
        {QStringLiteral("focusSeconds"), query.value(0)}, {QStringLiteral("focusSessions"), query.value(1)},
        {QStringLiteral("reviews"), query.value(2)}, {QStringLiteral("recalled"), query.value(3)},
        {QStringLiteral("dueReviewed"), query.value(4)}, {QStringLiteral("tasksDone"), query.value(5)},
        {QStringLiteral("tasksPending"), query.value(6)}, {QStringLiteral("topics"), query.value(7)},
        {QStringLiteral("newTopics"), query.value(8)}};
}

bool KnowledgeStore::quizTermAvailable(qint64 block, const QString &term) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT NOT EXISTS(SELECT 1 FROM quiz_schedule "
                                                 "WHERE block_id=? AND term=? AND due>?)")))
        return false;
    query.addBindValue(block);
    query.addBindValue(term);
    query.addBindValue(now());
    return query.exec() && query.next() && query.value(0).toBool();
}

bool KnowledgeStore::idleReviewDue() const
{
    QSqlQuery query(m_db);
    return m_ready && query.exec(QStringLiteral("SELECT NOT EXISTS(SELECT 1 FROM interaction_policy "
        "WHERE kind='idle-review' AND datetime(next_allowed)>datetime('now'))"))
        && query.next() && query.value(0).toBool();
}

bool KnowledgeStore::idleReviewContextAvailable(const QString &context) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral(
            "SELECT NOT EXISTS(SELECT 1 FROM idle_review_history WHERE context=? AND next_allowed>?) "
            "AND NOT EXISTS(SELECT 1 FROM interaction_policy WHERE kind='idle-review' AND last_context=?)")))
        return false;
    const auto current = now();
    query.addBindValue(context);
    query.addBindValue(current);
    query.addBindValue(digest(context + u' ' + current.left(10)));
    return query.exec() && query.next() && query.value(0).toBool();
}

bool KnowledgeStore::reserveIdleReview(const QString &context, const QString &source)
{
    constexpr int CooldownHours = 6;
    if (!m_ready || context.isEmpty() || !m_db.transaction())
        return false;
    const auto current = now();
    QSqlQuery query(m_db);
    const auto reserve = [&] {
        if (!query.prepare(QStringLiteral("INSERT INTO idle_review_history(context,next_allowed) VALUES(?,?) "
                "ON CONFLICT(context) DO UPDATE SET next_allowed=excluded.next_allowed WHERE next_allowed<=?")))
            return false;
        query.addBindValue(context);
        query.addBindValue(QDateTime::currentDateTimeUtc()
            .addDays(context.startsWith(QStringLiteral("quiz:")) ? 1 : 14).toString(Qt::ISODateWithMs));
        query.addBindValue(current);
        if (!query.exec() || query.numRowsAffected() != 1)
            return false;
        query.finish();
        return offerInteraction(QStringLiteral("idle-review"), context + u' ' + current.left(10), CooldownHours)
            && setSetting(QStringLiteral("idleReviewSource"), source)
            && exec(m_db, QStringLiteral("DELETE FROM idle_review_history WHERE next_allowed<=?"), {current});
    };
    if (reserve() && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

QVariantMap KnowledgeStore::correctionFor(const QString &question) const
{
    if (!m_ready)
        return {};
    const auto features = terms(question);
    if (features.isEmpty())
        return {};
    const auto vector = localVector(features);
    QSqlQuery query(m_db);
    if (!query.exec(QStringLiteral("SELECT content,source FROM memories WHERE layer='structured' "
                                   "AND kind='correction' AND active=1 ORDER BY id DESC LIMIT 40")))
        return {};
    while (query.next()) {
        const QString source = query.value(1).toString();
        const QString previous = source.startsWith(QStringLiteral("用户纠正："))
            ? source.mid(QStringLiteral("用户纠正：").size()) : QString();
        if (!previous.isEmpty() && cosine(vector, vectorBytes(localVector(terms(previous)))) >= 0.79)
            return {{QStringLiteral("content"), query.value(0)}, {QStringLiteral("source"), source}};
    }
    return {};
}

QVariantMap KnowledgeStore::factFor(const QString &question) const
{
    if (!m_ready)
        return {};
    QSqlQuery query(m_db);
    if (!query.exec(QStringLiteral("SELECT content,source FROM memories WHERE layer='structured' AND kind='fact' "
                                  "AND confidence>0 AND active=1 ORDER BY updated DESC LIMIT 100")))
        return {};
    const auto features = terms(question);
    const auto vector = localVector(features);
    QVariantMap best;
    double threshold = 0.60;
    while (query.next()) {
        const auto text = query.value(0).toString();
        const auto known = terms(text);
        int matched = 0;
        for (auto term = features.cbegin(); term != features.cend(); ++term) {
            if (term.key().size() > 1 && known.contains(term.key()))
                ++matched;
        }
        const double score = cosine(vector, vectorBytes(localVector(known)));
        if (matched >= 3 && score > threshold) {
            threshold = score;
            best = {{QStringLiteral("content"), text}, {QStringLiteral("source"), query.value(1)}};
        }
    }
    return best;
}

bool KnowledgeStore::recordAttention(const QString &topic)
{
    const QString content = topic.simplified().left(500);
    if (!remember(QStringLiteral("reflection"), QStringLiteral("question_seen"), content,
                  QStringLiteral("问答主题"), 0))
        return false;
    QSqlQuery query(m_db);
    query.prepare(QStringLiteral("SELECT seen FROM memories WHERE layer='reflection' AND kind='question_seen' AND content=? AND active=1"));
    query.addBindValue(content);
    if (!query.exec() || !query.next())
        return false;
    const int seen = query.value(0).toInt();
    query.finish();
    return seen < 3 || remember(QStringLiteral("structured"), QStringLiteral("high_attention"), content,
                               QStringLiteral("用户反复追问"), 1);
}

bool KnowledgeStore::resolveConflict(qint64 id, bool useNew)
{
    QSqlQuery query(m_db);
    query.prepare(QStringLiteral("SELECT old_block,new_block FROM conflicts WHERE id=? AND preferred IS NULL"));
    query.addBindValue(id);
    if (!query.exec() || !query.next())
        return false;
    const auto preferred = query.value(useNew ? 1 : 0).toLongLong();
    const auto other = query.value(useNew ? 0 : 1).toLongLong();
    query.finish();
    if (!m_db.transaction())
        return false;
    const QString reason = QStringLiteral("用户确认采用该来源");
    if (exec(m_db, QStringLiteral("UPDATE conflicts SET preferred=? WHERE id=?"), {preferred, id})
        && adjustConfidence(preferred, 2, reason) && adjustConfidence(other, -1, reason)
        && logEvent(QStringLiteral("correction"), reason) && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::remember(const QString &layer, const QString &type, const QString &text,
                              const QString &source, int confidence, bool confirmed)
{
    const QString content = text.simplified().left(500);
    if (!m_ready || content.isEmpty() || !exec(m_db, QStringLiteral("SAVEPOINT remember_item")))
        return false;
    const QString before = memories(layer, type, 10).contains(content) ? content : QStringLiteral("");
    const bool versioned = !confirmed || exec(m_db, QStringLiteral(
        "INSERT INTO memory_versions(memory_id,content,active,manual_hold,reason,created) "
        "SELECT id,content,active,manual_hold,?,? FROM memories WHERE layer=? AND kind=? AND content=? AND active=0"),
        {QStringLiteral("用户重新确认互动偏好"), now(), layer, type, content});
    QSqlQuery query(m_db);
    const bool prepared = query.prepare(QStringLiteral(
        "INSERT INTO memories(id,layer,kind,content,source,confidence,created,updated) VALUES ("
        "max(coalesce((SELECT max(id) FROM memories),0),"
        "coalesce((SELECT cast(value AS INTEGER) FROM state WHERE key='deletedMemoryId'),0))+1,?,?,?,?,?,?,?) "
        "ON CONFLICT(layer,kind,content) DO UPDATE SET seen=seen+1,updated=excluded.updated,"
        "confidence=max(confidence,excluded.confidence),active=1,manual_hold=0 WHERE manual_hold=0 OR ?"));
    if (prepared) {
        for (const auto &value : QVariantList{layer, type, content, source, qBound(-2, confidence, 2), now(), now(), confirmed})
            query.addBindValue(value);
    }
    const bool written = versioned && prepared && query.exec();
    const bool changed = written && query.numRowsAffected() > 0;
    query.finish();
    const bool saved = written && (!changed || type == QStringLiteral("question_seen")
        || addMemoryPatch(layer, type, before, content, source));
    if (!saved)
        exec(m_db, QStringLiteral("ROLLBACK TO remember_item"));
    return exec(m_db, QStringLiteral("RELEASE remember_item")) && saved;
}

bool KnowledgeStore::addMemoryPatch(const QString &layer, const QString &type, const QString &before,
                                    const QString &after, const QString &reason)
{
    return exec(m_db, QStringLiteral("INSERT INTO memory_patches(layer,kind,previous,current,reason,created) "
                                     "VALUES(?,?,?,?,?,?)"),
                {layer, type, before.isNull() ? QStringLiteral("") : before,
                 after.isNull() ? QStringLiteral("") : after, reason, now()});
}

RelationshipResult KnowledgeStore::proposeRelationship(const QString &kind, const QString &content,
                                                        const QString &source, bool explicitPreference)
{
    if (!m_ready || content.isEmpty())
        return RelationshipResult::Unavailable;
    const auto existing = memories(QStringLiteral("relation"), kind, 1);
    if (existing.value(0).compare(content, Qt::CaseInsensitive) == 0)
        return RelationshipResult::AlreadyKnown;
    if (existing.isEmpty() && explicitPreference) {
        return remember(QStringLiteral("relation"), kind, content, source, 2, true)
            ? RelationshipResult::Saved : RelationshipResult::Unavailable;
    }
    QSqlQuery prior(m_db);
    prior.prepare(QStringLiteral("SELECT resolved FROM relationship_changes WHERE kind=? AND proposed=? "
                                 "AND (resolved IS NULL OR (?=0 AND accepted=0 AND resolved>?)) LIMIT 1"));
    prior.addBindValue(kind);
    prior.addBindValue(content);
    prior.addBindValue(explicitPreference ? 1 : 0);
    prior.addBindValue(QDateTime::currentDateTimeUtc().addDays(-30).toString(Qt::ISODateWithMs));
    if (!prior.exec())
        return RelationshipResult::Unavailable;
    if (prior.next())
        return prior.value(0).isNull() ? RelationshipResult::NeedsConfirmation : RelationshipResult::Suppressed;
    prior.finish();
    const QString previous = existing.isEmpty() ? QStringLiteral("") : existing.first();
    const QString mode = explicitPreference ? QStringLiteral("conflict") : QStringLiteral("observed");
    if (!exec(m_db, QStringLiteral("INSERT INTO relationship_changes(kind,previous,proposed,source,mode,created) "
                                   "VALUES(?,?,?,?,?,?)"), {kind, previous, content, source, mode, now()}))
        return RelationshipResult::Unavailable;
    return RelationshipResult::NeedsConfirmation;
}

bool KnowledgeStore::observeRelationship(const QString &signal, const QString &kind,
                                        const QString &candidate, const QString &context)
{
    if (!m_ready || context.isEmpty() || !exec(m_db, QStringLiteral(
        "INSERT INTO behavior_observations(signal,context,created) VALUES(?,?,?) "
        "ON CONFLICT(signal,context) DO UPDATE SET created=excluded.created"),
        {signal, digest(context.simplified().toLower()), now()}))
        return false;
    QSqlQuery count(m_db);
    count.prepare(QStringLiteral("SELECT count(*) FROM behavior_observations WHERE signal=? AND created>=?"));
    count.addBindValue(signal);
    count.addBindValue(QDateTime::currentDateTimeUtc().addDays(-30).toString(Qt::ISODateWithMs));
    if (!count.exec() || !count.next() || count.value(0).toInt() < 3)
        return false;
    count.finish();
    const auto result = proposeRelationship(kind, candidate, QStringLiteral("近 30 天内至少三次不同的明确表达"), false);
    return result == RelationshipResult::NeedsConfirmation;
}

QVariantList KnowledgeStore::relationshipChanges() const
{
    QVariantList items;
    if (!m_ready)
        return items;
    QSqlQuery query(m_db);
    if (query.exec(QStringLiteral("SELECT id,kind,previous,proposed,source,mode FROM relationship_changes "
                                  "WHERE resolved IS NULL ORDER BY id DESC"))) {
        while (query.next())
            items.append(QVariantMap{{QStringLiteral("id"), query.value(0)}, {QStringLiteral("kind"), query.value(1)},
                {QStringLiteral("previous"), query.value(2)}, {QStringLiteral("proposed"), query.value(3)},
                {QStringLiteral("source"), query.value(4)}, {QStringLiteral("mode"), query.value(5)}});
    }
    return items;
}

QVariantList KnowledgeStore::memoryPatches(int limit) const
{
    QVariantList items;
    if (!m_ready)
        return items;
    QSqlQuery query(m_db);
    query.prepare(QStringLiteral("SELECT previous,current,reason,created FROM ("
        "SELECT id,previous,current,reason,created FROM memory_patches UNION ALL "
        "SELECT p.id,'',d.name || ' · ' || b.heading || ' · 置信度 ' || printf('%+d',p.delta),p.reason,p.created "
        "FROM patches p JOIN blocks b ON b.id=p.block_id JOIN documents d ON d.id=b.document_id) "
        "ORDER BY created DESC,id DESC LIMIT ?"));
    query.addBindValue(limit);
    if (query.exec()) {
        while (query.next())
            items.append(QVariantMap{{QStringLiteral("before"), query.value(0)}, {QStringLiteral("after"), query.value(1)},
                                      {QStringLiteral("reason"), query.value(2)}, {QStringLiteral("created"), query.value(3)}});
    }
    return items;
}

bool KnowledgeStore::resolveRelationship(qint64 id, bool accept)
{
    const auto rows = relationshipChanges();
    const auto match = std::find_if(rows.cbegin(), rows.cend(), [id](const auto &row) {
        return row.toMap().value(QStringLiteral("id")).toLongLong() == id;
    });
    if (match == rows.cend() || !m_db.transaction())
        return false;
    const auto row = match->toMap();
    const auto kind = row.value(QStringLiteral("kind")).toString();
    const auto proposed = row.value(QStringLiteral("proposed")).toString();
    const bool review = row.value(QStringLiteral("mode")).toString() == QStringLiteral("review");
    const auto previous = memories(QStringLiteral("relation"), kind, 1).value(0);
    const QString after = accept ? proposed : review ? QStringLiteral("") : previous;
    const QString reason = accept ? QStringLiteral("用户确认新的互动偏好") : QStringLiteral("用户拒绝该互动偏好候选");
    bool ok = exec(m_db, QStringLiteral("UPDATE relationship_changes SET resolved=?,accepted=? WHERE id=? AND resolved IS NULL"),
                   {now(), accept ? 1 : 0, id});
    if (ok && (accept || review)) {
        ok = archiveRelationshipEntries(kind);
        if (ok && accept)
            ok = remember(QStringLiteral("relation"), kind, proposed, reason, 2, true);
        if (ok)
            ok = exec(m_db, QStringLiteral("UPDATE relationship_changes SET resolved=?,accepted=0 "
                "WHERE kind=? AND resolved IS NULL"), {now(), kind});
    }
    if (ok && addMemoryPatch(QStringLiteral("relation"), kind, previous, after, reason)
        && logEvent(accept ? QStringLiteral("preference") : QStringLiteral("decline"), reason) && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::archiveRelationshipEntries(const QString &kind, qint64 except)
{
    return exec(m_db, QStringLiteral("INSERT INTO memory_versions(memory_id,content,active,manual_hold,reason,created) "
        "SELECT id,content,active,manual_hold,?,? FROM memories WHERE layer='relation' AND kind=? AND active=1 AND id!=?"),
        {QStringLiteral("归档旧互动偏好"), now(), kind, except})
        && exec(m_db, QStringLiteral("UPDATE memories SET active=0 WHERE layer='relation' AND kind=? AND active=1 AND id!=?"),
            {kind, except});
}

bool KnowledgeStore::offerInteraction(const QString &kind, const QString &context, int cooldownHours)
{
    if (!m_ready || context.isEmpty() || cooldownHours < 1)
        return false;
    QSqlQuery query(m_db);
    query.prepare(QStringLiteral("INSERT INTO interaction_policy(kind,next_allowed,last_context) VALUES(?,?,?) "
        "ON CONFLICT(kind) DO UPDATE SET next_allowed=datetime('now', '+' || (? * min(4, 1 + rejections)) || ' hours'), "
        "last_context=excluded.last_context WHERE datetime(next_allowed)<=datetime('now') AND last_context!=excluded.last_context"));
    query.addBindValue(kind);
    query.addBindValue(QDateTime::currentDateTimeUtc().addSecs(cooldownHours * 3600).toString(Qt::ISODateWithMs));
    query.addBindValue(digest(context));
    query.addBindValue(cooldownHours);
    return query.exec() && query.numRowsAffected() == 1;
}

bool KnowledgeStore::recordInteractionFeedback(const QString &kind, bool accepted, int cooldownHours)
{
    if (!m_ready || cooldownHours < 1 || !m_db.transaction())
        return false;
    const bool saved = accepted
        ? exec(m_db, QStringLiteral("UPDATE interaction_policy SET rejections=0 WHERE kind=?"), {kind})
        : exec(m_db, QStringLiteral("INSERT INTO interaction_policy(kind,next_allowed,rejections) VALUES(?,?,1) "
               "ON CONFLICT(kind) DO UPDATE SET rejections=min(8,rejections+1), "
               "next_allowed=datetime('now', '+' || (? * min(4, 2 + rejections)) || ' hours')"),
               {kind, QDateTime::currentDateTimeUtc().addSecs(cooldownHours * 3600).toString(Qt::ISODateWithMs), cooldownHours});
    if (saved && logEvent(accepted ? QStringLiteral("accept") : QStringLiteral("decline"), kind) && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::correct(const QString &question, const QString &answer, const QList<KnowledgeBlock> &blocks)
{
    if (!m_ready || !m_db.transaction())
        return false;
    const QString source = QStringLiteral("用户纠正：") + question.left(400);
    bool ok = remember(QStringLiteral("structured"), QStringLiteral("correction"), answer, source, 2)
        && remember(QStringLiteral("reflection"), QStringLiteral("correction"), answer, source, 1);
    for (const auto &block : blocks) {
        if (ok)
            ok = adjustConfidence(block.id, -1, QStringLiteral("用户纠正这次回答"));
    }
    if (ok && logEvent(QStringLiteral("correction"), QStringLiteral("用户确认了一条纠正")) && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::reinforce(const QList<KnowledgeBlock> &blocks, const QString &source)
{
    if (!m_ready || blocks.isEmpty() || !m_db.transaction())
        return false;
    bool ok = true;
    for (const auto &block : blocks) {
        if (ok)
            ok = adjustConfidence(block.id, 1, source);
    }
    if (ok && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

QStringList KnowledgeStore::memories(const QString &layer, const QString &type, int limit) const
{
    QSqlQuery query(m_db);
    query.prepare(QStringLiteral("SELECT content FROM memories WHERE layer=? AND (?='' OR kind=?) AND active=1 "
                                 "ORDER BY updated DESC,id DESC LIMIT ?"));
    query.addBindValue(layer);
    query.addBindValue(type.isNull() ? QStringLiteral("") : type);
    query.addBindValue(type.isNull() ? QStringLiteral("") : type);
    query.addBindValue(limit);
    QStringList result;
    if (m_ready && query.exec()) {
        while (query.next())
            result.append(query.value(0).toString());
    }
    return result;
}

QVariantList KnowledgeStore::memoryEntries(const QString &layer, const QString &filter, int state, int offset) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(memoryColumns + QStringLiteral("WHERE layer=? AND (?=-1 OR active=?) "
        "AND instr(lower(coalesce(content,'') || ' ' || coalesce(source,'')),lower(?))>0 "
        "ORDER BY updated DESC,id DESC LIMIT 21 OFFSET ?")))
        return {};
    const QString term = filter.trimmed().left(220);
    for (const auto &value : QVariantList{layer, state, state, term.isEmpty() ? QStringLiteral("") : term, qMax(0, offset)})
        query.addBindValue(value);
    QVariantList result;
    if (query.exec()) {
        while (query.next())
            result.append(memoryEntry(query));
    }
    return result;
}

QVariantList KnowledgeStore::memoryVersions(qint64 id) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT id,content,active,reason,created FROM memory_versions "
        "WHERE memory_id=? ORDER BY id DESC LIMIT 20")))
        return {};
    query.addBindValue(id);
    QVariantList result;
    if (query.exec()) {
        while (query.next()) {
            result.append(QVariantMap{{QStringLiteral("id"), QString::number(query.value(0).toLongLong())},
                {QStringLiteral("content"), query.value(1)}, {QStringLiteral("active"), query.value(2).toBool()},
                {QStringLiteral("reason"), query.value(3)}, {QStringLiteral("created"), query.value(4)}});
        }
    }
    return result;
}

QVariantList KnowledgeStore::memoryEvents(int offset) const
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(memoryEventQuery + QStringLiteral(" LIMIT 21 OFFSET ?")))
        return {};
    query.addBindValue(qMax(0, offset));
    QVariantList result;
    if (query.exec()) {
        while (query.next())
            result.append(memoryEvent(query));
    }
    return result;
}

bool KnowledgeStore::editMemoryEntry(qint64 id, const QString &expected, const QString &replacement)
{
    if (replacement.simplified().isEmpty())
        return false;
    return changeMemoryEntry(id, expected, replacement, std::nullopt, false, QStringLiteral("用户编辑记忆"));
}

bool KnowledgeStore::setMemoryEntryActive(qint64 id, const QString &expected, bool active)
{
    return changeMemoryEntry(id, expected, {}, active, !active,
        active ? QStringLiteral("用户启用记忆") : QStringLiteral("用户停用记忆"));
}

bool KnowledgeStore::restoreMemoryVersion(qint64 id, const QString &expected, qint64 version)
{
    QSqlQuery query(m_db);
    if (!m_ready || !query.prepare(QStringLiteral("SELECT content,active,manual_hold FROM memory_versions WHERE memory_id=? AND id=?")))
        return false;
    query.addBindValue(id);
    query.addBindValue(version);
    if (!query.exec() || !query.next())
        return false;
    const QString content = query.value(0).toString();
    const bool active = query.value(1).toBool();
    const bool hold = query.value(2).toBool();
    query.finish();
    return changeMemoryEntry(id, expected, content, active, hold, QStringLiteral("用户恢复旧版本"));
}

bool KnowledgeStore::changeMemoryEntry(qint64 id, const QString &expected, const QString &replacement,
                                       std::optional<bool> active, bool hold, const QString &reason)
{
    if (!m_ready || id <= 0 || !m_db.transaction())
        return false;
    const auto change = [&] {
        QSqlQuery query(m_db);
        if (!query.prepare(QStringLiteral("SELECT layer,kind,content,active,manual_hold FROM memories WHERE id=? AND content=?")))
            return false;
        query.addBindValue(id);
        query.addBindValue(expected);
        if (!query.exec() || !query.next())
            return false;
        const QString layer = query.value(0).toString();
        const QString kind = query.value(1).toString();
        const QString old = query.value(2).toString();
        const bool wasActive = query.value(3).toBool();
        const bool wasHeld = query.value(4).toBool();
        query.finish();
        const QString content = replacement.isNull() ? old : replacement.simplified();
        const bool enabled = active.value_or(wasActive);
        const bool held = active.has_value() ? hold : wasHeld;
        if (content.isEmpty() || content.size() > 500)
            return false;
        if (content == old && enabled == wasActive && held == wasHeld)
            return true;
        const QString time = now();
        if (!exec(m_db, QStringLiteral("INSERT INTO memory_versions(memory_id,content,active,manual_hold,reason,created) "
            "VALUES(?,?,?,?,?,?)"), {id, old, wasActive, wasHeld, reason, time}))
            return false;
        if (layer == QStringLiteral("relation")) {
            if (enabled && !archiveRelationshipEntries(kind, id))
                return false;
            if ((wasActive || enabled) && !exec(m_db, QStringLiteral("UPDATE relationship_changes SET resolved=?,accepted=0 "
                "WHERE kind=? AND resolved IS NULL"), {time, kind}))
                return false;
        }
        return exec(m_db, QStringLiteral("UPDATE memories SET content=?,active=?,manual_hold=?,updated=? WHERE id=?"),
            {content, enabled, held, time, id}) && addMemoryPatch(layer, kind, old, enabled ? content : QString(), reason);
    };
    if (change() && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::deleteMemoryEntry(qint64 id, const QString &expected)
{
    if (!m_ready || id <= 0 || !m_db.transaction())
        return false;
    const auto remove = [&] {
        QSqlQuery query(m_db);
        if (!query.prepare(QStringLiteral("SELECT layer,kind,active FROM memories WHERE id=? AND content=?")))
            return false;
        query.addBindValue(id);
        query.addBindValue(expected);
        if (!query.exec() || !query.next())
            return false;
        const QString layer = query.value(0).toString();
        const QString kind = query.value(1).toString();
        const bool wasActive = query.value(2).toBool();
        query.finish();
        const QString versions = QStringLiteral("WITH removed AS (SELECT content FROM memory_versions WHERE memory_id=? UNION SELECT ?) ");
        if (!exec(m_db, versions + QStringLiteral("DELETE FROM memory_patches WHERE layer=? AND kind=? AND "
            "(previous IN (SELECT content FROM removed) OR current IN (SELECT content FROM removed))"), {id, expected, layer, kind}))
            return false;
        if (layer == QStringLiteral("relation")) {
            if (!exec(m_db, versions + QStringLiteral("DELETE FROM relationship_changes WHERE kind=? AND "
                "(previous IN (SELECT content FROM removed) OR proposed IN (SELECT content FROM removed))"), {id, expected, kind}))
                return false;
            if (wasActive && !exec(m_db, QStringLiteral("UPDATE relationship_changes SET resolved=?,accepted=0 "
                "WHERE kind=? AND resolved IS NULL"), {now(), kind}))
                return false;
        }
        return exec(m_db, QStringLiteral("INSERT INTO state(key,value) VALUES('deletedMemoryId',?) "
            "ON CONFLICT(key) DO UPDATE SET value=max(cast(state.value AS INTEGER),cast(excluded.value AS INTEGER))"), {id})
            && exec(m_db, QStringLiteral("DELETE FROM memory_versions WHERE memory_id=?"), {id})
            && exec(m_db, QStringLiteral("DELETE FROM memories WHERE id=?"), {id});
    };
    if (remove() && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

bool KnowledgeStore::writeMemoryExport(QIODevice &file, const QString &character, const QVariantList &preferences) const
{
    QSqlDatabase database = m_db;
    if (!m_ready || !database.transaction())
        return false;
    const auto write = [&file](const QByteArray &data) { return file.write(data) == data.size(); };
    const auto writeArray = [&](const QByteArray &key, const QString &sql, auto convert) {
        QSqlQuery query(database);
        query.setForwardOnly(true);
        if (!query.exec(sql) || !write(",\n\"" + key + "\":["))
            return false;
        bool first = true;
        while (query.next()) {
            if (QThread::currentThread()->isInterruptionRequested()
                || (!first && !write(",")) || !write(QJsonDocument(QJsonObject::fromVariantMap(convert(query))).toJson(QJsonDocument::Compact)))
                return false;
            first = false;
        }
        return !query.lastError().isValid() && write("]");
    };
    const QJsonObject overview{{QStringLiteral("character"), character},
        {QStringLiteral("characterPreferences"), QJsonArray::fromVariantList(preferences)},
        {QStringLiteral("growth"), QJsonObject::fromVariantMap(growth())}};
    const bool written = write("{\n\"version\":1,\n\"overview\":") && write(QJsonDocument(overview).toJson(QJsonDocument::Compact))
        && writeArray("memories", memoryColumns + QStringLiteral("ORDER BY id"), memoryEntry)
        && writeArray("events", memoryEventQuery, memoryEvent)
        && writeArray("versions", QStringLiteral("SELECT v.id,v.memory_id,v.content,v.active,v.reason,v.created "
            "FROM memory_versions v JOIN memories m ON m.id=v.memory_id ORDER BY v.id"), [](const QSqlQuery &query) {
                return QVariantMap{{QStringLiteral("id"), QString::number(query.value(0).toLongLong())},
                    {QStringLiteral("memoryId"), QString::number(query.value(1).toLongLong())},
                    {QStringLiteral("content"), query.value(2)}, {QStringLiteral("active"), query.value(3).toBool()},
                    {QStringLiteral("reason"), query.value(4)}, {QStringLiteral("created"), query.value(5)}};
            }) && write("\n}\n");
    database.rollback();
    return written;
}

bool KnowledgeStore::logEvent(const QString &kind, const QString &detail)
{
    return m_ready && exec(m_db, QStringLiteral("INSERT INTO events(kind,detail,created) VALUES (?,?,?)"),
                           {kind, detail.left(500), now()});
}

bool KnowledgeStore::adjustConfidence(qint64 block, int delta, const QString &reason)
{
    if (!m_ready || !exec(m_db, QStringLiteral("SAVEPOINT confidence_patch")))
        return false;
    const bool ok = exec(m_db, QStringLiteral("INSERT INTO patches(block_id,delta,reason,created) VALUES (?,?,?,?)"),
        {block, delta, reason, now()}) && exec(m_db, QStringLiteral("UPDATE blocks SET confidence=max(-2,min(2,confidence+?)) WHERE id=?"),
        {delta, block});
    if (!ok)
        exec(m_db, QStringLiteral("ROLLBACK TO confidence_patch"));
    return exec(m_db, QStringLiteral("RELEASE confidence_patch")) && ok;
}

void KnowledgeStore::markUsed(const QList<KnowledgeBlock> &blocks)
{
    for (const auto &block : blocks)
        exec(m_db, QStringLiteral("UPDATE blocks SET last_used=? WHERE id=?"), {now(), block.id});
}

bool KnowledgeStore::consolidate()
{
    if (!m_ready || !m_db.transaction())
        return false;
    struct MergeCandidate { qint64 id; QString kind; QString text; QVector<float> vector; };
    QList<MergeCandidate> keep;
    QList<MergeCandidate> merged;
    QSqlQuery items(m_db);
    const QString reviewBefore = QDateTime::currentDateTimeUtc().addDays(-90).toString(Qt::ISODateWithMs);
    bool ok = items.exec(QStringLiteral("SELECT id,kind,content FROM memories WHERE layer='structured' AND active=1 "
                                         "AND kind IN ('fact','preference') ORDER BY confidence DESC,updated DESC,id DESC LIMIT 200"));
    while (ok && items.next()) {
        MergeCandidate candidate{items.value(0).toLongLong(), items.value(1).toString(), items.value(2).toString(), {}};
        candidate.vector = localVector(terms(candidate.text));
        const auto equivalent = std::find_if(keep.cbegin(), keep.cend(), [&candidate](const auto &other) {
            return other.kind == candidate.kind && cosine(candidate.vector, vectorBytes(other.vector)) >= 0.95
                && !possibleConflict(candidate.text, other.text);
        });
        if (equivalent == keep.cend())
            keep.append(candidate);
        else {
            merged.append(candidate);
            ok = addMemoryPatch(QStringLiteral("structured"), candidate.kind, candidate.text, equivalent->text,
                                QStringLiteral("巩固时合并高度相似的记忆，保留原始记录"));
        }
    }
    items.finish();
    for (const auto &entry : merged) {
        if (ok)
            ok = exec(m_db, QStringLiteral("UPDATE memories SET active=0 WHERE id=?"), {entry.id});
    }
    if (ok && exec(m_db, QStringLiteral("UPDATE memories SET active=0 WHERE confidence<0 AND seen=1 AND updated<?"),
             {QDateTime::currentDateTimeUtc().addDays(-30).toString(Qt::ISODateWithMs)})
        && exec(m_db, QStringLiteral("UPDATE blocks SET active=0 WHERE active=1 AND confidence=-2 AND last_used IS NULL "
                                    "AND created<? AND id NOT IN (SELECT old_block FROM conflicts WHERE preferred IS NULL) "
                                    "AND id NOT IN (SELECT new_block FROM conflicts WHERE preferred IS NULL)"),
             {reviewBefore})
        && exec(m_db, QStringLiteral("DELETE FROM behavior_observations WHERE created<?"), {reviewBefore})
        && exec(m_db, QStringLiteral("INSERT OR IGNORE INTO relationship_changes(kind,previous,proposed,source,mode,created) "
                "SELECT m.kind,m.content,m.content,'90 天未确认的作息或提醒偏好','review',? FROM memories m "
                "WHERE m.layer='relation' AND m.active=1 AND m.kind IN ('schedule','reminder') AND m.updated<? "
                "AND NOT EXISTS(SELECT 1 FROM relationship_changes r WHERE r.kind=m.kind AND r.created>=?)"),
                {now(), reviewBefore, reviewBefore})
        && setSetting(QStringLiteral("lastConsolidated"), now()) && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}

QList<KnowledgeBlock> KnowledgeStore::blocksForTopic(const QString &topic, int limit) const
{
    const QString clean = topic.simplified();
    QSqlQuery query(m_db);
    if (!m_ready || clean.isEmpty()
        || !query.prepare(selectBlocks + QStringLiteral(
            "WHERE b.active=1 AND d.enabled=1 AND lower(trim(b.heading))=lower(?) "
            "ORDER BY b.confidence ASC,b.id DESC LIMIT ?")))
        return {};
    query.addBindValue(clean);
    query.addBindValue(qBound(1, limit, 100));
    QList<KnowledgeBlock> blocks;
    if (query.exec()) {
        while (query.next())
            blocks.append(blockFromQuery(query));
    }
    return query.lastError().isValid() ? QList<KnowledgeBlock>{} : blocks;
}

QVariantMap KnowledgeStore::topicGraph() const
{
    QVariantMap result{{QStringLiteral("nodes"), QVariantList{}}, {QStringLiteral("edges"), QVariantList{}},
                       {QStringLiteral("paths"), QVariantList{}}, {QStringLiteral("weakTopics"), QVariantList{}},
                       {QStringLiteral("truncated"), false}};
    if (!m_ready)
        return result;

    int totalTopics = 0;
    QSqlQuery countQuery(m_db);
    if (countQuery.exec(QStringLiteral("SELECT count(DISTINCT trim(b.heading)) FROM blocks b JOIN documents d "
                                       "ON d.id=b.document_id WHERE b.active=1 AND d.enabled=1 AND trim(b.heading)<>''"))
        && countQuery.next())
        totalTopics = countQuery.value(0).toInt();

    // Both the node list and pair accumulation are bounded so an exceptionally
    // large library cannot turn rendering the graph into an unbounded O(N^2) loop.
    QSqlQuery nodesQuery(m_db);
    if (nodesQuery.prepare(QStringLiteral(
            "SELECT trim(b.heading) AS topic,count(*),count(DISTINCT b.document_id),"
            "sum(CASE WHEN b.confidence<0 THEN 1 ELSE 0 END),"
            "sum((SELECT count(*) FROM quiz_review_gaps g WHERE g.block_id=b.id)),"
            "sum((SELECT count(*) FROM quiz_schedule q WHERE q.block_id=b.id AND q.due<=?)),"
            "max(b.created) FROM blocks b JOIN documents d ON d.id=b.document_id "
            "WHERE b.active=1 AND d.enabled=1 AND trim(b.heading)<>'' "
            "GROUP BY trim(b.heading) ORDER BY count(*) DESC,max(b.created) DESC LIMIT 80"))) {
        nodesQuery.addBindValue(now());
        if (nodesQuery.exec()) {
            while (nodesQuery.next()) {
                const QString topic = nodesQuery.value(0).toString();
                const int low = nodesQuery.value(3).toInt();
                const int gaps = nodesQuery.value(4).toInt();
                const int due = nodesQuery.value(5).toInt();
                const int weakness = low * 2 + gaps * 4 + due * 2;
                const QVariantMap node{{QStringLiteral("id"), topic}, {QStringLiteral("name"), topic},
                    {QStringLiteral("blocks"), nodesQuery.value(1).toInt()},
                    {QStringLiteral("documents"), nodesQuery.value(2).toInt()},
                    {QStringLiteral("lowConfidence"), low}, {QStringLiteral("gaps"), gaps},
                    {QStringLiteral("due"), due}, {QStringLiteral("weakness"), weakness}};
                auto nodes = result.value(QStringLiteral("nodes")).toList();
                nodes.append(node);
                result.insert(QStringLiteral("nodes"), nodes);
            }
        }
    }
    const QVariantList nodes = result.value(QStringLiteral("nodes")).toList();
    if (nodes.isEmpty())
        return result;
    result.insert(QStringLiteral("truncated"), totalTopics > nodes.size());

    QHash<QString, int> nodeIndex;
    for (int i = 0; i < nodes.size(); ++i)
        nodeIndex.insert(nodes.at(i).toMap().value(QStringLiteral("id")).toString(), i);

    QHash<qint64, QStringList> topicsByDocument;
    QSqlQuery membership(m_db);
    if (membership.exec(QStringLiteral(
            "SELECT trim(b.heading),b.document_id FROM blocks b JOIN documents d ON d.id=b.document_id "
            "WHERE b.active=1 AND d.enabled=1 AND trim(b.heading)<>'' "
            "GROUP BY trim(b.heading),b.document_id ORDER BY b.document_id,count(*) DESC LIMIT 12000"))) {
        while (membership.next())
            topicsByDocument[membership.value(1).toLongLong()].append(membership.value(0).toString());
    }
    QHash<QString, QHash<QString, int>> weights;
    for (auto it = topicsByDocument.cbegin(); it != topicsByDocument.cend(); ++it) {
        QStringList related;
        for (const QString &topic : it.value()) {
            if (nodeIndex.contains(topic) && !related.contains(topic)) {
                related.append(topic);
                if (related.size() >= 32)
                    break;
            }
        }
        std::sort(related.begin(), related.end());
        for (int a = 0; a < related.size(); ++a) {
            for (int b = a + 1; b < related.size(); ++b)
                ++weights[related.at(a)][related.at(b)];
        }
    }
    QVariantList edges;
    for (auto left = weights.cbegin(); left != weights.cend(); ++left) {
        for (auto right = left.value().cbegin(); right != left.value().cend(); ++right) {
            if (right.value() <= 0 || edges.size() >= 480)
                continue;
            edges.append(QVariantMap{{QStringLiteral("source"), left.key()}, {QStringLiteral("target"), right.key()},
                                     {QStringLiteral("weight"), right.value()}});
        }
    }
    result.insert(QStringLiteral("edges"), edges);

    QVariantList weak;
    for (const auto &entry : nodes) {
        if (entry.toMap().value(QStringLiteral("weakness")).toInt() > 0)
            weak.append(entry);
    }
    std::sort(weak.begin(), weak.end(), [](const QVariant &a, const QVariant &b) {
        const auto left = a.toMap();
        const auto right = b.toMap();
        if (left.value(QStringLiteral("weakness")).toInt() != right.value(QStringLiteral("weakness")).toInt())
            return left.value(QStringLiteral("weakness")).toInt() > right.value(QStringLiteral("weakness")).toInt();
        return left.value(QStringLiteral("blocks")).toInt() > right.value(QStringLiteral("blocks")).toInt();
    });
    result.insert(QStringLiteral("weakTopics"), weak);
    QVariantList paths;
    const int pathCount = weak.isEmpty() ? 1 : qMin(3, weak.size());
    for (int i = 0; i < pathCount; ++i) {
        const QVariantMap start = (weak.isEmpty() ? nodes.at(i) : weak.at(i).toMap()).toMap();
        const QString topic = start.value(QStringLiteral("name")).toString();
        QList<QPair<QString, int>> neighbors;
        if (weights.contains(topic)) {
            for (auto it = weights.value(topic).cbegin(); it != weights.value(topic).cend(); ++it)
                neighbors.append({it.key(), it.value()});
        }
        for (auto it = weights.cbegin(); it != weights.cend(); ++it) {
            if (it.value().contains(topic))
                neighbors.append({it.key(), it.value().value(topic)});
        }
        std::sort(neighbors.begin(), neighbors.end(), [](const auto &a, const auto &b) { return a.second > b.second; });
        QVariantList steps;
        steps.append(QVariantMap{{QStringLiteral("topic"), topic},
            {QStringLiteral("reason"), weak.isEmpty() ? QObject::tr("优先学习资料覆盖较多的主题") : QObject::tr("先用专项测验巩固薄弱片段")}});
        QSet<QString> added{topic};
        for (const auto &neighbor : neighbors) {
            if (added.contains(neighbor.first) || !nodeIndex.contains(neighbor.first))
                continue;
            steps.append(QVariantMap{{QStringLiteral("topic"), neighbor.first},
                                     {QStringLiteral("reason"), QObject::tr("与当前主题共同出现于 %1 份资料，可关联复习").arg(neighbor.second)}});
            added.insert(neighbor.first);
            if (steps.size() >= 4)
                break;
        }
        paths.append(QVariantMap{{QStringLiteral("title"), QObject::tr("学习路径：%1").arg(topic)},
            {QStringLiteral("summary"), weak.isEmpty() ? QObject::tr("按资料覆盖从主题开始，再沿共同出现的资料扩展。")
                : QObject::tr("从薄弱主题开始，再复习关联主题。路径依据学习记录动态生成。")},
            {QStringLiteral("steps"), steps}});
    }
    result.insert(QStringLiteral("paths"), paths);
    return result;
}

QVariantMap KnowledgeStore::growth() const
{
    QVariantMap data;
    if (!m_ready)
        return data;
    QSqlQuery query(m_db);
    if (query.exec(QStringLiteral("SELECT count(*) FROM documents WHERE enabled=1")) && query.next())
        data.insert(QStringLiteral("documents"), query.value(0));
    if (query.exec(QStringLiteral("SELECT count(*) FROM blocks WHERE active=1 AND document_id IN (SELECT id FROM documents WHERE enabled=1)")) && query.next())
        data.insert(QStringLiteral("blocks"), query.value(0));
    QStringList topics, recent, events;
    if (query.exec(QStringLiteral("SELECT heading FROM blocks WHERE active=1 AND document_id IN (SELECT id FROM documents WHERE enabled=1) GROUP BY heading ORDER BY max(id) DESC LIMIT 12"))) {
        while (query.next())
            topics.append(query.value(0).toString());
    }
    if (query.exec(QStringLiteral("SELECT name FROM documents WHERE enabled=1 ORDER BY id DESC LIMIT 5"))) {
        while (query.next())
            recent.append(query.value(0).toString());
    }
    if (query.exec(QStringLiteral("SELECT detail FROM events WHERE kind IN ('project','quiz','correction','preference','focus') ORDER BY id DESC LIMIT 8"))) {
        while (query.next())
            events.append(query.value(0).toString());
    }
    data.insert(QStringLiteral("topics"), topics);
    data.insert(QStringLiteral("recent"), recent);
    data.insert(QStringLiteral("events"), events);
    data.insert(QStringLiteral("attention"), memories(QStringLiteral("structured"), QStringLiteral("high_attention")));
    data.insert(QStringLiteral("corrections"), memories(QStringLiteral("structured"), QStringLiteral("correction")));
    data.insert(QStringLiteral("blindspots"), memories(QStringLiteral("structured"), QStringLiteral("blindspot")));
    return data;
}

QString KnowledgeStore::setting(const QString &key) const
{
    QSqlQuery query(m_db);
    query.prepare(QStringLiteral("SELECT value FROM state WHERE key=?"));
    query.addBindValue(key);
    return m_ready && query.exec() && query.next() ? query.value(0).toString() : QString();
}

bool KnowledgeStore::setSetting(const QString &key, const QString &value)
{
    return m_ready && exec(m_db, QStringLiteral("INSERT INTO state(key,value) VALUES(?,?) "
        "ON CONFLICT(key) DO UPDATE SET value=excluded.value"), {key, value});
}

std::optional<QList<KnowledgeBlock>> KnowledgeStore::needsEmbedding(const QString &model) const
{
    if (!m_ready)
        return std::nullopt;
    QSqlQuery query(m_db);
    if (!query.prepare(QStringLiteral("SELECT id,heading,excerpt FROM blocks WHERE active=1 "
                                      "AND document_id IN (SELECT id FROM documents WHERE enabled=1) "
                                      "AND (embedding_model IS NULL OR embedding_model!=?) ORDER BY id LIMIT 8")))
        return std::nullopt;
    query.addBindValue(model);
    if (!query.exec())
        return std::nullopt;
    QList<KnowledgeBlock> blocks;
    while (query.next()) {
        KnowledgeBlock block;
        block.id = query.value(0).toLongLong();
        block.heading = query.value(1).toString();
        block.text = query.value(2).toString();
        blocks.append(block);
    }
    if (query.lastError().isValid())
        return std::nullopt;
    return blocks;
}

bool KnowledgeStore::writeEmbeddings(const QList<KnowledgeBlock> &blocks, const QString &model,
                                     const QList<QVector<float>> &vectors)
{
    if (blocks.isEmpty() || blocks.size() != vectors.size() || !m_db.transaction())
        return false;
    QSqlQuery write(m_db);
    bool ok = write.prepare(QStringLiteral("UPDATE blocks SET embedding=?,embedding_model=? WHERE id=? AND active=1"));
    for (qsizetype index = 0; ok && index < blocks.size(); ++index) {
        const auto &vector = vectors.at(index);
        ok = !vector.isEmpty() && std::all_of(vector.cbegin(), vector.cend(), [](float value) { return std::isfinite(value); });
        if (!ok)
            break;
        write.bindValue(0, vectorBytes(vector));
        write.bindValue(1, model);
        write.bindValue(2, blocks.at(index).id);
        ok = write.exec();
        write.finish();
    }
    if (ok && m_db.commit())
        return true;
    m_db.rollback();
    return false;
}
