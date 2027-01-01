#include "remoteaccessserver.h"

#include <QCryptographicHash>
#include <QHostAddress>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonParseError>
#include <QRandomGenerator>
#include <QTcpSocket>
#include <QTimer>
#include <QUrl>
#include <QUrlQuery>

namespace
{
constexpr qsizetype HeaderLimit = 16 * 1024;
constexpr qsizetype BodyLimit = 4096;
constexpr int SessionSeconds = 30 * 60;
constexpr int FailureWindowSeconds = 30;
constexpr int FailureLimit = 8;
const QByteArray CookieName("study_session=");

QByteArray randomSecret()
{
    QByteArray bytes(32, Qt::Uninitialized);
    QRandomGenerator *generator = QRandomGenerator::system();
    for (qsizetype index = 0; index < bytes.size(); index += 4) {
        const quint32 value = generator->generate();
        for (int part = 0; part < 4 && index + part < bytes.size(); ++part)
            bytes[index + part] = static_cast<char>((value >> (part * 8)) & 0xff);
    }
    return bytes.toHex();
}

QByteArray trimLine(QByteArray line)
{
    while (line.endsWith('\r') || line.endsWith('\n'))
        line.chop(1);
    return line;
}

QString mobileStyle()
{
    return QStringLiteral(R"(body{font-family:system-ui,sans-serif;margin:0;background:#f5f1ea;color:#253047}main{max-width:720px;margin:auto;padding:20px}section{background:#fff;border:1px solid #d8d1c4;border-radius:14px;padding:16px;margin:12px 0}h1{font-size:24px}h2{font-size:18px}.row{padding:8px 0;border-bottom:1px solid #eee}label{display:block;margin-top:10px}input,select,button{font:inherit;padding:9px;width:100%;box-sizing:border-box}button{margin-top:12px;background:#253047;color:#fff;border:0;border-radius:9px}.muted{color:#697386}@media(max-width:480px){main{padding:12px}})");
}
QString mobileScript()
{
    return QStringLiteral(R"(async function load(){const r=await fetch('/api/state',{cache:'no-store'});if(!r.ok)return;const s=await r.json();plan.textContent='';for(const t of (s.plan||[])){const d=document.createElement('div');d.className='row';d.textContent=(t.completed?'✓ ':'○ ')+t.title+' · '+t.date+(t.time?' '+t.time:'');plan.appendChild(d)}review.textContent=(s.review.completed||0)+' / '+((s.review.completed||0)+(s.review.remaining||0));}taskForm.addEventListener('submit',async e=>{e.preventDefault();const body=JSON.stringify({kind:taskKind.value,title:taskTitle.value,date:taskDate.value,time:taskTime.value});const r=await fetch('/api/task',{method:'POST',headers:{'Content-Type':'application/json','X-Study-Companion':'1'},body});const v=await r.json();notice.textContent=v.ok?'已保存':(v.error||'保存失败');if(v.ok){taskTitle.value='';await load()}});taskDate.value=new Date().toLocaleDateString('en-CA');load();)");
}
}

RemoteAccessServer::RemoteAccessServer(QObject *parent) : QObject(parent)
{
    connect(&m_server, &QTcpServer::newConnection, this, &RemoteAccessServer::acceptConnections);
}

RemoteAccessServer::~RemoteAccessServer() { stop(); }

bool RemoteAccessServer::listen(quint16 port)
{
    if (m_server.isListening())
        return true;
    m_token = randomSecret();
    m_sessions.clear();
    m_failures.clear();
    // LocalHost is intentional. There is no configuration path to expose this
    // unencrypted service directly on a LAN or public interface.
    return m_server.listen(QHostAddress::LocalHost, port);
}

void RemoteAccessServer::stop()
{
    m_token.clear();
    m_sessions.clear();
    m_failures.clear();
    m_reading.clear();
    const auto sockets = m_buffers.keys();
    m_buffers.clear();
    for (QTcpSocket *socket : sockets) {
        if (socket) {
            socket->disconnect(this);
            socket->disconnectFromHost();
            socket->deleteLater();
        }
    }
    m_server.close();
}

