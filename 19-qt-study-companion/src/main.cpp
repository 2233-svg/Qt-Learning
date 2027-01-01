#include "studycompanion.h"
#include "datamigration.h"
#include "projectdata.h"
#include "profilemanager.h"

#include <QApplication>
#include <QIcon>
#include <QLockFile>
#include <QMenu>
#include <QMessageBox>
#include <QPainter>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QSqlDatabase>
#include <QSystemTrayIcon>

#ifdef STUDY_COMPANION_CPP_IDE
#include <QtWebEngineQuick/qtwebenginequickglobal.h>
#endif

namespace
{
QIcon appIcon()
{
    QPixmap pixmap(64, 64);
    pixmap.fill(Qt::transparent);
    QPainter painter(&pixmap);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.setPen(Qt::NoPen);
    painter.setBrush(QColor(QStringLiteral("#222D43")));
    painter.drawRoundedRect(QRectF(3, 3, 58, 58), 15, 15);
    painter.translate(32, 32);
    painter.setBrush(QColor(QStringLiteral("#F2C572")));
    for (int petal = 0; petal < 4; ++petal) {
        painter.drawEllipse(QRectF(-7, -19, 14, 17));
        painter.rotate(90.0);
    }
    painter.drawEllipse(QRectF(-5, -5, 10, 10));
    return QIcon(pixmap);
}
}

int main(int argc, char *argv[])
{
#ifdef STUDY_COMPANION_CPP_IDE
    QtWebEngineQuick::initialize();
#endif
    QGuiApplication::setHighDpiScaleFactorRoundingPolicy(Qt::HighDpiScaleFactorRoundingPolicy::PassThrough);
    QApplication application(argc, argv);
    const QStringList startupArguments = application.arguments();
    for (int index = 1; index < startupArguments.size(); ++index) {
        const QString argument = startupArguments.at(index);
        QString requestedProfile;
        if (argument.startsWith(QStringLiteral("--profile=")))
            requestedProfile = argument.mid(QStringLiteral("--profile=").size());
        else if (argument == QStringLiteral("--profile") && index + 1 < startupArguments.size())
            requestedProfile = startupArguments.at(++index);
        if (requestedProfile.isEmpty())
            continue;
        const QString valid = ProfileManager::validate(requestedProfile);
        if (valid.isEmpty()) {
            QMessageBox::critical(nullptr, QObject::tr("用户配置"), QObject::tr(
                "配置名称只能使用 1–32 位英文字母、数字、下划线或连字符，且不能使用系统保留名称。"));
            return 2;
        }
        qputenv("STUDY_COMPANION_PROFILE", valid.toUtf8());
    }
    if (application.arguments().contains(QStringLiteral("--check-runtime"))) {
        if (QSqlDatabase::isDriverAvailable(QStringLiteral("QSQLITE"))) {
            qInfo() << "Qt platform and SQLite plugin ready:" << application.platformName();
            return 0;
        }
        qCritical() << "Qt platform initialized, but the SQLite plugin is unavailable";
        return 1;
    }
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearning"));
    QCoreApplication::setApplicationName(QStringLiteral("StudyCompanion"));
    QCoreApplication::addLibraryPath(QCoreApplication::applicationDirPath());
    application.setQuitOnLastWindowClosed(false);
    application.setWindowIcon(appIcon());
    QQuickStyle::setStyle(QStringLiteral("Basic"));

    const QString data = ProjectData::persistentDataDirectory();
    if (data.isEmpty() || !QDir().mkpath(QFileInfo(data).absolutePath())) {
        QMessageBox::critical(nullptr, QObject::tr("桌宠数据"), QObject::tr("无法创建桌宠数据目录。"));
        return 1;
    }
    QLockFile instanceLock(data + QStringLiteral(".studycompanion.lock"));
    instanceLock.setStaleLockTime(0);
    if (!instanceLock.tryLock()) {
        QMessageBox::information(nullptr, QObject::tr("桌宠数据"), QObject::tr("此数据目录正被另一个桌宠实例使用，或目录不可写。"));
        return 1;
    }
    const auto recovery = DataMigration::activateRestore(data);
    const QString settings = DataMigration::pendingSettings(data);
    if (!recovery.ok || (QFileInfo::exists(settings) && !StudyCompanion::applyMigratedSettings(settings))) {
        QMessageBox::critical(nullptr, QObject::tr("桌宠数据"), recovery.ok
            ? QObject::tr("已恢复数据库和素材，设置暂时无法写入。请检查权限后重新打开桌宠。") : recovery.message);
        return 1;
    }
    if (!QFileInfo::exists(ProjectData::settingsFile())) {
        QSettings current(ProjectData::settingsFile(), QSettings::IniFormat);
        // Only the historical default profile adopts old machine-wide settings.
        // Named profiles start with their own configuration and never inherit
        // another user's stored preferences during their first launch.
        if (ProjectData::activeProfile() == QStringLiteral("default")) {
            QSettings previous;
            previous.setFallbacksEnabled(false);
            for (const QString &key : previous.allKeys())
                current.setValue(key, previous.value(key));
            if (previous.status() != QSettings::NoError) {
                QMessageBox::critical(nullptr, QObject::tr("桌宠数据"), QObject::tr("无法迁移桌宠设置，请检查数据目录权限。"));
                return 1;
            }
        }
        current.setValue(QStringLiteral("storage/version"), 1);
        current.sync();
        if (current.status() != QSettings::NoError) {
            QMessageBox::critical(nullptr, QObject::tr("桌宠数据"), QObject::tr("无法迁移桌宠设置，请检查数据目录权限。"));
            return 1;
        }
    }

    StudyCompanion companion;
    QMenu menu;
    QSystemTrayIcon tray(application.windowIcon());
    tray.setToolTip(QObject::tr("德蕾琪娜 · 学习陪伴"));
    if (QSystemTrayIcon::isSystemTrayAvailable()) {
        menu.addAction(QObject::tr("打开主面板"), &companion, &StudyCompanion::openChatRequested);
        menu.addAction(QObject::tr("专注计时"), &companion, &StudyCompanion::openFocusRequested);
        menu.addAction(QObject::tr("重置桌宠位置"), &companion, &StudyCompanion::resetPositionRequested);
        menu.addSeparator();
        menu.addAction(QObject::tr("退出"), &application, &QApplication::quit);
        tray.setContextMenu(&menu);
        QObject::connect(&tray, &QSystemTrayIcon::activated, &companion,
                         [&companion](QSystemTrayIcon::ActivationReason reason) {
            if (reason == QSystemTrayIcon::Trigger)
                emit companion.openChatRequested();
        });
        QObject::connect(&tray, &QSystemTrayIcon::messageClicked,
                         &companion, &StudyCompanion::openChatRequested);
        tray.show();
    }
    QObject::connect(&companion, &StudyCompanion::focusFinished, &application, [&tray] {
        if (tray.isVisible() && QSystemTrayIcon::supportsMessages())
            tray.showMessage(QObject::tr("德蕾琪娜 · 学习陪伴"),
                             QObject::tr("专注时间到了，休息一下吧。"));
        else
            QApplication::beep();
    });

    QQmlApplicationEngine engine;
    engine.setInitialProperties({{QStringLiteral("companion"), QVariant::fromValue(&companion)}});
    engine.loadFromModule(QStringLiteral("StudyCompanion"), QStringLiteral("Main"));
    if (engine.rootObjects().isEmpty())
        return 1;
    return application.exec();
}
