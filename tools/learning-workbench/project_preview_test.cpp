#include "workspace.hpp"

#include <QApplication>
#include <QComboBox>
#include <QElapsedTimer>
#include <QGraphicsItem>
#include <QGraphicsView>
#include <QImage>
#include <QLabel>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QStandardPaths>
#include <QThread>
#include <cstdio>
#include <functional>

namespace {
QImage pixels(const QGraphicsView* view)
{
    for (const auto* item : view->scene()->items()) {
        if (auto* picture = qgraphicsitem_cast<const QGraphicsPixmapItem*>(item))
            return picture->pixmap().toImage();
    }
    return {};
}

bool runLesson(QPushButton* run)
{
    run->click();
    QElapsedTimer elapsed;
    elapsed.start();
    while (!run->isEnabled() && elapsed.elapsed() < 90000) {
        QApplication::processEvents(QEventLoop::AllEvents, 20);
        QThread::msleep(10);
    }
    return run->isEnabled();
}

bool waitUntil(const std::function<bool()>& ready, int timeoutMs)
{
    QElapsedTimer elapsed;
    elapsed.start();
    while (!ready() && elapsed.elapsed() < timeoutMs) {
        QApplication::processEvents(QEventLoop::AllEvents, 20);
        QThread::msleep(10);
    }
    return ready();
}
}

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    app.setApplicationName(QStringLiteral("ProjectPreviewCheck-%1").arg(app.applicationPid()));
    QStandardPaths::setTestModeEnabled(true);
    const bool graphics = app.arguments().contains("--graphics");
    const bool interactive = app.arguments().contains("--play");
    Workspace window(graphics ? "gpu" : "game");
    window.setAttribute(Qt::WA_DontShowOnScreen);
    window.show();
    const auto find = [&window](const char* name) { return window.findChild<QComboBox*>(name); };
    auto* chapter = find("chapterPicker");
    auto* lesson = find("lessonPicker");
    auto* file = find("projectFilePicker");
    auto* run = window.findChild<QPushButton*>("runLesson");
    auto* editor = window.findChild<QPlainTextEdit*>("codeEditor");
    auto* preview = window.findChild<QGraphicsView*>("widgetPreview");
    if (!chapter || !lesson || !file || !run || !editor || !preview)
        return 1;
    chapter->activated(chapter->count() - 1);
    if (interactive) {
        auto* stop = window.findChild<QPushButton*>("stopLesson");
        auto* status = window.findChild<QLabel*>("runStatus");
        if (!stop || !status)
            return 8;
        lesson->activated(lesson->count() - 1);
        run->click();
        if (!waitUntil([&] { return status->text().contains(QStringLiteral("游戏运行中")); }, 90000))
            return 9;
        const auto first = pixels(preview);
        if (first.isNull() || !waitUntil([&] { return pixels(preview) != first; }, 4000))
            return 10;
        stop->click();
        if (!waitUntil([&] { return run->isEnabled(); }, 10000) || pixels(preview).isNull())
            return 11;
        std::printf("Orbit Arena sent live frames and retained its last frame after stopping.\n");
        return 0;
    }
    lesson->activated(0);
    if (file->count() < 2 || !runLesson(run))
        return 2;
    const auto before = pixels(preview);
    if (before.isNull())
        return 3;

    const int implementation = graphics ? 2 : 1;
    file->setCurrentIndex(implementation);
    file->activated(implementation);
    const auto original = editor->toPlainText();
    auto modified = original;
    if (graphics) {
        modified.replace(QStringLiteral("vec4(color,1)"), QStringLiteral("vec4(0.05, 0.85, 0.1, 1.0)"));
    } else {
        modified.replace(QStringLiteral("#174c51"), QStringLiteral("#aa2525"));
    }
    if (original == modified)
        return 4;
    editor->setPlainText(modified);
    if (!runLesson(run))
        return 5;
    const auto after = pixels(preview);
    if (after.isNull() || before.size() != after.size() || before == after) {
        const auto* log = window.findChild<QPlainTextEdit*>("runLog");
        std::fprintf(stderr, "%s\n", log ? log->toPlainText().toUtf8().constData() : "No run log");
        return 6;
    }
    if (editor->toPlainText() != modified)
        return 7;
    std::printf("Edited original project source; workbench produced a different rendered frame.\n");
}
