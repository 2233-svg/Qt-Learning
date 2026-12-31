#pragma once

#include <QCoreApplication>
#include <QDir>
#include <QElapsedTimer>
#include <QFile>
#include <QFileInfo>
#include <QJsonDocument>
#include <QJsonObject>
#include <QProcess>
#include <QThread>

namespace DocumentAi
{
inline bool prepared(const QDir &runtime)
{
    QFile marker(runtime.filePath(QStringLiteral(".prepared")));
    return marker.open(QIODevice::ReadOnly) && marker.read(64).trimmed() == "document-ai-v2"
        && QFileInfo(runtime.filePath(QStringLiteral("python.exe"))).isFile()
        && QFileInfo(runtime.filePath(QStringLiteral("document_ai.py"))).isFile();
}

inline QDir runtimeDirectory()
{
    QDir executable(QCoreApplication::applicationDirPath());
    const QDir adjacent(executable.filePath(QStringLiteral("document-ai-runtime")));
    if (prepared(adjacent) || !executable.cdUp())
        return adjacent;
    // Visual Studio puts executables in a configuration subdirectory. Share the
    // build's inference runtime between configurations to avoid duplicating models.
    const QDir build(executable.filePath(QStringLiteral("document-ai-runtime")));
    return prepared(build) ? build : adjacent;
}

inline bool available() { return prepared(runtimeDirectory()); }

inline QJsonObject run(const QString &mode, const QJsonObject &request, qsizetype limit, int timeout)
{
    if (QThread::currentThread()->isInterruptionRequested())
        return {};
    const auto runtime = runtimeDirectory();
    if (!prepared(runtime))
        return {};
    QProcess process;
    process.setWorkingDirectory(runtime.absolutePath());
    process.setStandardErrorFile(QProcess::nullDevice());
    process.start(runtime.filePath(QStringLiteral("python.exe")),
                  {runtime.filePath(QStringLiteral("document_ai.py")), mode});
    if (!process.waitForStarted(3000))
        return {};
    process.write(QJsonDocument(request).toJson(QJsonDocument::Compact) + '\n');
    process.closeWriteChannel();
    QElapsedTimer clock;
    clock.start();
    QByteArray output;
    do {
        process.waitForReadyRead(50);
        output += process.readAllStandardOutput();
        if (output.size() > limit || clock.elapsed() > timeout || QThread::currentThread()->isInterruptionRequested()) {
            process.kill();
            process.waitForFinished(2000);
            return {};
        }
    } while (process.state() != QProcess::NotRunning);
    if (process.exitStatus() != QProcess::NormalExit || process.exitCode() != 0)
        return {};
    return QJsonDocument::fromJson(output).object();
}
}