QString RemoteAccessServer::url() const
{
    if (!m_server.isListening() || m_token.isEmpty())
        return {};
    return QStringLiteral("http://127.0.0.1:%1/?token=%2").arg(port()).arg(QString::fromLatin1(m_token));
}

void RemoteAccessServer::acceptConnections()
{
    while (QTcpSocket *socket = m_server.nextPendingConnection()) {
        if (!socket->peerAddress().isLoopback()) {
            socket->abort();
            socket->deleteLater();
            continue;
        }
        m_buffers.insert(socket, {});
        connect(socket, &QTcpSocket::readyRead, this, [this, socket] { readSocket(socket); });
        connect(socket, &QTcpSocket::disconnected, this, [this, socket] {
            m_buffers.remove(socket);
            socket->deleteLater();
        });
        auto *timeout = new QTimer(socket);
        timeout->setSingleShot(true);
        timeout->setInterval(10000);
        connect(timeout, &QTimer::timeout, socket, [socket] {
            if (socket && socket->state() == QAbstractSocket::ConnectedState) {
                socket->write("HTTP/1.1 408 Request Timeout\r\nConnection: close\r\nContent-Length: 0\r\n\r\n");
                socket->disconnectFromHost();
            }
        });
        timeout->start();
    }
}

void RemoteAccessServer::readSocket(QTcpSocket *socket)
{
    if (!socket || !m_buffers.contains(socket))
        return;
    QByteArray &buffer = m_buffers[socket];
    buffer += socket->readAll();
    if (buffer.size() > HeaderLimit + BodyLimit) {
        m_buffers.remove(socket);
        send(socket, 413, QByteArrayLiteral("text/plain; charset=utf-8"), "payload too large");
        return;
    }
    const qsizetype split = buffer.indexOf("\r\n\r\n");
    if (split < 0) {
        if (buffer.size() > HeaderLimit) {
            m_buffers.remove(socket);
            send(socket, 431, QByteArrayLiteral("text/plain; charset=utf-8"), "request headers too large");
        }
        return;
    }
    const qsizetype headSize = split + 4;
    if (headSize > HeaderLimit) {
        m_buffers.remove(socket);
        send(socket, 431, QByteArrayLiteral("text/plain; charset=utf-8"), "request headers too large");
        return;
    }
    const QList<QByteArray> lines = buffer.left(split).split('\n');
    if (lines.isEmpty()) {
        m_buffers.remove(socket);
        send(socket, 400, QByteArrayLiteral("text/plain; charset=utf-8"), "bad request");
        return;
    }
    const QList<QByteArray> first = trimLine(lines.first()).split(' ');
    if (first.size() != 3 || !first.at(2).startsWith("HTTP/1.")) {
        m_buffers.remove(socket);
        send(socket, 400, QByteArrayLiteral("text/plain; charset=utf-8"), "bad request");
        return;
    }
    Request request;
    request.method = first.at(0);
    request.target = first.at(1);
    for (int index = 1; index < lines.size(); ++index) {
        const QByteArray line = trimLine(lines.at(index));
        const qsizetype colon = line.indexOf(':');
        if (colon <= 0 || request.headers.contains(line.left(colon).trimmed().toLower())) {
            m_buffers.remove(socket);
            send(socket, 400, QByteArrayLiteral("text/plain; charset=utf-8"), "bad request");
            return;
        }
        request.headers.insert(line.left(colon).trimmed().toLower(), line.mid(colon + 1).trimmed());
    }
    if (request.headers.contains(QByteArrayLiteral("transfer-encoding"))) {
        m_buffers.remove(socket);
        send(socket, 400, QByteArrayLiteral("text/plain; charset=utf-8"), "bad request");
        return;
    }
    qsizetype contentLength = 0;
    if (request.headers.contains(QByteArrayLiteral("content-length"))) {
        bool ok = false;
        contentLength = request.headers.value(QByteArrayLiteral("content-length")).toLongLong(&ok);
        if (!ok || contentLength < 0 || contentLength > BodyLimit) {
            m_buffers.remove(socket);
            send(socket, 413, QByteArrayLiteral("text/plain; charset=utf-8"), "payload too large");
            return;
        }
    }
    if (buffer.size() < headSize + contentLength)
        return;
    request.body = buffer.mid(headSize, contentLength);
    m_buffers.remove(socket);
    handleRequest(socket, request);
}

