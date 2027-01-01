#include "remoteaccessserver.h"

#include <QElapsedTimer>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QTcpSocket>
#include <QTest>
#include <QUrlQuery>

namespace
{
struct Reply { int status = 0; QHash<QByteArray, QByteArray> headers; QByteArray body; };

Reply request(quint16 port, const QByteArray &bytes)
{
    QTcpSocket socket;
    socket.connectToHost(QStringLiteral("127.0.0.1"), port);
    bool sent = false;
    QByteArray received;
    QElapsedTimer timer;
    timer.start();
    while (timer.elapsed() < 3000) {
        QCoreApplication::processEvents();
        if (!sent && socket.state() == QAbstractSocket::ConnectedState) {
            socket.write(bytes);
            socket.flush();
            sent = true;
        }
        received += socket.readAll();
        const qsizetype split = received.indexOf("\r\n\r\n");
        if (split >= 0) {
            int length = 0;
            for (const QByteArray &line : received.left(split).split('\n')) {
                if (line.toLower().startsWith("content-length:"))
                    length = line.mid(line.indexOf(':') + 1).trimmed().toInt();
            }
            if (received.size() >= split + 4 + length)
                break;
        }
        QTest::qWait(0);
    }
    Reply reply;
    const qsizetype split = received.indexOf("\r\n\r\n");
    if (split < 0)
        return reply;
    const QList<QByteArray> lines = received.left(split).split('\n');
    if (!lines.isEmpty()) {
        const QList<QByteArray> status = lines.first().trimmed().split(' ');
        if (status.size() >= 2)
            reply.status = status.at(1).toInt();
    }
    for (int index = 1; index < lines.size(); ++index) {
        const QByteArray line = lines.at(index).trimmed();
        const qsizetype colon = line.indexOf(':');
        if (colon > 0)
            reply.headers.insert(line.left(colon).trimmed().toLower(), line.mid(colon + 1).trimmed());
    }
    reply.body = received.mid(split + 4);
    return reply;
}

QByteArray requestText(const QByteArray &method, const QByteArray &path,
                       const QByteArray &cookie = {}, const QByteArray &body = {},
                       const QList<QPair<QByteArray, QByteArray>> &extra = {})
{
    QByteArray result = method + ' ' + path + " HTTP/1.1\r\nHost: 127.0.0.1\r\nConnection: close\r\n";
    result += "Content-Length: " + QByteArray::number(body.size()) + "\r\n";
    if (!cookie.isEmpty())
        result += "Cookie: " + cookie + "\r\n";
    for (const auto &header : extra)
        result += header.first + ": " + header.second + "\r\n";
    return result + "\r\n" + body;
}
}

class RemoteAccessServerTest : public QObject
{
    Q_OBJECT

private slots:
    void authenticatesAndExposesOnlyTasksAndReviewState();
    void rejectsOversizedRequestsAndLimitsFailedTokens();
    void benchmarksAuthenticatedStateLatency();
};

