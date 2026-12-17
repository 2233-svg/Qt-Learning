#include "mainwindow.h"
#include "sqlite_store.h"

#include <QApplication>
#include <QDir>
#include <QStandardPaths>

#include <exception>

auto main(int argc, char* argv[]) -> int
{
    QApplication app(argc, argv);
    app.setApplicationName(QStringLiteral("PriceMonitor"));
    app.setOrganizationName(QStringLiteral("QtLearning"));

    const QString dataDirectory =
        QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    const QString databasePath = QDir(dataDirectory).filePath(QStringLiteral("price-monitor.sqlite3"));

    try
    {
        price_monitor::SqliteStore store(databasePath);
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
