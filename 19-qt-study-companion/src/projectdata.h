#pragma once

#include <QCoreApplication>
#include <QDir>
#include <QFileInfo>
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
}
