#include "modelclient.h"

#include <QHostAddress>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSignalSpy>
#include <QTcpServer>
#include <QTcpSocket>
#include <QTest>

class ModelClientTest : public QObject
{
    Q_OBJECT

private slots:
    void response_data();
    void response();
    void imageInput_data();
    void imageInput();
    void budgetRequest_data();
    void budgetRequest();
};

void ModelClientTest::response_data()
{
    QTest::addColumn<bool>("responses");
    QTest::addColumn<QByteArray>("mime");
    QTest::addColumn<QByteArray>("payload");
    QTest::addColumn<QString>("answer");

    const QByteArray sse = "text/event-stream; charset=utf-8";
    const QByteArray json = "application/json";
    const QByteArray delta = "data: {\"choices\":[{\"delta\":{\"content\":\"draft\"}}]}\n\n";
    const QByteArray stop = "data: {\"choices\":[{\"finish_reason\":\"stop\"}]}\n\n";
    const QByteArray done = "data: [DONE]\n\n";
    const QByteArray responseDelta = "data: {\"type\":\"response.output_text.delta\",\"delta\":\"draft\"}\n\n";
    const QByteArray finalOutput = R"([{"type":"message","content":[{"type":"output_text","text":"final reply"}]}])";

    QTest::newRow("completion_stop") << false << sse << (delta + stop + done) << QStringLiteral("draft");
    QTest::newRow("completion_done_only") << false << sse << (delta + done) << QStringLiteral("draft");
    QTest::newRow("completion_early_eof") << false << sse << delta << QString();
    QTest::newRow("completion_incomplete_marker") << false << sse << (delta + "data: [DONE]\n") << QString();
    QTest::newRow("completion_length") << false << sse
        << (delta + "data: {\"choices\":[{\"finish_reason\":\"length\"}]}\n\n" + done) << QString();
    QTest::newRow("completion_filtered") << false << sse
        << (delta + "data: {\"choices\":[{\"finish_reason\":\"content_filter\"}]}\n\n" + done) << QString();
    QTest::newRow("completion_crlf") << false << sse
        << QByteArray(delta + stop).replace("\n", "\r\n") << QStringLiteral("draft");
    QTest::newRow("completion_cr_bom_multiline") << false << sse
        << (QByteArray("\xef\xbb\xbf") + ": keep alive\r\rdata: {\"choices\":\r"
            "data: [{\"delta\":{\"content\":\"split bytes\"}}]}\r\rdata: [DONE]\r\r")
        << QStringLiteral("split bytes");
    QTest::newRow("completion_json") << false << json
        << QByteArray(R"({"choices":[{"message":{"content":"final reply"},"finish_reason":"stop"}]})")
        << QStringLiteral("final reply");
    QTest::newRow("responses_completed") << true << sse
        << (responseDelta + "data: {\"type\":\"response.completed\",\"response\":{\"status\":\"completed\",\"output\":"
            + finalOutput + "}}\n\n") << QStringLiteral("final reply");
    QTest::newRow("responses_early_eof") << true << sse << (responseDelta + done) << QString();
    QTest::newRow("responses_incomplete") << true << sse
        << (responseDelta + "data: {\"type\":\"response.incomplete\",\"response\":{\"status\":\"incomplete\",\"output\":"
            + finalOutput + "}}\n\n") << QString();
    QTest::newRow("responses_failed_without_message") << true << sse
        << (responseDelta + "data: {\"type\":\"response.failed\",\"response\":{\"status\":\"failed\"}}\n\n") << QString();
    QTest::newRow("responses_json_incomplete") << true << json
        << (QByteArray("{\"status\":\"incomplete\",\"output\":") + finalOutput + "}") << QString();
    QTest::newRow("responses_json_completed") << true << json
        << (QByteArray("{\"status\":\"completed\",\"output\":") + finalOutput + "}") << QStringLiteral("final reply");
}

void ModelClientTest::imageInput_data()
{
    QTest::addColumn<bool>("responses");
    QTest::newRow("chat_completions") << false;
    QTest::newRow("responses") << true;
}

void ModelClientTest::imageInput()
{
    QFETCH(bool, responses);
    QTcpServer server;
    QVERIFY(server.listen(QHostAddress::LocalHost));
    QJsonObject request;
    connect(&server, &QTcpServer::newConnection, &server, [&] {
        auto *socket = server.nextPendingConnection();
        connect(socket, &QTcpSocket::readyRead, socket, [socket, &request] {
            const auto received = socket->property("received").toByteArray() + socket->readAll();
            socket->setProperty("received", received);
            const auto boundary = received.indexOf("\r\n\r\n");
            if (boundary >= 0)
                request = QJsonDocument::fromJson(received.sliced(boundary + 4)).object();
        });
    });

    const QString image = QStringLiteral("data:image/jpeg;base64,ZmFrZS1pbWFnZS1ieXRlcw==");
    const QString question = QStringLiteral("Describe the sample.");
    const auto endpoint = QStringLiteral("http://127.0.0.1:%1/v1/%2").arg(server.serverPort())
        .arg(responses ? QStringLiteral("responses") : QStringLiteral("chat/completions"));
    ModelClient client;
    const QJsonArray parts{QJsonObject{{QStringLiteral("type"), QStringLiteral("text")}, {QStringLiteral("text"), question}},
        QJsonObject{{QStringLiteral("type"), QStringLiteral("image_url")},
            {QStringLiteral("image_url"), QJsonObject{{QStringLiteral("url"), image}}}}};
    client.send(QUrl(endpoint), QStringLiteral("vision-fixture"), {}, QJsonArray{
        QJsonObject{{QStringLiteral("role"), QStringLiteral("user")}, {QStringLiteral("content"), parts}}});
    QTRY_VERIFY_WITH_TIMEOUT(!request.isEmpty(), 4000);
    client.cancel();
    const auto messages = request.value(responses ? QStringLiteral("input") : QStringLiteral("messages")).toArray();
    QCOMPARE(messages.size(), 1);
    const auto content = messages.first().toObject().value(QStringLiteral("content")).toArray();
    QCOMPARE(content.size(), 2);
    QCOMPARE(content.at(0).toObject().value(QStringLiteral("text")).toString(), question);
    const auto sent = content.at(1).toObject();
    QCOMPARE(sent.value(QStringLiteral("type")).toString(), responses ? QStringLiteral("input_image") : QStringLiteral("image_url"));
    const auto imageUrl = sent.value(QStringLiteral("image_url"));
    QCOMPARE(responses ? imageUrl.toString() : imageUrl.toObject().value(QStringLiteral("url")).toString(), image);
}

