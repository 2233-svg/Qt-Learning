#include "mainwindow.h"
#include "sqlite_store.h"

#include <QApplication>
#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QSaveFile>
#include <QStandardPaths>

#include <exception>
#include <stdexcept>

namespace
{

auto findProjectDirectory() -> QString
{
    QDir directory(QCoreApplication::applicationDirPath());
    while (true)
    {
        if (QFileInfo::exists(directory.filePath(QStringLiteral("src/main.cpp"))) &&
            QFileInfo::exists(directory.filePath(QStringLiteral("CMakeLists.txt"))))
        {
            return directory.absolutePath();
        }

        const QString repositoryProject =
            directory.filePath(QStringLiteral("14-qt-frontier-projects/04-price-monitor"));
        if (QFileInfo::exists(QDir(repositoryProject).filePath(QStringLiteral("src/main.cpp"))))
        {
            return repositoryProject;
        }

        if (!directory.cdUp())
        {
            return {};
        }
    }
}

auto copyDatabaseAtomically(const QString& sourcePath, const QString& destinationPath) -> void
{
    QFile source(sourcePath);
    if (!source.open(QIODevice::ReadOnly))
    {
        throw std::runtime_error(source.errorString().toStdString());
    }

    QSaveFile destination(destinationPath);
    if (!destination.open(QIODevice::WriteOnly))
    {
        throw std::runtime_error(destination.errorString().toStdString());
    }

    while (!source.atEnd())
    {
        const QByteArray chunk = source.read(1024 * 1024);
        if (source.error() != QFileDevice::NoError || (chunk.isEmpty() && !source.atEnd()))
        {
            destination.cancelWriting();
            throw std::runtime_error(source.errorString().toStdString());
        }
        if (destination.write(chunk) != chunk.size())
        {
            destination.cancelWriting();
            throw std::runtime_error(destination.errorString().toStdString());
        }
    }

    if (!destination.commit())
    {
        throw std::runtime_error(destination.errorString().toStdString());
    }
}

auto resolveDatabasePath() -> QString
{
    const QString legacyDatabasePath = QDir(QStandardPaths::writableLocation(
        QStandardPaths::AppDataLocation)).filePath(QStringLiteral("price-monitor.sqlite3"));

    const QString projectDirectory = findProjectDirectory();
    if (projectDirectory.isEmpty())
    {
        return legacyDatabasePath;
    }

    const QString databaseDirectory = QDir(projectDirectory).filePath(QStringLiteral("data"));
    const QString repositoryDatabasePath =
        QDir(databaseDirectory).filePath(QStringLiteral("price-monitor.sqlite3"));
    if (QFileInfo::exists(repositoryDatabasePath))
    {
        return repositoryDatabasePath;
    }

    if (!QDir().mkpath(databaseDirectory))
    {
        throw std::runtime_error("无法在项目目录中创建 data 文件夹");
    }
    if (QFileInfo::exists(legacyDatabasePath))
    {
        copyDatabaseAtomically(legacyDatabasePath, repositoryDatabasePath);
    }

    return repositoryDatabasePath;
}

} // namespace

auto main(int argc, char* argv[]) -> int
{
#ifdef Q_OS_WIN
    const QString applicationDirectory = QCoreApplication::applicationDirPath();
    const QDir applicationDirectoryInfo(applicationDirectory);
    if (applicationDirectoryInfo.exists(QStringLiteral("platforms/qwindows.dll")) ||
        applicationDirectoryInfo.exists(QStringLiteral("platforms/qwindowsd.dll")))
    {
        QCoreApplication::setLibraryPaths({applicationDirectory});
        qunsetenv("QT_QPA_PLATFORM_PLUGIN_PATH");
    }
#endif

    QApplication app(argc, argv);
    app.setApplicationName(QStringLiteral("PriceMonitor"));
    app.setOrganizationName(QStringLiteral("QtLearning"));

    try
    {
        price_monitor::SqliteStore store(resolveDatabasePath());
        price_monitor::MainWindow window(&store);
        window.show();
        return app.exec();
    }
    catch (const std::exception& error)
    {
        qCritical("无法启动价格监控：%s", error.what());
        return 1;
    }
}
