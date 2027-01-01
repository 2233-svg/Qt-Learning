#include "appdiagnostics.h"

#include <QSignalSpy>
#include <QTcpServer>
#include <QTcpSocket>
#include <QTemporaryDir>
#include <QTest>

class AppDiagnosticsTest : public QObject
{
    Q_OBJECT

private slots:
    void capsEntriesAndPersists();
    void redactsCredentialShapes();
    void detectsUncleanSession();
    void parsesReleasePayloads();
    void checksUpdatesOverLoopback();
};

void AppDiagnosticsTest::capsEntriesAndPersists()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    DiagnosticLog log(directory.path(), 25);
    QVERIFY(log.entries().isEmpty());
    for (int index = 0; index < 30; ++index)
        log.record(QStringLiteral("info"), QStringLiteral("test"), QStringLiteral("entry %1").arg(index));
    QCOMPARE(log.entries().size(), 25);
    QCOMPARE(log.entries().first().toMap().value(QStringLiteral("message")).toString(), QStringLiteral("entry 5"));
    QCOMPARE(log.entries().last().toMap().value(QStringLiteral("message")).toString(), QStringLiteral("entry 29"));

    DiagnosticLog reloaded(directory.path(), 25);
    QVERIFY(reloaded.load());
    QCOMPARE(reloaded.entries().size(), 25);
    QCOMPARE(reloaded.entries().last().toMap().value(QStringLiteral("message")).toString(), QStringLiteral("entry 29"));
    QVERIFY(!reloaded.lines().isEmpty());
    QVERIFY(reloaded.lines().last().contains(QStringLiteral("entry 29")));

    reloaded.clear();
    QVERIFY(reloaded.entries().isEmpty());
    DiagnosticLog afterClear(directory.path(), 25);
    afterClear.load();
    QVERIFY(afterClear.entries().isEmpty());
}

void AppDiagnosticsTest::redactsCredentialShapes()
{
    const QString secret = QStringLiteral("my-secret-value-9271");
    const QString text = DiagnosticLog::redact(QStringLiteral("失败 sk-abcdef1234567890 和 Bearer abcdef123456 api_key=zzz999999 以及 %1").arg(secret), secret);
    QVERIFY(!text.contains(QStringLiteral("sk-abcdef1234567890")));
    QVERIFY(!text.contains(QStringLiteral("abcdef123456")));
    QVERIFY(!text.contains(QStringLiteral("zzz999999")));
    QVERIFY(!text.contains(secret));
    QVERIFY(text.contains(QStringLiteral("[已隐藏")));

    QTemporaryDir directory;
    DiagnosticLog log(directory.path());
    log.record(QStringLiteral("warn"), QStringLiteral("model"), QStringLiteral("token: leaked123456"));
    const auto stored = log.entries().last().toMap().value(QStringLiteral("message")).toString();
    QVERIFY(!stored.contains(QStringLiteral("leaked123456")));
    // Plain text stays readable.
    log.record(QStringLiteral("info"), QStringLiteral("session"), QStringLiteral("启动 StudyCompanion 0.1.0"));
    QCOMPARE(log.entries().last().toMap().value(QStringLiteral("message")).toString(),
             QStringLiteral("启动 StudyCompanion 0.1.0"));
}

void AppDiagnosticsTest::detectsUncleanSession()
{
    QTemporaryDir directory;
    const QDateTime first(QDate(2027, 1, 2), QTime(10, 0), QTimeZone::UTC);
    const QDateTime second = first.addSecs(3600);
    const QDateTime third = second.addSecs(3600);

    DiagnosticLog fresh(directory.path());
    fresh.beginSession(first);
    QVERIFY(!fresh.previousSessionUnclean());

    // A second process starts without the first one having ended cleanly.
    DiagnosticLog crashed(directory.path());
    crashed.beginSession(second);
    QVERIFY(crashed.previousSessionUnclean());
    QCOMPARE(crashed.previousSessionStarted(), first);

    crashed.endSession();
    DiagnosticLog clean(directory.path());
    clean.beginSession(third);
    QVERIFY(!clean.previousSessionUnclean());
}

