#include "lesson_qt_trace.hpp"

#include <QAction>
#include <QApplication>
#include <QLabel>
#include <QMainWindow>
#include <QMenuBar>
#include <QStatusBar>
#include <QToolBar>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QMainWindow window;
    window.setWindowTitle("主窗口与动作");
    window.resize(400, 230);
    auto* content = new QLabel("等待操作", &window);
    content->setObjectName("contentLabel");
    content->setAlignment(Qt::AlignCenter);
    window.setCentralWidget(content);

    auto* menu = window.menuBar()->addMenu("文件");
    auto* toolbar = window.addToolBar("文件操作");
    auto* save = new QAction("保存", &window);
    save->setShortcut(QKeySequence::Save);
    menu->addAction(save);
    toolbar->addAction(save);
    QObject::connect(save, &QAction::triggered, &window, [&] {
        content->setText("已保存");
        window.statusBar()->showMessage("保存动作已触发");
    });

    window.statusBar()->showMessage("就绪");
    lesson::widget("触发前：菜单和工具栏共享同一个 QAction", window);
    save->trigger();
    lesson::widget("触发后：中央文本和状态栏同时更新", window);
    lesson::step("动作状态", {{"快捷键", save->shortcut().toString().toStdString()},
                              {"状态栏", window.statusBar()->currentMessage().toStdString()}});
}
