#include "workspace.hpp"
#include "lesson_catalog.hpp"

#include <QApplication>
#include <QComboBox>
#include <QCryptographicHash>
#include <QDir>
#include <QElapsedTimer>
#include <QEventLoop>
#include <QFile>
#include <QGraphicsItem>
#include <QGraphicsView>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QMouseEvent>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QTabWidget>
#include <QSet>
#include <QStandardPaths>
#include <QTableWidget>
#include <QThread>
#include <QTextBlock>
#include <QTreeWidget>
#include <algorithm>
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
            if (lesson.source.contains(QStringLiteral("/workbench/lessons/"))
                && lesson.runnable
                && (lesson.goal.isEmpty() || lesson.exercise.isEmpty()
                    || lesson.prediction.isEmpty() || lesson.expected.isEmpty()
                    || (!course.chapterNavigation && lesson.practiceTargets.isEmpty()))) {
                std::fprintf(stderr, "Incomplete guided lesson: %s/%s.\n",
                    course.id.toUtf8().constData(), lesson.id.toUtf8().constData());
                return fail(32, __LINE__);
            }
            if (lesson.runnable)
                ++runnableInCourse;
            ++total;
        }
        if (runnableInCourse < 2 || course.view.size() != 4)
            return fail(4, __LINE__);
        runnable += runnableInCourse;
    }
    // 多个实操可以使用同一个 main；关联必须匹配命令行参数。
    LessonEntry sync;
    sync.source = QStringLiteral("src/main.cpp");
    sync.arguments = {QStringLiteral("sync")};
    const PracticeTarget future{sync.source, {QStringLiteral("future")}};
    const PracticeTarget anyArguments{sync.source, {}};
    if (future.matches(sync) || !anyArguments.matches(sync))
        return fail(33, __LINE__);
    if (runnable < 105 || total <= runnable)
        return fail(5, __LINE__);

    Workspace window(QStringLiteral("git"));
    window.setAttribute(Qt::WA_DontShowOnScreen);
    window.show();
    auto* run = window.findChild<QPushButton*>("runLesson");
    auto* status = window.findChild<QLabel*>("runStatus");
    auto* timeline = window.findChild<QComboBox*>("framePicker");
    auto* values = window.findChild<QWidget*>("observationCards");
    auto* log = window.findChild<QPlainTextEdit*>("runLog");
    auto* locate = window.findChild<QPushButton*>("frameSource");
    auto* source = window.findChild<QPlainTextEdit*>("codeEditor");
    auto* guide = window.findChild<QLabel*>("lessonGuide");
    if (!run || !status || !timeline || !values || !log || !run->isEnabled()
        || !locate || !source || !guide)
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

    {
        Workspace basics(QStringLiteral("basics"));
        basics.setAttribute(Qt::WA_DontShowOnScreen);
        basics.resize(920, 610);
        basics.show();
        auto* chapters = basics.findChild<QComboBox*>("chapterPicker");
        auto* lessons = basics.findChild<QComboBox*>("lessonPicker");
        auto* code = basics.findChild<QPlainTextEdit*>("codeEditor");
        auto* basicsGuide = basics.findChild<QLabel*>("lessonGuide");
        auto* basicsRun = basics.findChild<QPushButton*>("runLesson");
        auto* observations = basics.findChild<QWidget*>("observationCards");
        auto* steps = basics.findChild<QComboBox*>("framePicker");
        if (!chapters || !lessons || !code || !basicsGuide || !basicsRun || !observations || !steps
            || chapters->count() != 9 || lessons->count() < 2 || basics.findChild<QTabWidget*>()
            || basicsGuide->text().contains(QStringLiteral("原题")))
            return fail(34, __LINE__);

        const auto starter = code->toPlainText();
        code->setPlainText(starter + "\n// Retained across chapters.\n");
        code->document()->setModified(true);
        chapters->activated(1);
        if (chapters->currentIndex() != 1 || lessons->currentIndex() != 0
            || !code->toPlainText().contains("int square(int value)"))
            return fail(35, __LINE__);
        chapters->activated(0);
        if (!code->toPlainText().contains("Retained across chapters"))
            return fail(36, __LINE__);

        runQuietly(basicsRun);
        if (steps->count() != 2 || steps->currentIndex() != 0)
            return fail(37, __LINE__);
        steps->setCurrentIndex(1);
        const auto* current = observations->findChild<QLabel*>("ioValue");
        const auto* previous = observations->findChild<QLabel*>("ioPrevious");
        if (!current || !previous || current->text() != "5" || !previous->text().endsWith("3"))
            return fail(38, __LINE__);

        lessons->activated(lessons->count() - 1);
        for (auto* button : basics.findChildren<QPushButton*>()) {
            if (button->text() == QStringLiteral("下一节")) {
                button->click();
                break;
            }
        }
        if (chapters->currentIndex() != 1 || lessons->currentIndex() != 0)
            return fail(39, __LINE__);
    }

    runQuietly(run);
    const auto* unstaged = values->findChild<QLabel*>("ioValue");
    if (timeline->count() != 2 || timeline->currentIndex() != 0 || !unstaged
        || !unstaged->text().contains("??")) {
        std::fprintf(stderr, "%s\n", log->toPlainText().toUtf8().constData());
        return fail(7, __LINE__);
    }
    timeline->setCurrentIndex(1);
    const auto* staged = values->findChild<QLabel*>("ioValue");
    if (!staged || !staged->text().startsWith("A "))
        return fail(8, __LINE__);
    if (!locate->isEnabled())
        return fail(20, __LINE__);
    locate->click();
    if (!source->textCursor().block().text().contains(QStringLiteral("加入暂存区")))
        return fail(21, __LINE__);

    const QDir ioDrafts(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation));
    if (!ioDrafts.mkpath("exercises/io"))
        return fail(29, __LINE__);
    const auto legacyId = QCryptographicHash::hash("05-cpp-file-io-practice/exercises/05_stream_states.cpp",
                                                   QCryptographicHash::Sha256).toHex().left(20);
    QFile ioDraft(ioDrafts.filePath(QStringLiteral("exercises/io/%1.cpp").arg(QString::fromLatin1(legacyId))));
    const QByteArray priorDraft = "int main() { return 0; } // prior stream-state practice\n";
    if (!ioDraft.open(QIODevice::WriteOnly) || ioDraft.write(priorDraft) != priorDraft.size())
        return fail(30, __LINE__);
    ioDraft.close();

    Workspace io(QStringLiteral("io"));
    io.setAttribute(Qt::WA_DontShowOnScreen);
    io.show();
    auto* ioRun = io.findChild<QPushButton*>("runLesson");
    auto* ioFrames = io.findChild<QComboBox*>("framePicker");
    auto* ioSteps = io.findChild<QWidget*>("ioSteps");
    auto* ioOperations = io.findChild<QTreeWidget*>("fileIoOperations");
    auto* ioBytes = io.findChild<QLabel*>("fileIoBytes");
    auto* ioFiles = ioSteps;
    auto* ioCode = io.findChild<QPlainTextEdit*>("codeEditor");
    auto* ioChapters = io.findChild<QComboBox*>("chapterPicker");
    auto* ioLessons = io.findChild<QComboBox*>("lessonPicker");
    auto* inputOptions = io.findChild<QPushButton*>("ioInputOptions");
    auto* stdinField = io.findChild<QPlainTextEdit*>("fileInput");
    auto* arguments = io.findChild<QLineEdit*>("fileArguments");
    if (!ioRun || !ioFrames || !ioSteps || !ioFiles || !ioCode || !ioChapters || !ioLessons || !ioOperations || !ioBytes
        || io.findChild<QTabWidget*>() || !inputOptions || !stdinField || !arguments || ioChapters->count() != 6
        || ioLessons->count() != 5 || io.findChild<QTableWidget*>()
        || stdinField->isVisible())
        return fail(9, __LINE__);

    const auto starter = ioCode->toPlainText();
    ioChapters->activated(1);
    if (ioCode->toPlainText() != QString::fromUtf8(priorDraft))
        return fail(31, __LINE__);
    ioChapters->activated(0);
    if (ioCode->toPlainText() != starter)
        return fail(31, __LINE__);

    ioCode->setPlainText(QStringLiteral(R"cpp(#include "lesson_trace.hpp"
#include <filesystem>
#include <fstream>
#include <iostream>
int main(int argc, char** argv)
{
    int value = 0;
    if (argc != 2 || !(std::cin >> value)) return 1;
    std::filesystem::path path(argv[1]);
    std::filesystem::create_directories(path.parent_path());
    std::ofstream out(path);
    out << value;
    out.close();
    std::ofstream binary(path.parent_path() / "z-bytes.bin", std::ios::binary);
    binary.write("A\0\n", 3);
    binary.close();
    lesson::step("Read standard input", {{"value", lesson::number(value)}});
    return out && binary ? 0 : 2;
}
)cpp"));
    inputOptions->click();
    stdinField->setPlainText("37");
    arguments->setText("\"reports/lesson output.txt\"");
    runQuietly(ioRun);

    const auto ioFailure = [&io](int line) {
        const auto* runLog = io.findChild<QPlainTextEdit*>("runLog");
        if (runLog)
            std::fprintf(stderr, "%s\n", runLog->toPlainText().toUtf8().constData());
        return fail(10, line);
    };
    const auto cards = ioFiles->findChildren<QWidget*>("ioFileCard");
    const auto* value = ioSteps->findChild<QLabel*>("ioValue");
    if (ioFrames->count() != 1 || !value || value->text() != "37" || cards.size() != 2)
        return ioFailure(__LINE__);
    const auto* path = cards.at(0)->findChild<QLabel*>("ioFilePath");
    auto* preview = cards.at(0)->findChild<QPlainTextEdit*>("ioFilePreview");
    auto* expand = cards.at(1)->findChild<QPushButton*>("ioFileToggle");
    if (!path || path->text() != "reports/lesson output.txt" || !preview || preview->toPlainText() != "37" || !expand)
        return ioFailure(__LINE__);
    expand->click();
    const auto* bytes = cards.at(1)->findChild<QPlainTextEdit*>("ioFilePreview");
    if (!bytes || !bytes->toPlainText().contains("41 00 0A"))
        return ioFailure(__LINE__);

    stdinField->setPlainText("42");
    runQuietly(ioRun);
    const auto* changed = ioFiles->findChild<QLabel*>("ioFileSize");
    preview = ioFiles->findChild<QPlainTextEdit*>("ioFilePreview");
    auto* history = ioFiles->findChild<QPushButton*>("ioFilePrevious");
    if (!changed || !changed->text().contains(QStringLiteral("与上次不同"))
        || !preview || preview->toPlainText() != "42" || !history)
        return ioFailure(__LINE__);
    history->click();
    if (preview->toPlainText() != "37")
        return ioFailure(__LINE__);

    ioChapters->activated(1);
    for (int index = 0; index < ioLessons->count(); ++index) {
        if (ioLessons->itemText(index).contains(QStringLiteral("最后一小块"))) {
            ioLessons->activated(index);
            break;
        }
    }
    runQuietly(ioRun);
    QTreeWidgetItem* shortRead = nullptr;
    for (int index = 0; index < ioOperations->topLevelItemCount(); ++index) {
        auto* event = ioOperations->topLevelItem(index);
        if (event->text(2) == QStringLiteral("4 / 3 B")) {
            shortRead = event;
            break;
        }
    }
    if (!shortRead || shortRead->text(3) != QStringLiteral("短读写"))
        return ioFailure(__LINE__);
    ioOperations->setCurrentItem(shortRead);
    if (!ioBytes->isVisible() || !ioBytes->text().contains(QStringLiteral("46 47 48")))
        return ioFailure(__LINE__);

    {
        const auto valueOf = [](QTreeWidget* properties, const QString& key) {
            for (int index = 0; index < properties->topLevelItemCount(); ++index) {
                const auto* item = properties->topLevelItem(index);
                if (item->text(0) == key)
                    return item->text(1);
            }
            return QString{};
        };
        const auto pixels = [](QGraphicsView* view) {
            for (const auto* item : view->scene()->items()) {
                if (auto* picture = qgraphicsitem_cast<const QGraphicsPixmapItem*>(item))
                    return picture->pixmap().toImage();
            }
            return QImage{};
        };
        Workspace qt(QStringLiteral("qt"));
        qt.setAttribute(Qt::WA_DontShowOnScreen);
        qt.show();
        auto* action = qt.findChild<QPushButton*>("runLesson");
        auto* steps = qt.findChild<QComboBox*>("framePicker");
        auto* preview = qt.findChild<QGraphicsView*>("widgetPreview");
        auto* properties = qt.findChild<QTreeWidget*>("widgetProperties");
        auto* chapters = qt.findChild<QComboBox*>("chapterPicker");
        if (!action || !steps || !preview || !properties || !chapters)
            return fail(12, __LINE__);
        runQuietly(action);
        if (steps->count() != 2 || pixels(preview).isNull()
            || valueOf(properties, "text") != QStringLiteral("已收到 clicked 信号")) {
            std::fprintf(stderr, "%s\n", qt.findChild<QPlainTextEdit*>("runLog")->toPlainText().toUtf8().constData());
            return fail(13, __LINE__);
        }
        const auto after = pixels(preview);
        steps->setCurrentIndex(0);
        if (pixels(preview).isNull() || pixels(preview) == after
            || valueOf(properties, "text") != QStringLiteral("待点击"))
            return fail(14, __LINE__);
        chapters->activated(1);

        Workspace studio(QStringLiteral("studio"));
        studio.setAttribute(Qt::WA_DontShowOnScreen);
        studio.show();
        action = studio.findChild<QPushButton*>("runLesson");
        preview = studio.findChild<QGraphicsView*>("widgetPreview");
        properties = studio.findChild<QTreeWidget*>("widgetProperties");
        auto* objects = studio.findChild<QTreeWidget*>("widgetObjectTree");
        auto* editor = studio.findChild<QPlainTextEdit*>("codeEditor");
        auto* stop = studio.findChild<QPushButton*>("stopLesson");
        if (!action || !preview || !properties || !objects || !editor || !stop)
            return fail(12, __LINE__);
        editor->setPlainText(QStringLiteral(R"cpp(#include <QApplication>
#include <QPushButton>
#include <QTimer>
#include <QWidget>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QWidget window;
    window.setObjectName("myForm");
    window.resize(310, 140);
    QPushButton button("initial", &window);
    button.setObjectName("myButton");
    button.setGeometry(20, 30, 140, 32);
    window.show();
    QTimer::singleShot(400, &button, [&] {
        button.setText("from my code");
        button.setEnabled(false);
        button.resize(180, 32);
    });
    return app.exec();
}
)cpp"));
        action->click();
        QElapsedTimer elapsed;
        elapsed.start();
        while ((!preview->isVisible() || objects->topLevelItemCount() == 0)
               && !action->isEnabled() && elapsed.elapsed() < 65000) {
            app.processEvents(QEventLoop::AllEvents, 20);
            QThread::msleep(10);
        }
        const auto point = preview->mapFromScene(QPointF(36, 46));
        QMouseEvent click(QEvent::MouseButtonPress, point, preview->viewport()->mapToGlobal(point),
                          Qt::LeftButton, Qt::LeftButton, Qt::NoModifier);
        QApplication::sendEvent(preview->viewport(), &click);
        while (valueOf(properties, "text") != "from my code" && !action->isEnabled() && elapsed.elapsed() < 65000) {
            app.processEvents(QEventLoop::AllEvents, 20);
            QThread::msleep(10);
        }
        if (pixels(preview).isNull() || !objects->currentItem() || objects->currentItem()->text(0) != "myButton"
            || valueOf(properties, "text") != "from my code" || valueOf(properties, "enabled") != "false"
            || valueOf(properties, "geometry") != QStringLiteral("20, 30 · 180 × 32") || !stop->isVisible()) {
            std::fprintf(stderr, "%s\n", studio.findChild<QPlainTextEdit*>("runLog")->toPlainText().toUtf8().constData());
            return fail(14, __LINE__);
        }
        stop->click();
        elapsed.restart();
        while (!action->isEnabled() && elapsed.elapsed() < 10000) {
            app.processEvents(QEventLoop::AllEvents, 20);
            QThread::msleep(10);
        }
        if (!action->isEnabled() || valueOf(properties, "text") != "from my code")
            return fail(14, __LINE__);
    }
    Workspace resume(QStringLiteral("qt"));
    auto* resumedChapter = resume.findChild<QComboBox*>("chapterPicker");
    if (!resumedChapter || resumedChapter->currentIndex() != 1)
        return fail(15, __LINE__);

    {
        Workspace concurrency(QStringLiteral("concurrency"));
        concurrency.setAttribute(Qt::WA_DontShowOnScreen);
        concurrency.show();
        auto* action = concurrency.findChild<QPushButton*>("runLesson");
        auto* chapters = concurrency.findChild<QComboBox*>("chapterPicker");
        auto* tree = concurrency.findChild<QTreeWidget*>("concurrencyTree");
        auto* events = concurrency.findChild<QListWidget*>("concurrencyTimeline");
        if (!action || !chapters || !tree || !events)
            return fail(39, __LINE__);

        runQuietly(action);
        const auto findRow = [tree](const QString& name) -> const QTreeWidgetItem* {
            for (QTreeWidgetItemIterator item(tree); *item; ++item) {
                if ((*item)->text(0) == name)
                    return *item;
            }
            return nullptr;
        };
        const auto* main = findRow(QStringLiteral("主线程"));
        const auto* worker = findRow(QStringLiteral("工作线程"));
        const auto* root = tree->topLevelItem(0);
        if (!action->isEnabled() || events->count() != 5 || !root || root->text(1).toLongLong() <= 0
            || !main || !worker || main->parent() != root || worker->parent() != root
            || main->text(1).toLongLong() <= 0 || worker->text(1).toLongLong() <= 0 || main->text(1) == worker->text(1))
            return fail(40, __LINE__);
        for (int index = 0; index < events->count(); ++index) {
            if (events->item(index)->text().contains(QStringLiteral("调用 join()"))) {
                events->setCurrentRow(index);
                break;
            }
        }
        main = findRow(QStringLiteral("主线程"));
        if (!main || main->text(2) != QStringLiteral("等待中"))
            return fail(41, __LINE__);

        chapters->activated(3);
        action->click();
        QElapsedTimer elapsed;
        elapsed.start();
        bool sawLiveChild = false;
        while (!action->isEnabled() && elapsed.elapsed() < 65000) {
            app.processEvents(QEventLoop::AllEvents, 20);
            const auto* childMain = findRow(QStringLiteral("子进程主线程"));
            sawLiveChild |= childMain && childMain->parent() && childMain->text(2) == QStringLiteral("等待中");
            QThread::msleep(10);
        }
        root = tree->topLevelItem(0);
        const auto* childMain = findRow(QStringLiteral("子进程主线程"));
        const auto* child = childMain ? childMain->parent() : nullptr;
        if (!action->isEnabled() || !sawLiveChild || !root || !child || child->parent() != root
            || child->text(1).toLongLong() <= 0 || child->text(1) == root->text(1)
            || child->text(2) != QStringLiteral("已退出 (0)") || findRow(QStringLiteral("子进程")) != child)
            return fail(42, __LINE__);
#ifdef Q_OS_WIN
        const auto* memory = concurrency.findChild<QWidget*>("concurrencyMemory");
        if (!memory || !memory->accessibleDescription().endsWith(QStringLiteral(" MiB")))
            return fail(43, __LINE__);
#endif
    }

    const QDir drafts(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation));
    if (!drafts.mkpath("exercises/gtest"))
        return fail(24, __LINE__);
    QFile saved(drafts.filePath("exercises/gtest/expectations.cpp"));
    const QByteArray oldStarter = R"cpp(#include "lesson_trace.hpp"

