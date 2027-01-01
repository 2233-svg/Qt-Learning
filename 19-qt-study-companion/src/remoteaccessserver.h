#pragma once

#include <QDateTime>
#include <QHash>
#include <QObject>
#include <QPointer>
#include <QTcpServer>
#include <QVariantMap>
#include <functional>

class QTcpSocket;

// Loopback-only web companion for tasks and due reviews. It intentionally has
// no TLS listener and never binds a LAN address; remote devices must reach the
// loopback port through an encrypted tunnel (for example SSH or Tailscale).
class RemoteAccessServer final : public QObject
{
    Q_OBJECT

public:
    explicit RemoteAccessServer(QObject *parent = nullptr);
    ~RemoteAccessServer() override;

    bool listen(quint16 port = 0);
    void stop();
    bool listening() const { return m_server.isListening(); }
    quint16 port() const { return m_server.serverPort(); }
    QString url() const;
    QString errorString() const { return m_server.errorString(); }
    QByteArray token() const { return m_token; }

    void setStateProvider(std::function<QVariantMap()> provider) { m_stateProvider = std::move(provider); }
    void setTaskHandler(std::function<bool(const QVariantMap &, QString &)> handler) { m_taskHandler = std::move(handler); }

private:
    struct Session { QDateTime expires; };
    struct Request {
        QByteArray method;
        QByteArray target;
        QHash<QByteArray, QByteArray> headers;
        QByteArray body;
    };
    void acceptConnections();
    void readSocket(QTcpSocket *socket);
    void handleRequest(QTcpSocket *socket, const Request &request);
    void send(QTcpSocket *socket, int status, const QByteArray &contentType, const QByteArray &body,
              const QList<QPair<QByteArray, QByteArray>> &extra = {});
    void sendJson(QTcpSocket *socket, int status, const QVariantMap &value);
    QByteArray sessionCookie(const QByteArray &session) const;
    bool authorized(const Request &request);
    bool originAllowed(const Request &request) const;
    bool tokenMatches(const QByteArray &candidate) const;
    bool failuresBlocked(const QString &peer);
    void recordFailure(const QString &peer);
    void pruneSessions();
    static QByteArray reason(int status);

    QTcpServer m_server;
    QPointer<QTcpSocket> m_reading;
    QHash<QTcpSocket *, QByteArray> m_buffers;
    QHash<QByteArray, Session> m_sessions;
    QHash<QString, QPair<int, QDateTime>> m_failures;
    QByteArray m_token;
    std::function<QVariantMap()> m_stateProvider;
    std::function<bool(const QVariantMap &, QString &)> m_taskHandler;
};
