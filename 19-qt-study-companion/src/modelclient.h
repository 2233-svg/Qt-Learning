#pragma once

#include <QJsonArray>
#include <QJsonObject>
#include <QNetworkAccessManager>
#include <QObject>
#include <QPointer>
#include <QStringList>
#include <QTimer>
#include <QUrl>

class ModelClient final : public QObject
{
    Q_OBJECT

public:
    explicit ModelClient(QObject *parent = nullptr);

    static QUrl endpointFor(const QString &baseUrl);
    static bool isLocalEndpoint(const QUrl &url);
    static bool canSendKeyTo(const QUrl &url);
    bool busy() const;
    bool operationBusy() const;
    void send(const QUrl &endpoint, const QString &model, const QString &apiKey,
              const QJsonArray &messages, const QString &reasoningEffort = QString(),
              int maxOutputTokens = 0, bool acceptBudgetTruncation = false);
    void testConnection(const QUrl &endpoint, const QString &model, const QString &apiKey);
    void fetchModels(const QUrl &baseUrl, const QString &apiKey);
    void cancel();

signals:
    void publicOutput(const QString &delta);
    void reasoningOutput(const QString &delta);
    void tokenUsageReceived(int inputTokens, int outputTokens, int totalTokens);
    void succeeded(const QString &text);
    void failed(const QString &reason, bool canceled = false);
    void connectionTestFinished(const QString &result, bool succeeded);
    void modelsFetched(const QStringList &models, const QString &error);
    void operationChanged();
    void busyChanged();

private:
    enum class StreamState { Reading, Completed, Incomplete, Failed };
    void readResponseEvents(bool responses);
    void readResponseEvent(bool responses);
    void appendOutput(const QString &content, const QString &reasoning);
    void abort(const QString &reason, bool canceled = false);
    void finish(QNetworkReply *reply, const QString &apiKey, const QString &reasoningEffort);

    QNetworkAccessManager m_manager;
    QPointer<QNetworkReply> m_reply;
    QPointer<QNetworkReply> m_probeReply;
    QTimer m_deadline;
    QTimer m_probeDeadline;
    QByteArray m_response;
    QByteArray m_eventData;
    QJsonObject m_streamResult;
    QJsonObject m_streamUsage;
    QString m_streamText;
    QString m_streamReasoning;
    qsizetype m_eventOffset = 0;
    qsizetype m_eventScanOffset = 0;
    qsizetype m_publicChars = 0;
    qsizetype m_reasoningChars = 0;
    StreamState m_streamState = StreamState::Reading;
    bool m_sawEventData = false;
    bool m_afterEventCr = false;
    bool m_fetchingModels = false;
    bool m_acceptBudgetTruncation = false;
};
