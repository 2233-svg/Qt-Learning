#include "studycompanion.h"

#include <QApplication>
#include <QIcon>
#include <QMenu>
#include <QPainter>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QSystemTrayIcon>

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
    QApplication application(argc, argv);
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearning"));
    QCoreApplication::setApplicationName(QStringLiteral("StudyCompanion"));
    QCoreApplication::addLibraryPath(QCoreApplication::applicationDirPath());
    application.setQuitOnLastWindowClosed(false);
    application.setWindowIcon(appIcon());
    QQuickStyle::setStyle(QStringLiteral("Basic"));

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
