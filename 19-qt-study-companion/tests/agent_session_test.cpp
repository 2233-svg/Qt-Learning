#include "agentsession.h"

#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QTemporaryDir>
#include <QTest>

namespace
{
bool write(const QString &path, const QByteArray &bytes)
{
    QFile file(path);
    return QDir().mkpath(QFileInfo(path).absolutePath()) && file.open(QIODevice::WriteOnly)
        && file.write(bytes) == bytes.size() && file.flush();
}

QByteArray read(const QString &path)
{
    QFile file(path);
    return file.open(QIODevice::ReadOnly) ? file.readAll() : QByteArray{};
}
}

class AgentSessionTest : public QObject
{
    Q_OBJECT

private slots:
    void resumesFromAPortableSessionWithoutLosingNewerEntries();
    void preservesBothCopiesWhenSessionsDiverge();
};

void AgentSessionTest::resumesFromAPortableSessionWithoutLosingNewerEntries()
{
    QTemporaryDir fixture;
    const auto workspace = fixture.filePath(QStringLiteral("workspace"));
    const auto originalHome = fixture.filePath(QStringLiteral("original/session-store"));
    const auto newHome = fixture.filePath(QStringLiteral("restored/session-store"));
    const auto relative = QStringLiteral("sessions/2026/12/01/rollout-test-session-one.jsonl");
    const auto thread = QStringLiteral("session-one");
    const auto first = QByteArrayLiteral("{\"type\":\"message\",\"text\":\"first\"}\n");
    const auto newer = first + QByteArrayLiteral("{\"type\":\"message\",\"text\":\"second\"}\n");
    const auto original = QDir(originalHome).filePath(relative);
    const auto portable = QDir(workspace).filePath(QStringLiteral("data/agent-sessions/") + relative);
    QVERIFY(write(original, first));
    QVERIFY(AgentSession::save(workspace, thread, originalHome));
    QCOMPARE(AgentSession::lastThread(workspace), thread);
    QCOMPARE(read(portable), first);
    QVERIFY(write(original, newer));
    QVERIFY(AgentSession::save(workspace, thread, originalHome));
    QCOMPARE(read(portable), newer);
    QVERIFY(AgentSession::prepareResume(workspace, thread, newHome));
    QCOMPARE(read(QDir(newHome).filePath(relative)), newer);
    QVERIFY(write(original, first));
    QVERIFY(AgentSession::save(workspace, thread, originalHome));
    QCOMPARE(read(portable), newer);
    QVERIFY(AgentSession::clear(workspace));
    QVERIFY(AgentSession::lastThread(workspace).isEmpty());
    QCOMPARE(read(portable), newer);
}

void AgentSessionTest::preservesBothCopiesWhenSessionsDiverge()
{
    QTemporaryDir fixture;
    const auto workspace = fixture.filePath(QStringLiteral("workspace"));
    const auto sessionHome = fixture.filePath(QStringLiteral("session-store"));
    const auto relative = QStringLiteral("archived_sessions/rollout-test-session-two.jsonl");
    const auto thread = QStringLiteral("session-two");
    const auto workstation = QDir(sessionHome).filePath(relative);
    const auto portable = QDir(workspace).filePath(QStringLiteral("data/agent-sessions/") + relative);
    QVERIFY(write(workstation, QByteArrayLiteral("{\"text\":\"saved\"}\n")));
    QVERIFY(AgentSession::save(workspace, thread, sessionHome));
    QVERIFY(write(workstation, QByteArrayLiteral("{\"text\":\"changed\"}\n")));
    QVERIFY(!AgentSession::prepareResume(workspace, thread, sessionHome));
    QVERIFY(!AgentSession::save(workspace, thread, sessionHome));
    QCOMPARE(AgentSession::lastThread(workspace), thread);
    QCOMPARE(read(workstation), QByteArrayLiteral("{\"text\":\"changed\"}\n"));
    QCOMPARE(read(portable), QByteArrayLiteral("{\"text\":\"saved\"}\n"));
}

QTEST_GUILESS_MAIN(AgentSessionTest)
#include "agent_session_test.moc"