bool RemoteAccessServer::tokenMatches(const QByteArray &candidate) const
{
    if (candidate.size() != m_token.size() || candidate.isEmpty())
        return false;
    unsigned char difference = 0;
    for (qsizetype index = 0; index < candidate.size(); ++index)
        difference |= static_cast<unsigned char>(candidate.at(index) ^ m_token.at(index));
    return difference == 0;
}

bool RemoteAccessServer::failuresBlocked(const QString &peer)
{
    const auto it = m_failures.find(peer);
    if (it == m_failures.cend())
        return false;
    return it.value().first >= FailureLimit && it.value().second > QDateTime::currentDateTimeUtc();
}

void RemoteAccessServer::recordFailure(const QString &peer)
{
    const QDateTime current = QDateTime::currentDateTimeUtc();
    auto it = m_failures.find(peer);
    if (it == m_failures.end() || it.value().second <= current) {
        m_failures.insert(peer, {1, current.addSecs(FailureWindowSeconds)});
        return;
    }
    ++it.value().first;
    it.value().second = current.addSecs(FailureWindowSeconds);
}

void RemoteAccessServer::pruneSessions()
{
    const QDateTime current = QDateTime::currentDateTimeUtc();
    for (auto it = m_sessions.begin(); it != m_sessions.end();) {
        if (it.value().expires <= current)
            it = m_sessions.erase(it);
        else
            ++it;
    }
}

bool RemoteAccessServer::authorized(const Request &request)
{
    pruneSessions();
    QByteArray session;
    for (const QByteArray &raw : request.headers.value(QByteArrayLiteral("cookie")).split(';')) {
        const QByteArray pair = raw.trimmed();
        if (pair.startsWith(CookieName)) {
            session = pair.mid(CookieName.size());
            break;
        }
    }
    return !session.isEmpty() && m_sessions.contains(session);
}

bool RemoteAccessServer::originAllowed(const Request &request) const
{
    const QByteArray origin = request.headers.value(QByteArrayLiteral("origin"));
    if (origin.isEmpty())
        return true;
    return origin == QByteArrayLiteral("http://127.0.0.1:") + QByteArray::number(port())
        || origin == QByteArrayLiteral("http://localhost:") + QByteArray::number(port());
}

QByteArray RemoteAccessServer::sessionCookie(const QByteArray &session) const
{
    return QByteArrayLiteral("study_session=") + session
        + QByteArrayLiteral("; Path=/; HttpOnly; SameSite=Strict; Max-Age=") + QByteArray::number(SessionSeconds);
}

QByteArray RemoteAccessServer::reason(int status)
{
    switch (status) {
    case 200: return QByteArrayLiteral("OK");
    case 303: return QByteArrayLiteral("See Other");
    case 400: return QByteArrayLiteral("Bad Request");
    case 401: return QByteArrayLiteral("Unauthorized");
    case 403: return QByteArrayLiteral("Forbidden");
    case 404: return QByteArrayLiteral("Not Found");
    case 405: return QByteArrayLiteral("Method Not Allowed");
    case 408: return QByteArrayLiteral("Request Timeout");
    case 413: return QByteArrayLiteral("Payload Too Large");
    case 415: return QByteArrayLiteral("Unsupported Media Type");
    case 429: return QByteArrayLiteral("Too Many Requests");
    case 431: return QByteArrayLiteral("Request Header Fields Too Large");
    default: return QByteArrayLiteral("Server Error");
    }
}

