#pragma once

#include <QDateTime>
#include <QObject>
#include <QPointer>
#include <QString>
#include <QStringList>
#include <QTimer>
#include <QUrl>
#include <QVariantList>
#include <QVariantMap>

class QNetworkAccessManager;
class QNetworkReply;

// Rolling local diagnostic log. Entries live in <data>/diagnostics/events.jsonl
// and are capped, so the file cannot grow without bound. Callers hand over
// human readable messages; known credential shapes are redacted before the
// entry is stored or shown.
class DiagnosticLog
{
public:
    explicit DiagnosticLog(QString directory, int maximumEntries = 400);

    QString directory() const { return m_directory; }
    void record(const QString &level, const QString &category, const QString &message,
                const QDateTime &time = QDateTime::currentDateTimeUtc());
    QVariantList entries() const { return m_entries; }
    QStringList lines() const;
    bool persist() const;
    bool load();
    void clear();

    // Session markers detect whether the previous run ended unexpectedly.
    void beginSession(const QDateTime &now = QDateTime::currentDateTimeUtc());
    void endSession();
    bool previousSessionUnclean() const { return m_previousUnclean; }
    QDateTime previousSessionStarted() const { return m_previousStarted; }

    static QString redact(const QString &text, const QString &secret = {});
    static QString version();
    // Turns the JSON body of a release endpoint into a display result:
    // {ok, error, version, newer, url, notes, publishedAt}.
    static QVariantMap parseRelease(const QByteArray &json, const QString &currentVersion);

private:
    QString sessionFile() const;
    QString eventFile() const;

    QString m_directory;
    int m_maximumEntries;
    QVariantList m_entries;
    bool m_previousUnclean = false;
    QDateTime m_previousStarted;
    QDateTime m_sessionStarted;
};

// Asks a release endpoint (GitHub releases API by default) for the newest
// version. It only reports; downloading or installing stays with the browser.
class UpdateChecker : public QObject
{
    Q_OBJECT

public:
    explicit UpdateChecker(QObject *parent = nullptr);
    QUrl endpoint() const { return m_endpoint; }
    void setEndpoint(const QUrl &url);
    bool busy() const { return !m_reply.isNull(); }
    void check(const QString &currentVersion);
    void cancel();

signals:
    void finished(const QVariantMap &result);

private:
    QNetworkAccessManager *m_network;
    QPointer<QNetworkReply> m_reply;
    QTimer m_deadline;
    QUrl m_endpoint;
};
