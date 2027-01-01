#include "dailytoolclient.h"

#include <QHostAddress>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSignalSpy>
#include <QTcpServer>
#include <QTcpSocket>
#include <QTest>
#include <QTimer>
#include <QUrlQuery>

#include <functional>

namespace
{
struct Response {
    int status = 200;
    QByteArray body = "{}";
    QByteArray contentType = "application/json; charset=utf-8";
    int delayMs = 0;
};

class LocalHttpServer
{
public:
    explicit LocalHttpServer(std::function<Response(const QUrl &)> handler)
        : handler(std::move(handler))
    {
        if (!server.listen(QHostAddress::LocalHost))
            return;
        QObject::connect(&server, &QTcpServer::newConnection, &server, [this] {
            while (auto *socket = server.nextPendingConnection()) {
                QObject::connect(socket, &QTcpSocket::readyRead, socket, [this, socket] {
                    const auto received = socket->property("received").toByteArray() + socket->readAll();
                    socket->setProperty("received", received);
                    const auto boundary = received.indexOf("\r\n\r\n");
                    if (boundary < 0 || socket->property("handled").toBool())
                        return;
                    socket->setProperty("handled", true);
                    const auto requestLine = received.left(boundary).split('\r').first();
                    const auto target = requestLine.split(' ').value(1);
                    targets.append(target);
                    const Response response = this->handler(QUrl::fromEncoded("http://localhost" + target));
                    const auto write = [socket, response] {
                        if (!socket)
                            return;
                        const auto reason = response.status == 200 ? "OK" : "Error";
                        socket->write("HTTP/1.1 " + QByteArray::number(response.status) + " " + reason
                                      + "\r\nContent-Type: " + response.contentType
                                      + "\r\nContent-Length: " + QByteArray::number(response.body.size())
                                      + "\r\nConnection: close\r\n\r\n" + response.body);
                        socket->disconnectFromHost();
                    };
                    if (response.delayMs > 0)
                        QTimer::singleShot(response.delayMs, socket, write);
                    else
                        write();
                });
                QObject::connect(socket, &QTcpSocket::disconnected, socket, &QObject::deleteLater);
            }
        });
    }

    QUrl url(const QString &path) const
    {
        return QUrl(QStringLiteral("http://127.0.0.1:%1%2").arg(server.serverPort()).arg(path));
    }

    QTcpServer server;
    std::function<Response(const QUrl &)> handler;
    QUrlQuery queryAt(int index) const
    {
        return QUrlQuery(QUrl(targets.value(index)));
    }
    QStringList targets;
};
}

class DailyToolClientTest : public QObject
{
    Q_OBJECT

private slots:
    void weatherUsesDecodedQueryAndFormatsResponse();
    void reportsHttpAndJsonFailures_data();
    void reportsHttpAndJsonFailures();
    void rejectsOversizedResponse();
    void cancelPreventsLateResult();
    void escapesRemoteDisplayFields();
};

void DailyToolClientTest::weatherUsesDecodedQueryAndFormatsResponse()
{
    LocalHttpServer server([](const QUrl &url) {
        if (url.path() == QStringLiteral("/geo")) {
            return Response{200, R"({"results":[{"name":"杭州","country":"中国","latitude":30.25,"longitude":120.16}]})"};
        }
        return Response{200, R"({"current":{"temperature_2m":21.4,"apparent_temperature":20.8,"relative_humidity_2m":63,"precipitation":0,"wind_speed_10m":8.2,"time":"2027-01-01T17:00"}})"};
    });
    QVERIFY(server.server.isListening());
    DailyToolClient client({server.url(QStringLiteral("/geo")), server.url(QStringLiteral("/forecast")),
                            server.url(QStringLiteral("/wiki"))});
    QSignalSpy succeeded(&client, &DailyToolClient::succeeded);
    QSignalSpy failed(&client, &DailyToolClient::failed);
    QVERIFY(client.queryWeather(QStringLiteral("杭州 西湖")));
    QVERIFY(client.busy());
    QTRY_COMPARE_WITH_TIMEOUT(succeeded.count() + failed.count(), 1, 4000);
    QCOMPARE(succeeded.count(), 1);
    QCOMPARE(failed.count(), 0);
    QVERIFY(!client.busy());
    QCOMPARE(server.targets.size(), 2);

    const auto geocoding = server.queryAt(0);
    QCOMPARE(geocoding.queryItemValue(QStringLiteral("name"), QUrl::FullyDecoded),
             QStringLiteral("杭州 西湖"));
    QVERIFY(!server.targets.at(0).contains(QStringLiteral("%25")));
    const auto forecast = server.queryAt(1);
    QCOMPARE(forecast.queryItemValue(QStringLiteral("latitude")), QStringLiteral("30.25000"));
    QCOMPARE(forecast.queryItemValue(QStringLiteral("longitude")), QStringLiteral("120.16000"));
    const auto answer = succeeded.takeFirst().first().toString();
    QVERIFY(answer.contains(QStringLiteral("杭州 · 中国")));
    QVERIFY(answer.contains(QStringLiteral("21.4 °C")));
    QVERIFY(answer.contains(QStringLiteral("湿度 63%")));
    QVERIFY(answer.contains(QStringLiteral("Open-Meteo")));
}