void AppDiagnosticsTest::parsesReleasePayloads()
{
    const QByteArray newer(R"({"tag_name":"v1.2.0","html_url":"https://example.invalid/release","body":"修复若干问题","published_at":"2027-01-01T00:00:00Z"})");
    const auto result = DiagnosticLog::parseRelease(newer, QStringLiteral("0.1.0"));
    QVERIFY(result.value(QStringLiteral("ok")).toBool());
    QVERIFY(result.value(QStringLiteral("newer")).toBool());
    QCOMPARE(result.value(QStringLiteral("version")).toString(), QStringLiteral("1.2.0"));
    QCOMPARE(result.value(QStringLiteral("url")).toString(), QStringLiteral("https://example.invalid/release"));
    QVERIFY(result.value(QStringLiteral("notes")).toString().contains(QStringLiteral("修复")));

    const QByteArray same(R"({"tag_name":"0.1.0","html_url":"https://example.invalid/release"})");
    QVERIFY(!DiagnosticLog::parseRelease(same, QStringLiteral("0.1.0")).value(QStringLiteral("newer")).toBool());
    const QByteArray older(R"({"tag_name":"0.0.9"})");
    QVERIFY(!DiagnosticLog::parseRelease(older, QStringLiteral("0.1.0")).value(QStringLiteral("newer")).toBool());

    const auto invalid = DiagnosticLog::parseRelease("not json", QStringLiteral("0.1.0"));
    QVERIFY(!invalid.value(QStringLiteral("ok")).toBool());
    QVERIFY(!invalid.value(QStringLiteral("error")).toString().isEmpty());
    const auto missing = DiagnosticLog::parseRelease(R"({"body":"没有标签"})", QStringLiteral("0.1.0"));
    QVERIFY(!missing.value(QStringLiteral("ok")).toBool());
    QVERIFY(!DiagnosticLog::version().isEmpty());
}

void AppDiagnosticsTest::checksUpdatesOverLoopback()
{
    QTcpServer server;
    QVERIFY(server.listen(QHostAddress::LocalHost));
    connect(&server, &QTcpServer::newConnection, &server, [&server] {
        auto *socket = server.nextPendingConnection();
        connect(socket, &QTcpSocket::readyRead, socket, [socket] {
            const auto request = socket->readAll();
            if (!request.contains("\r\n\r\n"))
                return;
            const QByteArray payload = socket->property("fail").toBool()
                ? QByteArray("not found")
                : QByteArray(R"({"tag_name":"v9.9.9","html_url":"https://example.invalid/v9","body":"新版本"})");
            const QByteArray status = socket->property("fail").toBool()
                ? QByteArray("404 Not Found") : QByteArray("200 OK");
            socket->write("HTTP/1.1 " + status + "\r\nContent-Type: application/json\r\nConnection: close\r\nContent-Length: "
                + QByteArray::number(payload.size()) + "\r\n\r\n" + payload);
            socket->disconnectFromHost();
        });
    });
    UpdateChecker checker;
    checker.setEndpoint(QUrl(QStringLiteral("http://127.0.0.1:%1/release").arg(server.serverPort())));
    QSignalSpy spy(&checker, &UpdateChecker::finished);
    checker.check(QStringLiteral("0.1.0"));
    QTRY_COMPARE_WITH_TIMEOUT(spy.count(), 1, 5000);
    const auto result = spy.takeFirst().at(0).toMap();
    QVERIFY2(result.value(QStringLiteral("ok")).toBool(), qPrintable(result.value(QStringLiteral("error")).toString()));
    QVERIFY(result.value(QStringLiteral("newer")).toBool());
    QCOMPARE(result.value(QStringLiteral("version")).toString(), QStringLiteral("9.9.9"));
    QVERIFY(!checker.busy());
}

QTEST_GUILESS_MAIN(AppDiagnosticsTest)
#include "appdiagnostics_test.moc"
