#include "workspace.hpp"
#include "git_practice.hpp"

#include <QApplication>
#include <QDir>
#include <QStandardPaths>

int main(int argc, char** argv)
{
    const bool verify = argc > 1 && QByteArray(argv[1]) == "--verify-startup";
    if (verify)
        qputenv("QT_QPA_PLATFORM", "offscreen");
    QApplication app(argc, argv);
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearning"));
    const QString course = QStringLiteral(PRACTICE_COURSE_ID);
    QCoreApplication::setApplicationName(QStringLiteral("Practice-") + course);
    if (verify) {
        QCoreApplication::setApplicationName(QStringLiteral("PracticeCheck-") + course);
        QStandardPaths::setTestModeEnabled(true);
    }
    if (course == QStringLiteral("git")) {
        QMainWindow window;
        const auto sessions = QDir(repositoryPath()).filePath(QStringLiteral(".build/git-learning/workbench"));
        auto* practice = new GitPractice(sessions, courseFile(QStringLiteral("00-git-practice/seed")));
        window.setWindowTitle(QStringLiteral("00 Git 命令练习"));
        window.setCentralWidget(practice);
        window.resize(1420, 880);
        window.setMinimumSize(960, 700);
        if (verify)
            return window.windowTitle().isEmpty() ? 1 : 0;
        window.show();
        return app.exec();
    }
    Workspace workspace(course);
    if (verify)
        return workspace.windowTitle().isEmpty() ? 1 : 0;
    workspace.show();
    return app.exec();
}