void ModelClientTest::response()
{
    QFETCH(bool, responses);
    QFETCH(QByteArray, mime);
    QFETCH(QByteArray, payload);
    QFETCH(QString, answer);

    QTcpServer server;
    QVERIFY(server.listen(QHostAddress::LocalHost));
    connect(&server, &QTcpServer::newConnection, &server, [&] {
        auto *socket = server.nextPendingConnection();
        connect(socket, &QTcpSocket::readyRead, socket, [socket, mime, payload] {
            socket->readAll();
            if (socket->property("responded").toBool())
                return;
            socket->setProperty("responded", true);
            socket->write("HTTP/1.1 200 OK\r\nContent-Type: " + mime + "\r\nConnection: close\r\nContent-Length: "
                          + QByteArray::number(payload.size()) + "\r\n\r\n");
            const auto split = payload.size() / 2;
            socket->write(payload.first(split));
            QTimer::singleShot(15, socket, [socket, payload, split] {
                socket->write(payload.sliced(split));
                socket->disconnectFromHost();
            });
        });
    });

    ModelClient client;
    QSignalSpy succeeded(&client, &ModelClient::succeeded);
    QSignalSpy failed(&client, &ModelClient::failed);
    const auto endpoint = QStringLiteral("http://127.0.0.1:%1/v1/%2").arg(server.serverPort())
        .arg(responses ? QStringLiteral("responses") : QStringLiteral("chat/completions"));
    client.send(QUrl(endpoint), QStringLiteral("fixture-model"), {}, {});
    QTRY_COMPARE_WITH_TIMEOUT(succeeded.count() + failed.count(), 1, 4000);
    QVERIFY(!client.busy());
    if (answer.isEmpty()) {
        QCOMPARE(failed.count(), 1);
        QVERIFY(!failed.first().first().toString().isEmpty());
    } else {
        QCOMPARE(succeeded.count(), 1);
        QCOMPARE(succeeded.first().first().toString(), answer);
    }
}

void ModelClientTest::budgetRequest_data()
{
    QTest::addColumn<bool>("responses");
    QTest::newRow("chat_completions") << false;
    QTest::newRow("responses") << true;
}

void ModelClientTest::budgetRequest()
{
    QFETCH(bool, responses);
    QTcpServer server;
    QVERIFY(server.listen(QHostAddress::LocalHost));
    QJsonObject request;
    connect(&server, &QTcpServer::newConnection, &server, [&] {
        auto *socket = server.nextPendingConnection();
        connect(socket, &QTcpSocket::readyRead, socket, [socket, &request, responses] {
            const auto received = socket->property("received").toByteArray() + socket->readAll();
            socket->setProperty("received", received);
            const auto boundary = received.indexOf("\r\n\r\n");
            if (boundary < 0 || !request.isEmpty())
                return;
            request = QJsonDocument::fromJson(received.sliced(boundary + 4)).object();
            const QByteArray payload = responses
                ? QByteArray(R"({"status":"incomplete","incomplete_details":{"reason":"max_output_tokens"},"output":[{"type":"message","content":[{"type":"output_text","text":"bounded reply"}]}]})")
                : QByteArray(R"({"choices":[{"message":{"content":"bounded reply"},"finish_reason":"length"}]})");
            socket->write("HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nConnection: close\r\nContent-Length: "
                          + QByteArray::number(payload.size()) + "\r\n\r\n" + payload);
            socket->disconnectFromHost();
        });
    });
    const auto endpoint = QStringLiteral("http://127.0.0.1:%1/v1/%2").arg(server.serverPort())
        .arg(responses ? QStringLiteral("responses") : QStringLiteral("chat/completions"));
    ModelClient client;
    QSignalSpy succeeded(&client, &ModelClient::succeeded);
    QSignalSpy failed(&client, &ModelClient::failed);
    client.send(QUrl(endpoint), QStringLiteral("fixture-model"), {}, QJsonArray{
        QJsonObject{{QStringLiteral("role"), QStringLiteral("user")}, {QStringLiteral("content"), QStringLiteral("fixture")}}},
        QString(), 128, true);
    QTRY_COMPARE_WITH_TIMEOUT(succeeded.count() + failed.count(), 1, 4000);
    QCOMPARE(failed.count(), 0);
    QCOMPARE(succeeded.count(), 1);
    QCOMPARE(succeeded.first().first().toString(), QStringLiteral("bounded reply"));
    QCOMPARE(request.value(responses ? QStringLiteral("max_output_tokens") : QStringLiteral("max_tokens")).toInt(), 128);
}

QTEST_GUILESS_MAIN(ModelClientTest)

#include "model_client_test.moc"
