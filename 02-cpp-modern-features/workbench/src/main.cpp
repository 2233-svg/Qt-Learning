#include "mainwindow.hpp"

#include <QApplication>
#include <QCoreApplication>

int main(int argc, char* argv[])
{
    QApplication app(argc, argv);
    QCoreApplication::setApplicationName(QStringLiteral("Modern C++ Workbench"));
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearning"));

    WorkbenchWindow window;
    window.show();
    return app.exec();
}
