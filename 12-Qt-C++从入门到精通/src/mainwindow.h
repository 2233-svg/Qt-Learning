#pragma once

#include <QMainWindow>

class QLineEdit;
class QLabel;
class QStandardItemModel;
class QTableView;

class MainWindow final : public QMainWindow
{
    Q_OBJECT
public:
    explicit MainWindow(QWidget *parent = nullptr);

private slots:
    void addTask();
    void openTasks();
    void saveTasks();

private:
    QWidget *createBasicsPage();
    QWidget *createModelViewPage();
    QWidget *createPaintingPage();

    QLineEdit *m_nameEdit = nullptr;
    QLabel *m_greeting = nullptr;
    QLineEdit *m_taskEdit = nullptr;
    QStandardItemModel *m_model = nullptr;
    QTableView *m_table = nullptr;
};