int main()
{
    const int expected = 7;
    const int actual = 3 + 4;
    lesson::step("检查加法结果", {{"期望", lesson::number(expected)}, {"实际", lesson::number(actual)},
        {"相等", lesson::yes(actual == expected)}});
    return actual == expected ? 0 : 1;
}
)cpp";
    if (!saved.open(QIODevice::WriteOnly) || saved.write(oldStarter) != oldStarter.size())
        return fail(25, __LINE__);
    saved.close();
    {
        Workspace gtest(QStringLiteral("gtest"));
        gtest.setAttribute(Qt::WA_DontShowOnScreen);
        gtest.show();
        auto* testCode = gtest.findChild<QPlainTextEdit*>("codeEditor");
        auto* testRun = gtest.findChild<QPushButton*>("runLesson");
        auto* testStatus = gtest.findChild<QLabel*>("runStatus");
        auto* reports = gtest.findChild<QWidget*>("gtestResults");
        auto* chapters = gtest.findChild<QComboBox*>("chapterPicker");
        auto* lessons = gtest.findChild<QComboBox*>("lessonPicker");
        if (!testCode || !testRun || !reports || !testStatus || !chapters || !lessons
            || chapters->count() != 5 || lessons->count() != 3
            || gtest.findChild<QTabWidget*>() || gtest.findChild<QTableWidget*>())
            return fail(22, __LINE__);
        const auto starter = testCode->toPlainText();
        if (!starter.contains("TEST(AdditionTest") || !starter.contains("EXPECT_EQ(expected, actual)"))
            return fail(26, __LINE__);

        if (!qEnvironmentVariableIsEmpty("QT_LEARNING_GOOGLETEST_SOURCE")) {
            const auto hasText = [reports](const char* role, const QString& fragment) {
                const auto labels = reports->findChildren<QLabel*>(QString::fromLatin1(role));
                return std::any_of(labels.cbegin(), labels.cend(), [&](const QLabel* label) {
                    return label->text().contains(fragment);
                });
            };
            const auto cardCount = [reports] { return reports->findChildren<QWidget*>("gtestCase").size(); };
            const auto reportFailure = [&gtest](int line) {
                const auto* testLog = gtest.findChild<QPlainTextEdit*>("runLog");
                if (testLog)
                    std::fprintf(stderr, "%s\n", testLog->toPlainText().toUtf8().constData());
                return fail(23, line);
            };
            runQuietly(testRun);
            if (cardCount() != 2 || !testStatus->text().contains(QStringLiteral("通过 2")))
                return reportFailure(__LINE__);
            auto code = starter;
            code.replace("return left + right;", "return left - right;");
            testCode->setPlainText(code);
            runQuietly(testRun);
            if (cardCount() != 2 || !testStatus->text().contains(QStringLiteral("失败 2"))
                || !hasText("gtestName", "AddsPositiveNumbers")
                || !hasText("gtestChanged", QStringLiteral("上次 通过 → 本次 失败"))
                || !hasText("gtestChanged", QStringLiteral("实际  -1  · 上次 7"))
                || !hasText("gtestDiagnostic", "Expected equality"))
                return reportFailure(__LINE__);
            auto* locate = reports->findChild<QPushButton*>("gtestSource");
            if (!locate || !locate->isEnabled())
                return reportFailure(__LINE__);
            locate->click();
            if (!testCode->textCursor().block().text().contains("EXPECT_EQ"))
                return reportFailure(__LINE__);

            chapters->activated(1);
            lessons->activated(1);
            if (!testCode->toPlainText().contains("TearDown"))
                return reportFailure(__LINE__);
            testCode->setPlainText(testCode->toPlainText().replace("ASSERT_TRUE(active)", "ASSERT_FALSE(active)"));
            runQuietly(testRun);
            if (cardCount() != 1 || !testStatus->text().contains(QStringLiteral("失败 1"))
                || !hasText("gtestObservationTitle", "SetUp")
                || !hasText("gtestObservationTitle", QStringLiteral("进入测试体"))
                || !hasText("gtestObservationTitle", "TearDown"))
                return reportFailure(__LINE__);

            chapters->activated(2);
            testCode->setPlainText(testCode->toPlainText().replace("std::pair{0, false}", "std::pair{0, true}"));
            runQuietly(testRun);
            if (cardCount() != 5 || !testStatus->text().contains(QStringLiteral("通过 4 · 失败 1"))
                || !hasText("gtestParameter", "(0, true)") || !hasText("gtestDiagnostic", "Expected equality"))
                return reportFailure(__LINE__);

            chapters->activated(4);
            lessons->activated(1);
            runQuietly(testRun);
            if (cardCount() != 1 || !testStatus->text().contains(QStringLiteral("跳过 1"))
                || !hasText("gtestDiagnostic", "This example has no input yet."))
                return reportFailure(__LINE__);
        }
        chapters->activated(0);

    }
    const auto editedStarter = oldStarter + "\n// My notes.\n";
    if (!saved.open(QIODevice::WriteOnly | QIODevice::Truncate)
        || saved.write(editedStarter) != editedStarter.size())
        return fail(27, __LINE__);
    saved.close();
    Workspace editedGtest(QStringLiteral("gtest"));
    const auto* preserved = editedGtest.findChild<QPlainTextEdit*>("codeEditor");
    if (!preserved || preserved->toPlainText() != QString::fromUtf8(editedStarter))
        return fail(28, __LINE__);

    // All course launchers use the same chapter selectors, with output chosen by what the code emits.
    for (const auto& course : courses) {
        Workspace courseWindow(course.id);
        auto* chapter = courseWindow.findChild<QComboBox*>("chapterPicker");
        auto* lesson = courseWindow.findChild<QComboBox*>("lessonPicker");
        const auto* editor = courseWindow.findChild<QPlainTextEdit*>("codeEditor");
        if (!chapter || !lesson || chapter->count() < 2 || !editor
            || courseWindow.findChild<QTabWidget*>() || courseWindow.findChild<QTableWidget*>())
            return fail(18, __LINE__);
        qsizetype listed = 0;
        for (int index = 0; index < chapter->count(); ++index) {
            chapter->activated(index);
            listed += lesson->count();
        }
        const auto guided = std::ranges::count_if(course.lessons, [](const auto& entry) {
            return entry.runnable && !entry.projectTask;
        });
        if (listed != guided)
            return fail(19, __LINE__);
    }

    std::printf("Verified %lld course directories, %lld editable lessons and %lld entries; Git, file I/O, Qt preview and lesson resume passed.\n",
                static_cast<long long>(courses.size()), static_cast<long long>(runnable),
                static_cast<long long>(total));
}
