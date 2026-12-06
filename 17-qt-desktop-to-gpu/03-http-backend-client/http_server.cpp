#include "http_server.hpp"
#include <QHostAddress>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QTimer>
#include <algorithm>
#include <memory>

namespace {
constexpr qsizetype header_limit = 8192, body_limit = 4096, total_limit = header_limit + body_limit + 4;
QByteArray json(const QJsonObject& object) { return QJsonDocument(object).toJson(QJsonDocument::Compact); }
}
ParseState parse_request(const QByteArray& bytes, Request& result)
{
    const auto end = bytes.indexOf("\r\n\r\n");
    if (end < 0) return bytes.size() > header_limit ? ParseState::too_large : ParseState::incomplete;
    if (end > header_limit) return ParseState::too_large;
    auto separator_check = bytes.left(end); separator_check.replace("\r\n", "");
    if (separator_check.contains('\r') || separator_check.contains('\n')) return ParseState::invalid;
    const auto lines = bytes.left(end).split('\n');
    if (lines.isEmpty()) return ParseState::invalid;
    const auto first = lines[0].trimmed().split(' ');
    if (first.size() != 3 || first[2] != "HTTP/1.1" || !first[1].startsWith('/')) return ParseState::invalid;
    result = {}; result.method = first[0]; result.path = first[1];
    for (qsizetype i = 1; i < lines.size(); ++i) {
        if (lines[i].startsWith(' ') || lines[i].startsWith('\t')) return ParseState::invalid;
        const auto line = lines[i].trimmed(); const auto colon = line.indexOf(':');
        if (colon <= 0 || line.startsWith(' ') || line.startsWith('\t')) return ParseState::invalid;
        const auto name = line.left(colon).toLower();
        if (!std::all_of(name.begin(), name.end(), [](char c) { return (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '-'; }))
            return ParseState::invalid;
        if (result.headers.contains(name)) return ParseState::invalid;
        result.headers[name] = line.mid(colon + 1).trimmed();
    }
    if (result.headers.contains("transfer-encoding")) return ParseState::invalid;
    if (result.headers.value("host").isEmpty()) return ParseState::invalid;
    if (result.method == "POST" && !result.headers.contains("content-length")) return ParseState::invalid;
    qlonglong size = 0;
    if (result.headers.contains("content-length")) {
        const auto field = result.headers["content-length"];
        if (field.isEmpty() || !std::all_of(field.begin(), field.end(), [](char c) { return c >= '0' && c <= '9'; })) return ParseState::invalid;
        bool valid = false; size = field.toLongLong(&valid);
        if (!valid || size > body_limit) return ParseState::too_large;
    }
    const auto actual = bytes.size() - end - 4;
    if (actual < size) return ParseState::incomplete;
    if (actual != size) return ParseState::invalid; // This small server closes after one request, no pipelining.
    result.body = bytes.mid(end + 4); return ParseState::ready;
}
LocalBackend::LocalBackend(TaskStore& store, QObject* parent) : QObject(parent), store_(store)
{
    connect(&listener_, &QTcpServer::newConnection, this, [this] { accept(); });
}
bool LocalBackend::listen(quint16 port) { return listener_.listen(QHostAddress::LocalHost, port); }
void LocalBackend::reply(QTcpSocket* socket, int status, const QByteArray& body)
{
    if (socket->property("responded").toBool()) return;
    socket->setProperty("responded", true);
    socket->write("HTTP/1.1 " + QByteArray::number(status) + " Result\r\nContent-Type: application/json; charset=utf-8\r\nContent-Length: "
                  + QByteArray::number(body.size()) + "\r\nConnection: close\r\n\r\n" + body);
    socket->disconnectFromHost();
    QTimer::singleShot(2000, socket, [socket] { if (socket->state() != QAbstractSocket::UnconnectedState) socket->abort(); });
}
void LocalBackend::accept()
{
    while (auto* socket = listener_.nextPendingConnection()) {
        if (active_ >= 16) { connect(socket, &QTcpSocket::disconnected, socket, &QObject::deleteLater); reply(socket, 503, "{\"error\":\"busy\"}"); continue; }
        ++active_; socket->setReadBufferSize(total_limit + 1);
        auto bytes = std::make_shared<QByteArray>();
        auto* deadline = new QTimer(socket); deadline->setSingleShot(true); deadline->start(4000);
        connect(deadline, &QTimer::timeout, socket, [this, socket] { reply(socket, 408, "{\"error\":\"timeout\"}"); });
        connect(socket, &QTcpSocket::disconnected, this, [this, socket] { --active_; socket->deleteLater(); });
        connect(socket, &QTcpSocket::readyRead, this, [this, socket, bytes, deadline] {
            if (socket->property("responded").toBool()) return;
            bytes->append(socket->read(total_limit + 1 - bytes->size()));
            if (bytes->size() > total_limit) { deadline->stop(); reply(socket, 413, "{\"error\":\"limit\"}"); return; }
            Request request; const auto state = parse_request(*bytes, request);
            if (state == ParseState::incomplete) return;
            deadline->stop();
            if (state != ParseState::ready) { reply(socket, state == ParseState::too_large ? 413 : 400, "{\"error\":\"request\"}"); return; }
            dispatch(socket, request);
        });
    }
}
void LocalBackend::dispatch(QTcpSocket* socket, const Request& request)
{
    if (request.method == "GET" && request.path == "/health") { reply(socket, 200, "{\"status\":\"ok\"}"); return; }
    if (request.path != "/api/tasks") { reply(socket, 404, "{\"error\":\"not_found\"}"); return; }
    try {
        if (request.method == "GET") {
            QJsonArray tasks; for (const auto& item : store_.list())
                tasks.append(QJsonObject{{"id", QString::number(item.id)}, {"title", item.title}, {"done", item.done}});
            reply(socket, 200, QJsonDocument(tasks).toJson(QJsonDocument::Compact));
        } else if (request.method == "POST") {
            QJsonParseError error; const auto body = QJsonDocument::fromJson(request.body, &error);
            if (error.error != QJsonParseError::NoError || !body.isObject() || !body.object()["title"].isString()) {
                reply(socket, 400, "{\"error\":\"json\"}"); return;
            }
            if (store_.list().size() >= 1000) { reply(socket, 429, "{\"error\":\"task_limit\"}"); return; }
            const auto task = store_.create(body.object()["title"].toString(), QString::fromLatin1(request.headers.value("idempotency-key")));
            reply(socket, 201, json({{"id", QString::number(task.id)}, {"title", task.title}}));
        } else reply(socket, 405, "{\"error\":\"method\"}");
    } catch (const std::exception& error) {
        const QByteArray code(error.what());
        reply(socket, code == "E_KEY_CONFLICT" ? 409 : (code == "E_TITLE" || code == "E_KEY" ? 400 : 500), json({{"error", QString::fromLatin1(code.startsWith("E_") ? code : QByteArray("database"))}}));
    }
}
