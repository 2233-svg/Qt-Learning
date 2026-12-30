#pragma once

#include <QElapsedTimer>
#include <QJsonArray>
#include <QNetworkAccessManager>
#include <QProcess>
#include <QVector>

#include <functional>

class LocalEmbeddings final : public QObject
{
public:
    using Vectors = QList<QVector<float>>;
    using Completion = std::function<void(Vectors)>;

    LocalEmbeddings();
    ~LocalEmbeddings() override;
    static bool available();
    void submit(const QJsonArray &texts, bool query, Completion completed);

private:
    struct Job { QJsonArray texts; bool query; Completion completed; };
    void checkReady();
    void submitNext();
    void fail();
    QNetworkAccessManager m_network;
    QProcess m_process;
    QList<Job> m_waiting;
    QElapsedTimer m_startTime;
    QElapsedTimer m_lastFailure;
    QByteArray m_accessToken;
    quint16 m_port = 0;
    bool m_ready = false;
    bool m_sending = false;
    bool m_stopping = false;
};
