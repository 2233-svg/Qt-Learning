#include "appdiagnostics.h"

#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QJsonDocument>
#include <QJsonObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QRegularExpression>
#include <QSaveFile>
#include <QVersionNumber>

#include <algorithm>
#include <utility>

#ifndef STUDY_COMPANION_VERSION
#define STUDY_COMPANION_VERSION "0.1.0"
#endif

namespace
{
constexpr int MaxMessageChars = 600;
constexpr int MaxReleaseBytes = 512 * 1024;
constexpr int UpdateTimeoutMs = 12000;
const char *DefaultReleaseEndpoint = "https://api.github.com/repos/2233-svg/Qt-Learning/releases/latest";

QString normalisedVersion(QString text)
{
    text = text.trimmed();
    if (text.startsWith(u'v', Qt::CaseInsensitive))
        text.remove(0, 1);
    return text;
}

QString timestamp(const QDateTime &time)
{
    return time.isValid() ? time.toUTC().toString(Qt::ISODate) : QDateTime::currentDateTimeUtc().toString(Qt::ISODate);
}
}

DiagnosticLog::DiagnosticLog(QString directory, int maximumEntries)
    : m_directory(std::move(directory)), m_maximumEntries(qBound(20, maximumEntries, 5000))
{
}

QString DiagnosticLog::sessionFile() const
{
    return QDir(m_directory).filePath(QStringLiteral("diagnostics/session.json"));
}

QString DiagnosticLog::eventFile() const
{
    return QDir(m_directory).filePath(QStringLiteral("diagnostics/events.jsonl"));
}

QString DiagnosticLog::redact(const QString &text, const QString &secret)
{
    QString clean = text;
    if (!secret.isEmpty() && secret.size() >= 6)
        clean.replace(secret, QStringLiteral("[已隐藏凭据]"));
    static const QRegularExpression tokenShape(QStringLiteral(
        R"((sk-|ghp_|github_pat_|xox[baprs]-)[A-Za-z0-9_-]{8,})"));
    clean.replace(tokenShape, QStringLiteral("[已隐藏凭据]"));
    static const QRegularExpression labelled(
        QStringLiteral(R"(((?:bearer\s+|api[_-]?key\s*[=:]\s*|token\s*[=:]\s*|密码\s*[=:]\s*))([^\s,;\"\x27]+))"),
        QRegularExpression::CaseInsensitiveOption);
    clean.replace(labelled, QStringLiteral("\\1[已隐藏]"));
    return clean;
}

void DiagnosticLog::record(const QString &level, const QString &category, const QString &message,
                           const QDateTime &time)
{
    QString clean = redact(message).simplified();
    if (clean.size() > MaxMessageChars)
        clean = clean.left(MaxMessageChars) + QStringLiteral("…");
    const QVariantMap entry{{QStringLiteral("time"), timestamp(time)},
                            {QStringLiteral("level"), level},
                            {QStringLiteral("category"), category},
                            {QStringLiteral("message"), clean}};
    m_entries.append(entry);
    while (m_entries.size() > m_maximumEntries)
        m_entries.removeFirst();
    persist();
}

QStringList DiagnosticLog::lines() const
{
    QStringList result;
    for (const auto &value : m_entries) {
        const auto entry = value.toMap();
        const auto time = QDateTime::fromString(entry.value(QStringLiteral("time")).toString(), Qt::ISODate);
        result.append(QStringLiteral("%1 [%2] %3: %4")
            .arg(time.isValid() ? time.toLocalTime().toString(QStringLiteral("MM-dd HH:mm:ss")) : QStringLiteral("--"),
                 entry.value(QStringLiteral("level")).toString(),
                 entry.value(QStringLiteral("category")).toString(),
                 entry.value(QStringLiteral("message")).toString()));
    }
    return result;
}

