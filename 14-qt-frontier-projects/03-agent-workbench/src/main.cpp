#include "mainwindow.h"
#include <QApplication>
int main(int argc, char* argv[])
{
    QApplication app(argc, argv);
    QCoreApplication::setApplicationName(QStringLiteral("Agent Workbench"));
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearningProjects"));
    agent::MainWindow window; window.show(); return app.exec();
}
