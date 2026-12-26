#pragma once

#include "lesson_qt_trace.hpp"
#include <QApplication>
#include <QCoreApplication>
#include <QElapsedTimer>
#include <QEventLoop>
#include <QFontDatabase>
#include <QThread>

namespace lesson {
inline void setupProjectFonts()
{
#ifdef Q_OS_WIN
    if (QGuiApplication::platformName() == "offscreen") {
        const auto windows = qEnvironmentVariable("SystemRoot");
        if (!windows.isEmpty()) {
            QFontDatabase::addApplicationFont(windows + "/Fonts/segoeui.ttf");
            QFontDatabase::addApplicationFont(windows + "/Fonts/msyh.ttc");
            QApplication::setFont(QFont(QStringLiteral("Microsoft YaHei")));
        }
    }
#endif
}

template <class Predicate>
bool waitUntil(Predicate ready, int timeoutMs = 2500)
{
    QElapsedTimer elapsed;
    elapsed.start();
    while (!ready() && elapsed.elapsed() < timeoutMs) {
        QCoreApplication::processEvents(QEventLoop::AllEvents, 10);
        QThread::msleep(5);
    }
    return ready();
}
}
