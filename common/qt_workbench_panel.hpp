#pragma once

#include <QDialog>
#include <QPushButton>
#include <QVBoxLayout>

// Keep supplementary views out of the work area while preserving their state.
inline QDialog* workbenchPanel(QWidget* owner, const QString& title, QWidget* view)
{
    auto* dialog = new QDialog(owner);
    dialog->setWindowTitle(title);
    dialog->resize(690, 485);
    auto* layout = new QVBoxLayout(dialog);
    layout->addWidget(view, 1);
    auto* close = new QPushButton(QStringLiteral("关闭"));
    layout->addWidget(close, 0, Qt::AlignRight);
    QObject::connect(close, &QPushButton::clicked, dialog, &QDialog::hide);
    return dialog;
}

inline void openWorkbenchPanel(QDialog* panel)
{
    panel->show();
    panel->raise();
    panel->activateWindow();
}
