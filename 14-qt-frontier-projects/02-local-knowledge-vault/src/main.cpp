#include "mainwindow.h"
#include <QApplication>
int main(int argc, char* argv[])
{
    QApplication app(argc, argv);
    QCoreApplication::setApplicationName(QStringLiteral("Local Knowledge Vault"));
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearningProjects"));
    vault::MainWindow window; window.show(); return app.exec();
}