void RemoteAccessServerTest::authenticatesAndExposesOnlyTasksAndReviewState()
{
    RemoteAccessServer server;
    QVariantMap received;
    server.setStateProvider([&] {
        return QVariantMap{{QStringLiteral("plan"), QVariantList{QVariantMap{{QStringLiteral("title"), QStringLiteral("fixture plan")}}}},
                           {QStringLiteral("review"), QVariantMap{{QStringLiteral("remaining"), 3}}}};
    });
    server.setTaskHandler([&](const QVariantMap &input, QString &) { received = input; return true; });
    QVERIFY(server.listen(0));
    QVERIFY(server.listening());
    QVERIFY(server.port() > 0);
    const QUrl url(server.url());
    QCOMPARE(url.host(), QStringLiteral("127.0.0.1"));
    QCOMPARE(url.port(), server.port());
    const QString token = QUrlQuery(url).queryItemValue(QStringLiteral("token"));
    QCOMPARE(token.size(), 64);

    const auto unauthenticated = request(server.port(), requestText("GET", "/?Host=127.0.0.1:1"));
    QCOMPARE(unauthenticated.status, 401);
    QVERIFY(unauthenticated.headers.value("content-security-policy").contains("frame-ancestors 'none'"));
    QVERIFY(!unauthenticated.body.contains("fixture plan"));
    QCOMPARE(request(server.port(), requestText("GET", "/?token=" + QByteArray(64, '0'))).status, 401);

    const auto login = request(server.port(), requestText("GET", "/?token=" + token.toLatin1()));
    QCOMPARE(login.status, 303);
    QVERIFY(login.headers.value("set-cookie").contains("HttpOnly"));
    QVERIFY(login.headers.value("set-cookie").contains("SameSite=Strict"));
    QVERIFY(!login.headers.value("location").contains(token.toLatin1()));
    const QByteArray cookie = login.headers.value("set-cookie").split(';').first();
    QVERIFY(!cookie.isEmpty());

    const auto page = request(server.port(), requestText("GET", "/", cookie));
    QCOMPARE(page.status, 200);
    QVERIFY(page.body.contains("今日计划"));
    QVERIFY(!page.body.contains(token.toLatin1()));
    QVERIFY(page.headers.value("x-frame-options") == "DENY");
    QVERIFY(page.headers.value("cache-control").contains("no-store"));
    QVERIFY(page.headers.value("content-security-policy").contains("script-src 'self'"));
    QVERIFY(!page.headers.value("content-security-policy").contains("unsafe-inline"));
    QCOMPARE(request(server.port(), requestText("GET", "/app.js", cookie)).status, 200);
    QCOMPARE(request(server.port(), requestText("GET", "/api/state")).status, 401);
    const auto stateReply = request(server.port(), requestText("GET", "/api/state", cookie));
    QCOMPARE(stateReply.status, 200);
    const auto state = QJsonDocument::fromJson(stateReply.body).object();
    QCOMPARE(state.value(QStringLiteral("plan")).toArray().first().toObject().value(QStringLiteral("title")).toString(),
             QStringLiteral("fixture plan"));
    QCOMPARE(state.value(QStringLiteral("review")).toObject().value(QStringLiteral("remaining")).toInt(), 3);

    const QByteArray payload = R"({"kind":"task","title":"复习电路","date":"2026-12-29","time":"19:30"})";
    const auto missingHeader = request(server.port(), requestText("POST", "/api/task", cookie, payload,
        {{"Content-Type", "application/json"}}));
    QCOMPARE(missingHeader.status, 403);
    const auto wrongOrigin = request(server.port(), requestText("POST", "/api/task", cookie, payload,
        {{"Content-Type", "application/json"}, {"X-Study-Companion", "1"},
         {"Origin", "https://attacker.invalid"}}));
    QCOMPARE(wrongOrigin.status, 403);
    const auto saved = request(server.port(), requestText("POST", "/api/task", cookie, payload,
        {{"Content-Type", "application/json"}, {"X-Study-Companion", "1"},
         {"Origin", "http://127.0.0.1:" + QByteArray::number(server.port())}}));
    QCOMPARE(saved.status, 200);
    QVERIFY(QJsonDocument::fromJson(saved.body).object().value(QStringLiteral("ok")).toBool());
    QCOMPARE(received.value(QStringLiteral("title")).toString(), QStringLiteral("复习电路"));

    server.stop();
    QVERIFY(!server.listening());
    QVERIFY(server.url().isEmpty());
    QCOMPARE(request(server.port(), requestText("GET", "/", cookie)).status, 0);
}

void RemoteAccessServerTest::rejectsOversizedRequestsAndLimitsFailedTokens()
{
    RemoteAccessServer server;
    QVERIFY(server.listen(0));
    QByteArray huge = requestText("POST", "/api/task", {}, QByteArray(5000, 'x'),
                                  {{"Content-Type", "application/json"}});
    const auto oversized = request(server.port(), huge);
    QCOMPARE(oversized.status, 413);
    const QByteArray badHost = "GET / HTTP/1.1\r\nHost: attacker.invalid\r\nConnection: close\r\n\r\n";
    QCOMPARE(request(server.port(), badHost).status, 403);
    for (int attempt = 0; attempt < 8; ++attempt)
        QCOMPARE(request(server.port(), requestText("GET", "/?token=" + QByteArray(64, '0'))).status, 401);
    const auto limited = request(server.port(), requestText("GET", "/?token=" + QByteArray(64, '1')));
    QCOMPARE(limited.status, 429);
    QVERIFY(limited.headers.value("retry-after").toInt() > 0);
    server.stop();
}

void RemoteAccessServerTest::benchmarksAuthenticatedStateLatency()
{
    if (!qEnvironmentVariableIsSet("STUDY_BENCHMARK_COMPONENTS"))
        return;
    RemoteAccessServer server;
    server.setStateProvider([&] { return QVariantMap{{QStringLiteral("plan"), QVariantList{}},
                                                       {QStringLiteral("review"), QVariantMap{{QStringLiteral("remaining"), 0}}}}; });
    QVERIFY(server.listen(0));
    const QUrl url(server.url());
    const QByteArray token = QUrlQuery(url).queryItemValue(QStringLiteral("token")).toLatin1();
    const auto login = request(server.port(), requestText("GET", "/?token=" + token));
    const QByteArray cookie = login.headers.value("set-cookie").split(';').first();
    QVERIFY(!cookie.isEmpty());
    constexpr int requests = 50;
    QElapsedTimer timer;
    timer.start();
    for (int index = 0; index < requests; ++index)
        QCOMPARE(request(server.port(), requestText("GET", "/api/state", cookie)).status, 200);
    const double elapsedMs = timer.nsecsElapsed() / 1e6;
    qInfo("loopback state API: %d authenticated HTTP round trips in %.2f ms (%.3f ms/request)",
          requests, elapsedMs, elapsedMs / requests);
    server.stop();
}

QTEST_GUILESS_MAIN(RemoteAccessServerTest)
#include "remoteaccessserver_test.moc"