bool DiagnosticLog::persist() const
{
    const QString file = eventFile();
    if (!QDir().mkpath(QFileInfo(file).absolutePath()))
        return false;
    QSaveFile output(file);
    if (!output.open(QIODevice::WriteOnly | QIODevice::Truncate))
        return false;
    for (const auto &value : m_entries) {
        const auto entry = value.toMap();
        output.write(QJsonDocument(QJsonObject{{QStringLiteral("time"), entry.value(QStringLiteral("time")).toString()},
                                               {QStringLiteral("level"), entry.value(QStringLiteral("level")).toString()},
                                               {QStringLiteral("category"), entry.value(QStringLiteral("category")).toString()},
                                               {QStringLiteral("message"), entry.value(QStringLiteral("message")).toString()}})
            .toJson(QJsonDocument::Compact));
        output.write("\n");
    }
    return output.commit();
}

bool DiagnosticLog::load()
{
    QFile input(eventFile());
    if (!input.open(QIODevice::ReadOnly))
        return false;
    QVariantList loaded;
    while (!input.atEnd() && loaded.size() < m_maximumEntries) {
        const auto line = input.readLine().trimmed();
        if (line.isEmpty())
            continue;
        const auto document = QJsonDocument::fromJson(line);
        if (!document.isObject())
            continue;
        const auto object = document.object();
        const auto message = object.value(QStringLiteral("message")).toString();
        if (message.isEmpty())
            continue;
        loaded.append(QVariantMap{{QStringLiteral("time"), object.value(QStringLiteral("time")).toString()},
                                  {QStringLiteral("level"), object.value(QStringLiteral("level")).toString()},
                                  {QStringLiteral("category"), object.value(QStringLiteral("category")).toString()},
                                  {QStringLiteral("message"), message.left(MaxMessageChars)}});
    }
    m_entries = loaded;
    while (m_entries.size() > m_maximumEntries)
        m_entries.removeFirst();
    return true;
}

void DiagnosticLog::clear()
{
    m_entries.clear();
    persist();
}

void DiagnosticLog::beginSession(const QDateTime &now)
{
    QFile input(sessionFile());
    if (input.open(QIODevice::ReadOnly)) {
        const auto object = QJsonDocument::fromJson(input.readAll()).object();
        const auto started = QDateTime::fromString(object.value(QStringLiteral("startedAt")).toString(), Qt::ISODate);
        // An existing marker without "clean": true means the previous process ended
        // without running its shutdown path (crash, power loss or forced kill).
        if (!object.isEmpty() && !object.value(QStringLiteral("clean")).toBool()) {
            m_previousUnclean = true;
            m_previousStarted = started;
        }
    }
    m_sessionStarted = now;
    const auto file = sessionFile();
    if (QDir().mkpath(QFileInfo(file).absolutePath())) {
        QSaveFile output(file);
        if (output.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
            output.write(QJsonDocument(QJsonObject{{QStringLiteral("startedAt"), timestamp(now)},
                                                   {QStringLiteral("clean"), false},
                                                   {QStringLiteral("pid"), QCoreApplication::applicationPid()}})
                .toJson(QJsonDocument::Compact));
            output.commit();
        }
    }
}

void DiagnosticLog::endSession()
{
    const auto file = sessionFile();
    if (!QDir().mkpath(QFileInfo(file).absolutePath()))
        return;
    QSaveFile output(file);
    if (!output.open(QIODevice::WriteOnly | QIODevice::Truncate))
        return;
    output.write(QJsonDocument(QJsonObject{{QStringLiteral("startedAt"), timestamp(m_sessionStarted)},
                                           {QStringLiteral("clean"), true},
                                           {QStringLiteral("pid"), QCoreApplication::applicationPid()}})
        .toJson(QJsonDocument::Compact));
    output.commit();
}

QString DiagnosticLog::version()
{
    return QString::fromLatin1(STUDY_COMPANION_VERSION);
}

