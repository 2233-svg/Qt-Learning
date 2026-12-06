#include "http_server.hpp"
#include "course.hpp"
#include <QCoreApplication>
#include <QEventLoop>
#include <QHostAddress>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QTimer>
#include <QUrl>

struct Response { int status; QByteArray body; };
Response send(QNetworkAccessManager& client, const QUrl& url, const QByteArray& method,
              const QByteArray& body = {}, const QByteArray& key = {})
{
    QNetworkRequest request(url); request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
    if (!key.isEmpty()) request.setRawHeader("Idempotency-Key", key);
    auto* reply = client.sendCustomRequest(request, method, body);
    QEventLoop loop; QTimer deadline; deadline.setSingleShot(true); bool expired = false;
    QObject::connect(reply, &QNetworkReply::finished, &loop, &QEventLoop::quit);
    QObject::connect(&deadline, &QTimer::timeout, &loop, [&] { expired = true; reply->abort(); loop.quit(); });
    deadline.start(5000); loop.exec();
    const Response result{reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt(), reply->readAll()};
    reply->deleteLater(); course::require(!expired, "异步请求总超时");
    std::cout << "HTTP " << result.status << " " << result.body.constData() << '\n'; return result;
}
QByteArray raw_request(quint16 port, const QByteArray& first, const QByteArray& rest = {})
{
    QTcpSocket socket; QEventLoop loop; QTimer deadline; deadline.setSingleShot(true);
    QByteArray response; bool expired = false;
    QObject::connect(&socket, &QTcpSocket::connected, &loop, [&] {
        socket.write(first);
        if (!rest.isEmpty()) QTimer::singleShot(10, &socket, [&] { socket.write(rest); });
    });
    QObject::connect(&socket, &QTcpSocket::readyRead, &loop, [&] { response += socket.readAll(); });
    QObject::connect(&socket, &QTcpSocket::disconnected, &loop, &QEventLoop::quit);
    QObject::connect(&deadline, &QTimer::timeout, &loop, [&] { expired = true; socket.abort(); loop.quit(); });
    deadline.start(5000); socket.connectToHost(QHostAddress::LocalHost, port); loop.exec(); response += socket.readAll();
    course::require(!expired, "raw request timed out"); return response;
}
int main(int argc, char** argv)
{
    console_utf8::configure(); QCoreApplication app(argc, argv);
    try {
    TaskStore store(":memory:"); LocalBackend backend(store);
    const bool serve = app.arguments().contains("--server");
    if (!backend.listen(serve ? 8765 : 0)) { std::cerr << "listen failed\n"; return 1; }
    std::cout << "Loopback backend: http://127.0.0.1:" << backend.port() << std::endl;
    if (serve) return app.exec();
    return course::run("[03] 真实回环 HTTP：Qt 异步客户端 + SQLite 后端", [&] {
        const QString base = QString("http://127.0.0.1:%1").arg(backend.port());
        QNetworkAccessManager client;
        course::expect(send(client, QUrl(base + "/health"), "GET").status, 200, "健康检查");
        const auto body = QJsonDocument(QJsonObject{{"title", QStringLiteral("网络任务")}}).toJson(QJsonDocument::Compact);
        const auto first = send(client, QUrl(base + "/api/tasks"), "POST", body, "request-1");
        const auto repeated = send(client, QUrl(base + "/api/tasks"), "POST", body, "request-1");
        course::expect(first.status, 201, "创建记录"); course::require(repeated.body == first.body, "重试必须返回相同记录");
        course::expect(store.list().size(), qsizetype{1}, "幂等键防止重复创建");
        course::expect(send(client, QUrl(base + "/api/tasks"), "POST", "{\"title\":\"different\"}", "request-1").status, 409, "同键不同载荷");
        course::expect(send(client, QUrl(base + "/api/tasks"), "POST", "{\"title\":\" \"}", "bad-title").status, 400, "非法标题");
        course::expect(send(client, QUrl(base + "/api/tasks"), "DELETE").status, 405, "不支持的方法");
        course::expect(send(client, QUrl(base + "/missing"), "GET").status, 404, "未知路径");
        course::require(QJsonDocument::fromJson(send(client, QUrl(base + "/api/tasks"), "GET").body).array().size() == 1, "列表错误");
        const auto duplicate = raw_request(backend.port(), "POST /api/tasks HTTP/1.1\r\nHost: localhost\r\nContent-Length: 0\r\nContent-Length: 0\r\n\r\n");
        course::require(duplicate.startsWith("HTTP/1.1 400"), "重复 Content-Length 应拒绝");
        const auto huge = raw_request(backend.port(), "POST /api/tasks HTTP/1.1\r\nHost: localhost\r\nContent-Length: 999999999\r\n\r\n");
        course::require(huge.startsWith("HTTP/1.1 413"), "超限应在分配载荷前拒绝");
        Request request;
        const QByteArray header = "POST /api/tasks HTTP/1.1\r\nHost: localhost\r\nIdempotency-Key: fragmented\r\nContent-Length: " + QByteArray::number(body.size()) + "\r\n\r\n";
        course::require(parse_request(header + body.left(2), request) == ParseState::incomplete, "分段载荷不可提前解析");
        course::require(raw_request(backend.port(), header + body.left(2), body.mid(2)).startsWith("HTTP/1.1 201"), "分段网络请求失败");
        std::cout << "真实 socket、分段读、幂等、400/404/405/409/413 检查通过；无外网访问。\n";
    });
    } catch (const std::exception& error) {
        std::cerr << "FAIL: " << error.what() << '\n'; return 1;
    }
}
