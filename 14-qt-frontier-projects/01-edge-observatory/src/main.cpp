#include "mainwindow.h"
#include <QApplication>
int main(int argc, char* argv[])
{
    QApplication app(argc, argv);
    QCoreApplication::setApplicationName(QStringLiteral("Edge Observatory"));
    orbit::MainWindow window; window.show(); return app.exec();
}
