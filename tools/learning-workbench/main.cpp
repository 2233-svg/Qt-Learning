#include "workspace.hpp"

#include <QApplication>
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
    Workspace workspace(course);
    if (verify)
        return workspace.windowTitle().isEmpty() ? 1 : 0;
    workspace.show();
    return app.exec();
}
