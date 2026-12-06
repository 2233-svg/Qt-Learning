#include "mainwindow.h"

#include <QApplication>
#include <QCommandLineOption>
#include <QCommandLineParser>
#include <QFont>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QCoreApplication::setApplicationName("Qt Learning Studio");
    QCoreApplication::setApplicationVersion("0.1.0");

    QCommandLineParser parser;
    parser.setApplicationDescription(
        "A Qt Widgets learning workspace. Pass the Qt-Learning folder as --course-root.");
    parser.addHelpOption();
    parser.addVersionOption();

    const QCommandLineOption courseRootOption(
        {"r", "course-root"},
        "Open a course source folder in the materials browser.",
        "path");
    parser.addOption(courseRootOption);
    parser.process(app);

    QFont appFont = app.font();
    appFont.setPointSize(10);
    app.setFont(appFont);

    MainWindow window(parser.value(courseRootOption));
    window.show();
    return app.exec();
}
