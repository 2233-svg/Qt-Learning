#pragma once

#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QRegularExpression>
#include <QSet>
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

inline QString baseDataDirectory()
{
    const QString project = projectDirectory();
    if (!project.isEmpty())
        return QDir(project).filePath(QStringLiteral("data"));
    return QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation);
}

inline bool validProfileId(const QString &id)
{
    static const QRegularExpression format(QStringLiteral("^[A-Za-z0-9][A-Za-z0-9_-]{0,31}$"));
    if (!format.match(id).hasMatch())
        return false;
    static const QSet<QString> reserved{QStringLiteral("con"), QStringLiteral("prn"), QStringLiteral("aux"),
        QStringLiteral("nul"), QStringLiteral("com1"), QStringLiteral("com2"), QStringLiteral("com3"),
        QStringLiteral("com4"), QStringLiteral("com5"), QStringLiteral("com6"), QStringLiteral("com7"),
        QStringLiteral("com8"), QStringLiteral("com9"), QStringLiteral("lpt1"), QStringLiteral("lpt2"),
        QStringLiteral("lpt3"), QStringLiteral("lpt4"), QStringLiteral("lpt5"), QStringLiteral("lpt6"),
        QStringLiteral("lpt7"), QStringLiteral("lpt8"), QStringLiteral("lpt9")};
    return !reserved.contains(id.toLower());
}

inline QString profileDataDirectory(const QString &root, const QString &profile)
{
    const QString safe = validProfileId(profile) && profile != QStringLiteral("default") ? profile
                                                                                      : QStringLiteral("default");
    return safe == QStringLiteral("default") ? root : QDir(root).filePath(QStringLiteral("profiles/") + safe);
}

inline QString lastProfile(const QString &root)
{
    QFile marker(QDir(root).filePath(QStringLiteral(".active-profile")));
    if (!marker.open(QIODevice::ReadOnly))
        return QStringLiteral("default");
    const QString id = QString::fromUtf8(marker.read(64)).trimmed();
    return validProfileId(id) ? id : QStringLiteral("default");
}

inline QString activeProfile()
{
    const QString requested = qEnvironmentVariable("STUDY_COMPANION_PROFILE").trimmed();
    if (validProfileId(requested))
        return requested;
    return lastProfile(baseDataDirectory());
}

inline QString persistentDataDirectory()
{
    const QString root = baseDataDirectory();
    if (root.isEmpty())
        return {};
    return profileDataDirectory(root, activeProfile());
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