void RemoteAccessServer::send(QTcpSocket *socket, int status, const QByteArray &contentType, const QByteArray &body,
                              const QList<QPair<QByteArray, QByteArray>> &extra)
{
    if (!socket)
        return;
    QByteArray response = "HTTP/1.1 " + QByteArray::number(status) + ' ' + reason(status) + "\r\n";
    response += "Content-Type: " + contentType + "\r\n";
    response += "Content-Length: " + QByteArray::number(body.size()) + "\r\n";
    response += "Connection: close\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\n";
    response += "X-Frame-Options: DENY\r\nReferrer-Policy: no-referrer\r\n";
    response += "Content-Security-Policy: default-src 'self'; script-src 'self'; style-src 'self'; img-src 'self' data:; connect-src 'self'; base-uri 'none'; frame-ancestors 'none'; form-action 'self'\r\n";
    for (const auto &header : extra)
        response += header.first + ": " + header.second + "\r\n";
    response += "\r\n";
    response += body;
    socket->write(response);
    socket->disconnectFromHost();
}

void RemoteAccessServer::sendJson(QTcpSocket *socket, int status, const QVariantMap &value)
{
    send(socket, status, QByteArrayLiteral("application/json; charset=utf-8"),
         QJsonDocument(QJsonObject::fromVariantMap(value)).toJson(QJsonDocument::Compact));
}

