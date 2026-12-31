#pragma once

#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QSaveFile>
#include <QStandardPaths>

namespace ProjectData
{
inline QString projectDirectory()
{
    QDir directory(QCoreApplication::applicationDirPath());
    for (int depth = 0; depth <= 9; ++depth) {
        if (QFileInfo(directory.filePath(QStringLiteral("CMakeLists.txt"))).isFile()
            && QFileInfo(directory.filePath(QStringLiteral("src/studycompanion.cpp"))).isFile())
            return directory.absolutePath();
        if (!directory.cdUp())
            break;
    }
    return {};
}

inline QString persistentDataDirectory()
{
    const QString project = projectDirectory();
    if (!project.isEmpty())
        return QDir(project).filePath(QStringLiteral("data"));
    return QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation);
}

inline QString settingsFile()
{
    return QDir(persistentDataDirectory()).filePath(QStringLiteral("studycompanion.ini"));
}

inline bool copyFileAtomically(const QString &source, const QString &destination)
{
    QFile input(source);
    QSaveFile output(destination);
    if (!input.open(QIODevice::ReadOnly) || !output.open(QIODevice::WriteOnly))
        return false;
    while (!input.atEnd()) {
        const auto chunk = input.read(256 * 1024);
        if (chunk.isEmpty() || output.write(chunk) != chunk.size())
            return false;
    }
    return input.error() == QFileDevice::NoError && output.commit();
}
}
