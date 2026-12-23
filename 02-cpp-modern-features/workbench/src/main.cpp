#include "mainwindow.hpp"

#include <QApplication>
#include <QCoreApplication>
#include <QPalette>
#include <QStyleHints>

int main(int argc, char* argv[])
{
    QApplication app(argc, argv);
    QApplication::setStyle(QStringLiteral("Fusion"));
#if QT_VERSION >= QT_VERSION_CHECK(6, 8, 0)
    app.styleHints()->setColorScheme(Qt::ColorScheme::Dark);
#endif

    QPalette palette = app.palette();
    palette.setColor(QPalette::Window, QColor("#252526"));
    palette.setColor(QPalette::WindowText, QColor("#e0e0e5"));
    palette.setColor(QPalette::Base, QColor("#1e1e1e"));
    palette.setColor(QPalette::AlternateBase, QColor("#252526"));
    palette.setColor(QPalette::Text, QColor("#e0e0e5"));
    palette.setColor(QPalette::Button, QColor("#333337"));
    palette.setColor(QPalette::ButtonText, QColor("#e0e0e5"));
    palette.setColor(QPalette::Mid, QColor("#46464a"));
    palette.setColor(QPalette::Dark, QColor("#3f3f46"));
    palette.setColor(QPalette::Highlight, QColor("#3c3c52"));
    palette.setColor(QPalette::HighlightedText, QColor("#ffffff"));
    palette.setColor(QPalette::PlaceholderText, QColor("#a0a0aa"));
    palette.setColor(QPalette::ToolTipBase, QColor("#333337"));
    palette.setColor(QPalette::ToolTipText, QColor("#e0e0e5"));
    palette.setColor(QPalette::Disabled, QPalette::Text, QColor("#85858e"));
    palette.setColor(QPalette::Disabled, QPalette::ButtonText, QColor("#85858e"));
    QApplication::setPalette(palette);

    QCoreApplication::setApplicationName(QStringLiteral("Modern C++ Workbench"));
    QCoreApplication::setOrganizationName(QStringLiteral("QtLearning"));

    WorkbenchWindow window;
    window.show();
    return app.exec();
}