void RemoteAccessServer::handleRequest(QTcpSocket *socket, const Request &request)
{
    if (m_token.isEmpty()) {
        send(socket, 503, QByteArrayLiteral("text/plain; charset=utf-8"), "service unavailable");
        return;
    }
    const QByteArray expectedHost = QByteArrayLiteral("127.0.0.1:") + QByteArray::number(port());
    const QByteArray alternateHost = QByteArrayLiteral("localhost:") + QByteArray::number(port());
    const QByteArray host = request.headers.value(QByteArrayLiteral("host"));
    if (host != expectedHost && host != alternateHost
        && host != QByteArrayLiteral("127.0.0.1") && host != QByteArrayLiteral("localhost")) {
        send(socket, 403, QByteArrayLiteral("text/plain; charset=utf-8"), "forbidden host");
        return;
    }
    const qsizetype question = request.target.indexOf('?');
    const QByteArray path = question < 0 ? request.target : request.target.left(question);
    const QUrlQuery query(QString::fromLatin1(request.target.mid(question + 1)));
    const bool hasToken = question >= 0 && query.hasQueryItem(QStringLiteral("token"));

    if (request.method == QByteArrayLiteral("GET") && path == QByteArrayLiteral("/")) {
        if (authorized(request)) {
            send(socket, 200, QByteArrayLiteral("text/html; charset=utf-8"), QStringLiteral(
                "<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'>"
                "<title>学习桌宠 · 本机访问</title><link rel='stylesheet' href='/app.css'></head><body><main>"
                "<h1>学习桌宠</h1><p class='muted'>仅本机回环服务。远程使用请通过加密隧道。</p>"
                "<section><h2>今日计划</h2><div id='plan'></div><form id='taskForm'>"
                "<label>类型<select id='taskKind'><option value='task'>待办</option><option value='goal'>目标</option>"
                "<option value='class'>课程</option></select></label><label>内容<input id='taskTitle' maxlength='160' required></label>"
                "<label>日期<input id='taskDate' type='date' required></label><label>时间<input id='taskTime' type='time'></label>"
                "<button type='submit'>添加计划</button></form><p id='notice' class='muted'></p></section>"
                "<section><h2>今日复习进度</h2><div id='review'></div></section></main><script src='/app.js'></script></body></html>").toUtf8());
            return;
        }
        const QString peer = socket->peerAddress().toString();
        if (failuresBlocked(peer)) {
            send(socket, 429, QByteArrayLiteral("text/plain; charset=utf-8"), "too many attempts",
                 {{QByteArrayLiteral("Retry-After"), QByteArray::number(FailureWindowSeconds)}});
            return;
        }
        const QByteArray candidate = query.queryItemValue(QStringLiteral("token")).toLatin1();
        if (!hasToken || !tokenMatches(candidate)) {
            recordFailure(peer);
            send(socket, 401, QByteArrayLiteral("text/plain; charset=utf-8"), "authentication required");
            return;
        }
        m_failures.remove(peer);
        const QByteArray session = randomSecret();
        m_sessions.insert(session, {QDateTime::currentDateTimeUtc().addSecs(SessionSeconds)});
        send(socket, 303, QByteArrayLiteral("text/plain; charset=utf-8"), {},
             {{QByteArrayLiteral("Location"), QByteArrayLiteral("/")},
              {QByteArrayLiteral("Set-Cookie"), sessionCookie(session)}});
        return;
    }

    if (!authorized(request)) {
        send(socket, 401, QByteArrayLiteral("application/json; charset=utf-8"),
             QByteArrayLiteral("{\"ok\":false,\"error\":\"authentication required\"}"));
        return;
    }
    if (request.method == QByteArrayLiteral("GET") && path == QByteArrayLiteral("/app.css")) {
        send(socket, 200, QByteArrayLiteral("text/css; charset=utf-8"), mobileStyle().toUtf8());
        return;
    }
    if (request.method == QByteArrayLiteral("GET") && path == QByteArrayLiteral("/app.js")) {
        send(socket, 200, QByteArrayLiteral("text/javascript; charset=utf-8"), mobileScript().toUtf8());
        return;
    }
    if (request.method == QByteArrayLiteral("GET") && path == QByteArrayLiteral("/api/state")) {
        sendJson(socket, 200, m_stateProvider ? m_stateProvider() : QVariantMap{});
        return;
    }
    if (request.method == QByteArrayLiteral("POST") && path == QByteArrayLiteral("/api/task")) {
        if (!originAllowed(request) || request.headers.value(QByteArrayLiteral("x-study-companion")) != QByteArrayLiteral("1")) {
            sendJson(socket, 403, {{QStringLiteral("ok"), false}, {QStringLiteral("error"), QStringLiteral("request rejected")}});
            return;
        }
        if (!request.headers.value(QByteArrayLiteral("content-type")).startsWith(QByteArrayLiteral("application/json"))) {
            sendJson(socket, 415, {{QStringLiteral("ok"), false}, {QStringLiteral("error"), QStringLiteral("JSON required")}});
            return;
        }
        QJsonParseError parseError;
        const auto document = QJsonDocument::fromJson(request.body, &parseError);
        const auto input = document.object();
        const QDate date = QDate::fromString(input.value(QStringLiteral("date")).toString(), Qt::ISODate);
        const QString kind = input.value(QStringLiteral("kind")).toString();
        const QString title = input.value(QStringLiteral("title")).toString().simplified();
        const QString time = input.value(QStringLiteral("time")).toString();
        if (parseError.error != QJsonParseError::NoError || !document.isObject()
            || (kind != QStringLiteral("task") && kind != QStringLiteral("goal") && kind != QStringLiteral("class"))
            || title.isEmpty() || title.size() > 160 || !date.isValid()
            || (!time.isEmpty() && !QTime::fromString(time, QStringLiteral("HH:mm")).isValid())) {
            sendJson(socket, 400, {{QStringLiteral("ok"), false}, {QStringLiteral("error"), QStringLiteral("invalid task")}});
            return;
        }
        QString error;
        if (!m_taskHandler || !m_taskHandler(input.toVariantMap(), error)) {
            sendJson(socket, 500, {{QStringLiteral("ok"), false},
                {QStringLiteral("error"), error.isEmpty() ? QStringLiteral("save failed") : error}});
            return;
        }
        sendJson(socket, 200, {{QStringLiteral("ok"), true}});
        return;
    }
    sendJson(socket, 404, {{QStringLiteral("ok"), false}, {QStringLiteral("error"), QStringLiteral("not found")}});
}
