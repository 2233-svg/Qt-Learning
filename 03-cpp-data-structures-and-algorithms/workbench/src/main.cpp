#include "mainwindow.hpp"

#include <QApplication>
#include <QPalette>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QApplication::setStyle(QStringLiteral("Fusion"));
    QPalette palette = app.palette();
    palette.setColor(QPalette::Window, QColor("#242937"));
    palette.setColor(QPalette::WindowText, QColor("#edf4ff"));
    palette.setColor(QPalette::Base, QColor("#1c2330"));
    palette.setColor(QPalette::Text, QColor("#edf4ff"));
    palette.setColor(QPalette::Button, QColor("#2a3244"));
    palette.setColor(QPalette::ButtonText, QColor("#edf4ff"));
    palette.setColor(QPalette::Highlight, QColor("#345677"));
    palette.setColor(QPalette::HighlightedText, QColor("#ffffff"));
    palette.setColor(QPalette::ToolTipBase, QColor("#2a3244"));
    palette.setColor(QPalette::ToolTipText, QColor("#edf4ff"));
    QApplication::setPalette(palette);

    MainWindow window;
    window.show();
    return app.exec();
}
