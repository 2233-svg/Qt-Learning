#pragma once

#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QProcessEnvironment>
#include <QStringList>
#include <QVersionNumber>

#include <algorithm>
#include <optional>

namespace qt_msvc {
struct MsvcToolchainEnvironment {
    QProcessEnvironment environment;
    QString resourceCompiler;
    QString manifestTool;
};

inline void prependEnvironmentPaths(QProcessEnvironment& environment,
                             const QString& variable,
                             const QStringList& paths)
{
    QStringList values;
    for (const QString& path : paths) {
        if (!path.isEmpty() && !values.contains(path, Qt::CaseInsensitive))
            values.append(path);
    }
    const QString existing = environment.value(variable);
    if (!existing.isEmpty())
        values.append(existing);
    if (!values.isEmpty())
        environment.insert(variable, values.join(QLatin1Char(';')));
}

inline QString windowsKitRoot()
{
    const QString configured = qEnvironmentVariable("WindowsSdkDir");
    if (!configured.isEmpty() && QDir(configured).exists())
        return QDir(configured).absolutePath();

    const QString programFilesX86 = qEnvironmentVariable("ProgramFiles(x86)");
    if (!programFilesX86.isEmpty()) {
        const QString candidate = QDir(programFilesX86).filePath(QStringLiteral("Windows Kits/10"));
        if (QDir(candidate).exists())
            return QDir(candidate).absolutePath();
    }

    const QString programFiles = qEnvironmentVariable("ProgramFiles");
    if (!programFiles.isEmpty()) {
        const QString candidate = QDir(programFiles).filePath(QStringLiteral("Windows Kits/10"));
        if (QDir(candidate).exists())
            return QDir(candidate).absolutePath();
    }
    return {};
}

inline QString newestWindowsKitVersion(const QString& sdkRoot)
{
    const QString configured = qEnvironmentVariable("WindowsSDKVersion")
                                   .trimmed()
                                   .remove(QLatin1Char('/'))
                                   .remove(QLatin1Char('\\'));
    const QDir includeRoot(QDir(sdkRoot).filePath(QStringLiteral("Include")));
    if (!configured.isEmpty() && QDir(includeRoot.filePath(configured)).exists())
        return configured;

    QStringList versions = includeRoot.entryList(QDir::Dirs | QDir::NoDotAndDotDot);
    std::sort(versions.begin(), versions.end(), [](const QString& left, const QString& right) {
        return QVersionNumber::fromString(left) > QVersionNumber::fromString(right);
    });
    for (const QString& version : versions) {
        const QDir versionDirectory(includeRoot.filePath(version));
        if (versionDirectory.exists(QStringLiteral("ucrt"))
            && versionDirectory.exists(QStringLiteral("shared"))
            && versionDirectory.exists(QStringLiteral("um"))) {
            return version;
        }
    }
    return {};
}

inline std::optional<MsvcToolchainEnvironment> discoverMsvcToolchain(const QString& compiler)
{
    if (compiler.isEmpty()
        || !compiler.endsWith(QStringLiteral("cl.exe"), Qt::CaseInsensitive)) {
        return std::nullopt;
    }

    QDir msvcVersionDirectory(QFileInfo(compiler).absolutePath());
    if (!msvcVersionDirectory.cdUp() || !msvcVersionDirectory.cdUp()
        || !msvcVersionDirectory.cdUp()) {
        return std::nullopt;
    }
    const QString msvcInclude = msvcVersionDirectory.filePath(QStringLiteral("include"));
    const QString msvcLibrary = msvcVersionDirectory.filePath(QStringLiteral("lib/x64"));
    if (!QDir(msvcInclude).exists() || !QDir(msvcLibrary).exists())
        return std::nullopt;

    MsvcToolchainEnvironment result{QProcessEnvironment::systemEnvironment(), {}, {}};
    const QString sdkRoot = windowsKitRoot();
    if (sdkRoot.isEmpty())
        return result;
    const QString sdkVersion = newestWindowsKitVersion(sdkRoot);
    if (sdkVersion.isEmpty())
        return result;

    const QDir sdk(sdkRoot);
    const QString sdkInclude = sdk.filePath(QStringLiteral("Include/%1").arg(sdkVersion));
    const QString sdkLibrary = sdk.filePath(QStringLiteral("Lib/%1").arg(sdkVersion));
    const QString sdkBin = sdk.filePath(QStringLiteral("bin/%1/x64").arg(sdkVersion));
    prependEnvironmentPaths(result.environment, QStringLiteral("PATH"),
                            {QFileInfo(compiler).absolutePath(), sdkBin});
    prependEnvironmentPaths(result.environment, QStringLiteral("INCLUDE"), {
        msvcInclude,
        QDir(sdkInclude).filePath(QStringLiteral("ucrt")),
        QDir(sdkInclude).filePath(QStringLiteral("shared")),
        QDir(sdkInclude).filePath(QStringLiteral("um")),
        QDir(sdkInclude).filePath(QStringLiteral("winrt"))
    });
    prependEnvironmentPaths(result.environment, QStringLiteral("LIB"), {
        msvcLibrary,
        QDir(sdkLibrary).filePath(QStringLiteral("ucrt/x64")),
        QDir(sdkLibrary).filePath(QStringLiteral("um/x64"))
    });

    const QString rc = QDir(sdkBin).filePath(QStringLiteral("rc.exe"));
    const QString mt = QDir(sdkBin).filePath(QStringLiteral("mt.exe"));
    if (QFile::exists(rc))
        result.resourceCompiler = rc;
    if (QFile::exists(mt))
        result.manifestTool = mt;
    return result;
}
} // namespace qt_msvc
