#pragma once

#include <QJsonObject>
#include <QObject>
#include <QPointer>
#include <QUrl>

#include <functional>

class QNetworkAccessManager;
class QNetworkReply;

class DailyToolClient final : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool busy READ busy NOTIFY busyChanged)
    Q_PROPERTY(QString activity READ activity NOTIFY busyChanged)

public:
    struct Endpoints {
        QUrl geocodingSearch;
        QUrl weatherForecast;
        QUrl wikipediaSearch;
    };

    explicit DailyToolClient(QObject *parent = nullptr);
    explicit DailyToolClient(const Endpoints &endpoints, QObject *parent = nullptr);
    ~DailyToolClient() override;

    bool queryWeather(const QString &place);
    bool querySearch(const QString &keywords);
    void cancel();

    bool busy() const { return m_busy; }
    QString activity() const { return m_activity; }

    static QUrl withQuery(const QUrl &base, const QList<QPair<QString, QString>> &parameters);
    static QString weatherAnswer(const QJsonObject &location, const QJsonObject &forecast);
    static QString searchAnswer(const QJsonObject &response);

signals:
    void succeeded(const QString &answer);
    void failed(const QString &reason);
    void canceled();
    void busyChanged();

private:
    using Completed = std::function<void(const QJsonObject &)>;

    bool begin(const QString &activity);
    void requestJson(const QUrl &url, const Completed &completed);
    void finishSuccess(const QString &answer);
    void finishFailure(const QString &reason);

    QNetworkAccessManager *m_network = nullptr;
    Endpoints m_endpoints;
    QPointer<QNetworkReply> m_reply;
    QString m_activity;
    quint64 m_generation = 0;
    bool m_busy = false;
};
