#include "mainwindow.h"

#include <QApplication>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QApplication::setApplicationName("Qt C++ 学习路线");
    QApplication::setOrganizationName("QtLearning");

    MainWindow window;
    window.show();
    return app.exec();
}
