#include "agentsession.h"

#include <QDirIterator>
#include <QFile>
#include <QFileInfo>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRegularExpression>
#include <QSaveFile>

namespace
{
QString statePath(const QString &workspace)
{
    return QDir(workspace).filePath(QStringLiteral("data/agent-session.json"));
}

QString sessionDirectory(const QString &workspace)
{
    return QDir(workspace).filePath(QStringLiteral("data/agent-sessions"));
}

QString codexHome()
{
    const QString configured = qEnvironmentVariable("CODEX_HOME");
    return configured.isEmpty() ? QDir::home().filePath(QStringLiteral(".codex"))
                                : QFileInfo(configured).absoluteFilePath();
}

bool validThread(const QString &threadId)
{
    static const QRegularExpression pattern(QStringLiteral(R"(^[A-Za-z0-9][A-Za-z0-9._:-]{3,199}$)"));
    return pattern.match(threadId).hasMatch();
}

QString rolloutPath(const QString &root, const QString &threadId)
{
    if (!validThread(threadId))
        return {};
    const QString match = QStringLiteral("rollout-*-%1.jsonl").arg(threadId);
    for (const QString &directory : {QStringLiteral("sessions"), QStringLiteral("archived_sessions")}) {
        QDirIterator files(QDir(root).filePath(directory), {match}, QDir::Files | QDir::NoSymLinks,
                           QDirIterator::Subdirectories);
        if (files.hasNext())
            return files.next();
    }
    return {};
}

bool copyRollout(const QString &source, const QString &destination)
{
    QFile input(source);
    if (!input.open(QIODevice::ReadOnly))
        return false;
    QFile existing(destination);
    if (existing.exists()) {
        if (!existing.open(QIODevice::ReadOnly))
            return false;
        qint64 commonSize = qMin(input.size(), existing.size());
        while (commonSize > 0) {
            const qint64 length = qMin(commonSize, qint64(256 * 1024));
            const auto current = input.read(length);
            if (current.size() != length || current != existing.read(length))
                return false;
            commonSize -= length;
        }
        if (input.size() <= existing.size())
            return true;
        existing.close();
        if (!input.seek(0))
            return false;
    }
    if (!QDir().mkpath(QFileInfo(destination).absolutePath()))
        return false;
    QSaveFile output(destination);
    if (!output.open(QIODevice::WriteOnly))
        return false;
    while (!input.atEnd()) {
        const auto data = input.read(256 * 1024);
        if (data.isEmpty() || output.write(data) != data.size())
            return false;
    }
    return output.commit();
}

bool synchronizeRollout(const QString &sourceRoot, const QString &destinationRoot, const QString &threadId)
{
    const QString source = rolloutPath(sourceRoot, threadId);
    const QString existing = rolloutPath(destinationRoot, threadId);
    if (source.isEmpty())
        return !existing.isEmpty();
    const QString destination = existing.isEmpty()
        ? QDir(destinationRoot).filePath(QDir(sourceRoot).relativeFilePath(source)) : existing;
    return copyRollout(source, destination);
}
}

QString AgentSession::lastThread(const QString &workspace)
{
    if (workspace.isEmpty())
        return {};
    QFile file(statePath(workspace));
    if (!file.open(QIODevice::ReadOnly) || file.size() > 1024)
        return {};
    const auto object = QJsonDocument::fromJson(file.readAll()).object();
    const QString id = object.value(QStringLiteral("threadId")).toString();
    return validThread(id) ? id : QString();
}

bool AgentSession::save(const QString &workspace, const QString &threadId, const QString &sessionHome)
{
    if (workspace.isEmpty() || !synchronizeRollout(sessionHome.isEmpty() ? codexHome() : sessionHome,
                                                  sessionDirectory(workspace), threadId))
        return false;
    const auto data = QJsonDocument(QJsonObject{{QStringLiteral("threadId"), threadId}}).toJson();
    QSaveFile state(statePath(workspace));
    return state.open(QIODevice::WriteOnly) && state.write(data) == data.size() && state.commit();
}

bool AgentSession::prepareResume(const QString &workspace, const QString &threadId, const QString &sessionHome)
{
    return !workspace.isEmpty() && synchronizeRollout(sessionDirectory(workspace), sessionHome.isEmpty() ? codexHome() : sessionHome, threadId);
}

bool AgentSession::clear(const QString &workspace)
{
    if (workspace.isEmpty())
        return true;
    QFile state(statePath(workspace));
    return !state.exists() || state.remove();
}
