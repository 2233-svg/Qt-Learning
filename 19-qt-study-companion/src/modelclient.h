#pragma once

#include <QJsonArray>
#include <QJsonObject>
#include <QNetworkAccessManager>
#include <QObject>
#include <QPointer>
#include <QTimer>
#include <QUrl>

class ModelClient final : public QObject
{
    Q_OBJECT

public:
    explicit ModelClient(QObject *parent = nullptr);

    static QUrl endpointFor(const QString &baseUrl);
    static bool canSendKeyTo(const QUrl &url);
    bool busy() const;
    void send(const QUrl &endpoint, const QString &model, const QString &apiKey,
              const QJsonArray &messages);
    void cancel();

signals:
    void publicOutput(const QString &delta);
    void tokenUsageReceived(int inputTokens, int outputTokens, int totalTokens);
    void succeeded(const QString &text);
    void failed(const QString &reason, bool canceled = false);
    void busyChanged();

private:
    void readResponseEvents();
    void abort(const QString &reason, bool canceled = false);
    void finish(QNetworkReply *reply, const QString &apiKey);

    QNetworkAccessManager m_manager;
    QPointer<QNetworkReply> m_reply;
    QTimer m_deadline;
    QByteArray m_response;
    QByteArray m_eventData;
    QJsonObject m_streamResult;
    qsizetype m_eventOffset = 0;
    qsizetype m_publicChars = 0;
};