void DailyToolClientTest::reportsHttpAndJsonFailures_data()
{
    QTest::addColumn<int>("status");
    QTest::addColumn<QByteArray>("body");
    QTest::newRow("http_503") << 503 << QByteArray("unavailable");
    QTest::newRow("invalid_json") << 200 << QByteArray("not-json");
    QTest::newRow("array_instead_of_object") << 200 << QByteArray("[]");
}

void DailyToolClientTest::reportsHttpAndJsonFailures()
{
    QFETCH(int, status);
    QFETCH(QByteArray, body);
    LocalHttpServer server([status, body](const QUrl &) {
        return Response{status, body};
    });
    DailyToolClient client({server.url(QStringLiteral("/geo")), server.url(QStringLiteral("/forecast")),
                            server.url(QStringLiteral("/wiki"))});
    QSignalSpy succeeded(&client, &DailyToolClient::succeeded);
    QSignalSpy failed(&client, &DailyToolClient::failed);
    QVERIFY(client.querySearch(QStringLiteral("电路")));
    QTRY_COMPARE_WITH_TIMEOUT(succeeded.count() + failed.count(), 1, 4000);
    QCOMPARE(succeeded.count(), 0);
    QCOMPARE(failed.count(), 1);
    QVERIFY(!failed.first().first().toString().isEmpty());
    QVERIFY(!client.busy());
    QVERIFY(client.activity().isEmpty());
}

void DailyToolClientTest::rejectsOversizedResponse()
{
    LocalHttpServer server([](const QUrl &) {
        return Response{200, QByteArray(1024 * 1024 + 64, 'x')};
    });
    DailyToolClient client({server.url(QStringLiteral("/geo")), server.url(QStringLiteral("/forecast")),
                            server.url(QStringLiteral("/wiki"))});
    QSignalSpy succeeded(&client, &DailyToolClient::succeeded);
    QSignalSpy failed(&client, &DailyToolClient::failed);
    QVERIFY(client.querySearch(QStringLiteral("limits")));
    QTRY_COMPARE_WITH_TIMEOUT(succeeded.count() + failed.count(), 1, 4000);
    QCOMPARE(failed.count(), 1);
    QVERIFY(failed.first().first().toString().contains(QStringLiteral("过大")));
}

void DailyToolClientTest::cancelPreventsLateResult()
{
    LocalHttpServer server([](const QUrl &) {
        return Response{200, R"({"query":{"search":[{"pageid":7,"title":"late"}]}})", {}, 180};
    });
    DailyToolClient client({server.url(QStringLiteral("/geo")), server.url(QStringLiteral("/forecast")),
                            server.url(QStringLiteral("/wiki"))});
    QSignalSpy succeeded(&client, &DailyToolClient::succeeded);
    QSignalSpy failed(&client, &DailyToolClient::failed);
    QSignalSpy canceled(&client, &DailyToolClient::canceled);
    QVERIFY(client.querySearch(QStringLiteral("cancel")));
    QTRY_COMPARE_WITH_TIMEOUT(server.targets.size(), 1, 2000);
    client.cancel();
    QCOMPARE(canceled.count(), 1);
    QVERIFY(!client.busy());
    QTest::qWait(260);
    QCOMPARE(succeeded.count(), 0);
    QCOMPARE(failed.count(), 0);
    QCOMPARE(canceled.count(), 1);
    QVERIFY(!client.queryWeather(QString()));
}

void DailyToolClientTest::escapesRemoteDisplayFields()
{
    const QUrl url = DailyToolClient::withQuery(QUrl(QStringLiteral("https://example.test/search")), {
        {QStringLiteral("q"), QStringLiteral("C++ & 电路 设计")}
    });
    QCOMPARE(QUrlQuery(url).queryItemValue(QStringLiteral("q"), QUrl::FullyDecoded),
             QStringLiteral("C++ & 电路 设计"));
    QVERIFY(!url.toEncoded().contains("%25"));

    const QJsonObject response{{QStringLiteral("query"), QJsonObject{{QStringLiteral("search"), QJsonArray{
        QJsonObject{{QStringLiteral("pageid"), 42},
                    {QStringLiteral("title"), QStringLiteral(" 一\n行\u202e标题 ")}},
        QJsonObject{{QStringLiteral("pageid"), 0}, {QStringLiteral("title"), QStringLiteral("invalid")}}
    }}}}};
    const auto answer = DailyToolClient::searchAnswer(response);
    QVERIFY(answer.contains(QStringLiteral("一 行 标题")));
    QVERIFY(!answer.contains(QChar(0x202e)));
    QVERIFY(answer.contains(QStringLiteral("curid=42")));
    QVERIFY(!answer.contains(QStringLiteral("invalid")));
}

QTEST_GUILESS_MAIN(DailyToolClientTest)

#include "dailytoolclient_test.moc"