QVariantMap DiagnosticLog::parseRelease(const QByteArray &json, const QString &currentVersion)
{
    QVariantMap result{{QStringLiteral("ok"), false}, {QStringLiteral("newer"), false}};
    const auto document = QJsonDocument::fromJson(json);
    if (!document.isObject()) {
        result.insert(QStringLiteral("error"), QStringLiteral("更新服务返回了无法识别的内容。"));
        return result;
    }
    const auto object = document.object();
    const auto version = normalisedVersion(object.value(QStringLiteral("tag_name")).toString());
    if (version.isEmpty()) {
        result.insert(QStringLiteral("error"), QStringLiteral("更新服务没有提供版本号。"));
        return result;
    }
    const auto candidate = QVersionNumber::fromString(version);
    const auto current = QVersionNumber::fromString(normalisedVersion(currentVersion));
    result.insert(QStringLiteral("ok"), true);
    result.insert(QStringLiteral("version"), version);
    result.insert(QStringLiteral("url"), object.value(QStringLiteral("html_url")).toString());
    result.insert(QStringLiteral("notes"), object.value(QStringLiteral("body")).toString().trimmed().left(2000));
    result.insert(QStringLiteral("publishedAt"), object.value(QStringLiteral("published_at")).toString());
    result.insert(QStringLiteral("newer"), candidate.isNull() || current.isNull() ? version != normalisedVersion(currentVersion)
                                                                                  : QVersionNumber::compare(candidate, current) > 0);
    return result;
}

UpdateChecker::UpdateChecker(QObject *parent)
    : QObject(parent), m_network(new QNetworkAccessManager(this)), m_endpoint(QString::fromLatin1(DefaultReleaseEndpoint))
{
    m_deadline.setSingleShot(true);
    m_deadline.setInterval(UpdateTimeoutMs);
    connect(&m_deadline, &QTimer::timeout, this, [this] {
        if (m_reply)
            m_reply->abort();
    });
}

void UpdateChecker::setEndpoint(const QUrl &url)
{
    m_endpoint = url;
}

void UpdateChecker::cancel()
{
    if (!m_reply)
        return;
    auto *reply = m_reply.data();
    m_reply.clear();
    m_deadline.stop();
    disconnect(reply, nullptr, this, nullptr);
    reply->abort();
    reply->deleteLater();
    emit finished(QVariantMap{{QStringLiteral("ok"), false}, {QStringLiteral("newer"), false},
                              {QStringLiteral("cancelled"), true},
                              {QStringLiteral("error"), QStringLiteral("已取消检查更新。")}});
}

void UpdateChecker::check(const QString &currentVersion)
{
    if (m_reply)
        return;
    QNetworkRequest request(m_endpoint);
    request.setRawHeader("Accept", "application/vnd.github+json");
    request.setRawHeader("User-Agent", "StudyCompanion-UpdateCheck");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::NoLessSafeRedirectPolicy);
    auto *reply = m_network->get(request);
    m_reply = reply;
    m_deadline.start();
    connect(reply, &QNetworkReply::downloadProgress, this, [reply](qint64 received, qint64) {
        if (received > MaxReleaseBytes)
            reply->abort();
    });
    connect(reply, &QNetworkReply::finished, this, [this, reply, currentVersion] {
        if (m_reply != reply)
            return;
        m_reply.clear();
        m_deadline.stop();
        const auto body = reply->readAll();
        const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        const auto networkError = reply->error();
        const auto networkErrorText = reply->errorString();
        reply->deleteLater();
        if (networkError != QNetworkReply::NoError || status < 200 || status >= 300 || body.size() > MaxReleaseBytes) {
            emit finished(QVariantMap{{QStringLiteral("ok"), false}, {QStringLiteral("newer"), false},
                {QStringLiteral("error"), networkError == QNetworkReply::NoError
                    ? QStringLiteral("更新服务返回 HTTP %1。").arg(status)
                    : QStringLiteral("无法连接更新服务：%1").arg(networkErrorText)}});
            return;
        }
        emit finished(DiagnosticLog::parseRelease(body, currentVersion));
    });
}
