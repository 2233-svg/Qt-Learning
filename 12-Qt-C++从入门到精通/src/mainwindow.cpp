#include "mainwindow.h"
#include "paintwidget.h"

#include <QAction>
#include <QFile>
#include <QFileDialog>
#include <QHBoxLayout>
#include <QHeaderView>
#include <QLabel>
#include <QPushButton>
#include <QLineEdit>
#include <QMenuBar>
#include <QMessageBox>
#include <QStandardItem>
#include <QStandardItemModel>
#include <QStatusBar>
#include <QTabWidget>
#include <QTableView>
#include <QTextStream>
#include <QToolBar>
#include <QVBoxLayout>

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("Qt C++ 学习路线 · 入门实验台"));
    resize(780, 540);

    auto *tabs = new QTabWidget(this);
    tabs->addTab(createBasicsPage(), QStringLiteral("01 控件与信号槽"));
    tabs->addTab(createModelViewPage(), QStringLiteral("02 Model/View"));
    tabs->addTab(createPaintingPage(), QStringLiteral("03 自定义绘制"));
    setCentralWidget(tabs);

    auto *fileMenu = menuBar()->addMenu(QStringLiteral("文件(&F)"));
    auto *openAction = fileMenu->addAction(QStringLiteral("打开任务…"));
    auto *saveAction = fileMenu->addAction(QStringLiteral("保存任务…"));
    connect(openAction, &QAction::triggered, this, &MainWindow::openTasks);
    connect(saveAction, &QAction::triggered, this, &MainWindow::saveTasks);

    auto *toolbar = addToolBar(QStringLiteral("文件"));
    toolbar->addAction(openAction);
    toolbar->addAction(saveAction);
    statusBar()->showMessage(QStringLiteral("Qt Widgets 就绪"));
}

QWidget *MainWindow::createBasicsPage()
{
    auto *page = new QWidget;
    auto *layout = new QVBoxLayout(page);
    auto *intro = new QLabel(QStringLiteral(
        "练习：创建 QWidget、使用布局管理器，并通过类型安全的 connect() 连接信号与槽。"));
    intro->setWordWrap(true);

    m_nameEdit = new QLineEdit;
    m_nameEdit->setPlaceholderText(QStringLiteral("输入你的名字"));
    auto *button = new QPushButton(QStringLiteral("问候"));
    m_greeting = new QLabel(QStringLiteral("结果显示在这里"));
    auto *row = new QHBoxLayout;
    row->addWidget(m_nameEdit, 1);
    row->addWidget(button);

    connect(button, &QPushButton::clicked, this, [this] {
        const QString name = m_nameEdit->text().trimmed();
        m_greeting->setText(name.isEmpty()
                                ? QStringLiteral("你好，Qt！")
                                : QStringLiteral("你好，%1！").arg(name));
    });
    connect(m_nameEdit, &QLineEdit::returnPressed, button, &QPushButton::click);

    layout->addWidget(intro);
    layout->addLayout(row);
    layout->addWidget(m_greeting);
    layout->addStretch();
    return page;
}

QWidget *MainWindow::createModelViewPage()
{
    auto *page = new QWidget;
    auto *layout = new QVBoxLayout(page);
    auto *intro = new QLabel(QStringLiteral(
        "练习：通过 QStandardItemModel 提供数据，由 QTableView 展示；双击单元格可编辑。"));
    intro->setWordWrap(true);

    m_model = new QStandardItemModel(0, 1, this);
    m_model->setHorizontalHeaderLabels({QStringLiteral("待办事项（双击可编辑）")});
    m_table = new QTableView;
    m_table->setModel(m_model);
    m_table->horizontalHeader()->setStretchLastSection(true);
    m_table->setSelectionBehavior(QAbstractItemView::SelectRows);

    m_taskEdit = new QLineEdit;
    m_taskEdit->setPlaceholderText(QStringLiteral("例如：完成 Qt 布局练习"));
    auto *addButton = new QPushButton(QStringLiteral("添加"));
    auto *row = new QHBoxLayout;
    row->addWidget(m_taskEdit, 1);
    row->addWidget(addButton);
    connect(addButton, &QPushButton::clicked, this, &MainWindow::addTask);
    connect(m_taskEdit, &QLineEdit::returnPressed, this, &MainWindow::addTask);

    layout->addWidget(intro);
    layout->addLayout(row);
    layout->addWidget(m_table, 1);
    return page;
}

QWidget *MainWindow::createPaintingPage()
{
    auto *page = new QWidget;
    auto *layout = new QVBoxLayout(page);
    auto *intro = new QLabel(QStringLiteral(
        "练习：查看 PaintWidget::paintEvent()，尝试修改颜色、画笔宽度和图形。"));
    intro->setWordWrap(true);
    layout->addWidget(intro);
    layout->addWidget(new PaintWidget, 1);
    return page;
}

void MainWindow::addTask()
{
    const QString task = m_taskEdit->text().trimmed();
    if (task.isEmpty())
        return;
    m_model->appendRow(new QStandardItem(task));
    m_taskEdit->clear();
    m_taskEdit->setFocus();
}

void MainWindow::openTasks()
{
    const QString path = QFileDialog::getOpenFileName(
        this, QStringLiteral("打开任务"), {}, QStringLiteral("文本文件 (*.txt);;所有文件 (*)"));
    if (path.isEmpty())
        return;
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        QMessageBox::warning(this, QStringLiteral("打开失败"), file.errorString());
        return;
    }
    m_model->removeRows(0, m_model->rowCount());
    QTextStream in(&file);
    while (!in.atEnd())
        m_model->appendRow(new QStandardItem(in.readLine()));
    statusBar()->showMessage(QStringLiteral("已载入：%1").arg(path), 3000);
}

void MainWindow::saveTasks()
{
    const QString path = QFileDialog::getSaveFileName(
        this, QStringLiteral("保存任务"), QStringLiteral("tasks.txt"),
        QStringLiteral("文本文件 (*.txt);;所有文件 (*)"));
    if (path.isEmpty())
        return;
    QFile file(path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        QMessageBox::warning(this, QStringLiteral("保存失败"), file.errorString());
        return;
    }
    QTextStream out(&file);
    for (int row = 0; row < m_model->rowCount(); ++row)
        out << m_model->item(row)->text() << Qt::endl;
    statusBar()->showMessage(QStringLiteral("已保存：%1").arg(path), 3000);
}
#include <QPushButton>



