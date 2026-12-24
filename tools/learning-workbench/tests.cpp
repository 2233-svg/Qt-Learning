#include "workspace.hpp"
#include "lesson_catalog.hpp"

#include <QApplication>
#include <QElapsedTimer>
#include <QEventLoop>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QSet>
#include <QStandardPaths>
#include <QTableWidget>
#include <QThread>
#include <QTreeWidget>
#include <cstdio>

int fail(int code, int line)
{
    std::fprintf(stderr, "Verification failed at line %d (check %d).\n", line, code);
    return code;
}

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    app.setApplicationName(QStringLiteral("LearningWorkbenchCheck-%1").arg(app.applicationPid()));
    QStandardPaths::setTestModeEnabled(true);

    QString error;
    const auto courses = loadCourses(&error);
    if (!error.isEmpty()) {
        std::fprintf(stderr, "%s\n", error.toUtf8().constData());
        return fail(1, __LINE__);
    }
    if (courses.size() != 19)
        return fail(2, __LINE__);
    if (!courseFile(QStringLiteral("14-qt-frontier-projects/04-price-monitor/README.md")).isEmpty())
        return fail(16, __LINE__);

    bool gpuLessonManifestIncluded = false;
    for (const auto& course : courses) {
        if (course.id != QStringLiteral("gpu"))
            continue;
        for (const auto& lesson : course.lessons) {
            if (lesson.source.endsWith(QStringLiteral("/lessons.json")) && !lesson.runnable)
                gpuLessonManifestIncluded = true;
        }
    }
    if (!gpuLessonManifestIncluded)
        return fail(17, __LINE__);

    qsizetype runnable = 0;
    qsizetype total = 0;
    for (const auto& course : courses) {
        QString singleError;
        const auto independent = loadCourses(&singleError, course.id);
        if (!singleError.isEmpty() || independent.size() != 1
            || independent.first().lessons.size() != course.lessons.size())
            return fail(11, __LINE__);
        QSet<QString> ids;
        qsizetype runnableInCourse = 0;
        for (const auto& lesson : course.lessons) {
            const bool missingSource = courseFile(lesson.source).isEmpty();
            if (lesson.id.isEmpty() || ids.contains(lesson.id) || missingSource
                || lesson.source.contains("04-price-monitor")) {
                std::fprintf(stderr, "Course=%s lesson=%s source=%s duplicate=%d empty=%d.\n",
                    course.id.toUtf8().constData(), lesson.id.toUtf8().constData(),
                    lesson.source.toUtf8().constData(), ids.contains(lesson.id), missingSource);
                return fail(3, __LINE__);
            }
            ids.insert(lesson.id);
            if (lesson.runnable)
                ++runnableInCourse;
            ++total;
        }
        if (runnableInCourse < 2 || course.view.size() != 4)
            return fail(4, __LINE__);
        runnable += runnableInCourse;
    }
    if (runnable < 105 || total <= runnable)
        return fail(5, __LINE__);

    Workspace window(QStringLiteral("git"));
    window.setAttribute(Qt::WA_DontShowOnScreen);
    window.show();
    auto* run = window.findChild<QPushButton*>("runLesson");
    auto* status = window.findChild<QLabel*>("runStatus");
    auto* timeline = window.findChild<QListWidget*>("runTimeline");
    auto* values = window.findChild<QTableWidget*>("frameValues");
    auto* log = window.findChild<QPlainTextEdit*>("runLog");
    if (!run || !status || !timeline || !values || !log || !run->isEnabled())
        return fail(6, __LINE__);

    const auto runQuietly = [&app](QPushButton* action) {
        action->click();
        QElapsedTimer elapsed;
        elapsed.start();
        while (!action->isEnabled() && elapsed.elapsed() < 65000) {
            app.processEvents(QEventLoop::AllEvents, 20);
            QThread::msleep(10);
        }
    };
    runQuietly(run);
    if (timeline->count() != 2 || timeline->currentRow() != 0
        || values->rowCount() != 1 || !values->item(0, 1)
        || !values->item(0, 1)->text().contains("??")) {
        std::fprintf(stderr, "%s\n", log->toPlainText().toUtf8().constData());
        return fail(7, __LINE__);
    }
    timeline->setCurrentRow(1);
    if (!values->item(0, 1)->text().startsWith("A "))
        return fail(8, __LINE__);

    Workspace io(QStringLiteral("io"));
    io.setAttribute(Qt::WA_DontShowOnScreen);
    io.show();
    auto* ioRun = io.findChild<QPushButton*>("runLesson");
    auto* ioFrames = io.findChild<QListWidget*>("runTimeline");
    auto* ioValues = io.findChild<QTableWidget*>("frameValues");
    auto* ioCode = io.findChild<QPlainTextEdit*>("codeEditor");
    auto* stdinField = io.findChild<QPlainTextEdit*>("fileInput");
    auto* arguments = io.findChild<QLineEdit*>("fileArguments");
    if (!ioRun || !ioFrames || !ioValues || !ioCode || !stdinField || !arguments)
        return fail(9, __LINE__);
    ioCode->setPlainText(QStringLiteral(R"cpp(#include <fstream>
#include <iostream>
int main(int argc, char** argv)
{
    int value = 0;
    if (argc != 2 || !(std::cin >> value)) return 1;
    std::ofstream out(argv[1]);
    return (out << value) ? 0 : 2;
}
)cpp"));
    stdinField->setPlainText("37");
    arguments->setText("\"lesson output.txt\"");
    runQuietly(ioRun);
    if (ioFrames->count() != 1 || ioValues->rowCount() != 3 || !ioValues->item(0, 1)
        || ioValues->item(0, 1)->text() != "lesson output.txt" || ioValues->item(2, 1)->text() != "37") {
        std::fprintf(stderr, "%s\n", io.findChild<QPlainTextEdit*>("runLog")->toPlainText().toUtf8().constData());
        return fail(10, __LINE__);
    }

    {
        Workspace qt(QStringLiteral("qt"));
        qt.setAttribute(Qt::WA_DontShowOnScreen);
        qt.show();
        auto* action = qt.findChild<QPushButton*>("runLesson");
        auto* steps = qt.findChild<QListWidget*>("runTimeline");
        auto* preview = qt.findChild<QLabel*>("widgetPreview");
        auto* tree = qt.findChild<QTreeWidget*>("courseTree");
        if (!action || !steps || !preview || !tree || !tree->currentItem())
            return fail(12, __LINE__);
        runQuietly(action);
        if (steps->count() != 2 || preview->pixmap().isNull()) {
            std::fprintf(stderr, "%s\n", qt.findChild<QPlainTextEdit*>("runLog")->toPlainText().toUtf8().constData());
            return fail(13, __LINE__);
        }
        const auto before = preview->pixmap().toImage();
        steps->setCurrentRow(1);
        if (preview->pixmap().isNull() || preview->pixmap().toImage() == before)
            return fail(14, __LINE__);
        tree->setCurrentItem(tree->topLevelItem(1)->child(0));
    }
    Workspace resume(QStringLiteral("qt"));
    auto* resumedTree = resume.findChild<QTreeWidget*>("courseTree");
    if (!resumedTree || resumedTree->currentItem() != resumedTree->topLevelItem(1)->child(0))
        return fail(15, __LINE__);

    std::printf("Verified %lld course directories, %lld editable lessons and %lld entries; Git, file I/O, Qt preview and lesson resume passed.\n",
                static_cast<long long>(courses.size()), static_cast<long long>(runnable),
                static_cast<long long>(total));
}
