#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QLabel>
#include <QListWidget>
#include <QPlainTextEdit>
#include <QSplitter>
#include <QVBoxLayout>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QSplitter shell(Qt::Horizontal);
    shell.setObjectName("studioShell");
    shell.setWindowTitle("学习工作台");

    auto* navigation = new QListWidget;
    navigation->setObjectName("navigation");
    navigation->addItems({"学习首页", "当前会话"});
    navigation->setMinimumWidth(110);
    shell.addWidget(navigation);

    auto* conversation = new QWidget;
    conversation->setObjectName("conversationPane");
    auto* stack = new QVBoxLayout(conversation);
    stack->addWidget(new QLabel("当前会话"));
    auto* input = new QPlainTextEdit;
    input->setObjectName("composer");
    input->setPlaceholderText("输入学习问题");
    stack->addWidget(input, 1);
    shell.addWidget(conversation);

    auto* materials = new QListWidget;
    materials->setObjectName("materials");
    materials->addItems({"01 环境", "02 布局", "03 信号槽"});
    materials->setMinimumWidth(125);
    shell.addWidget(materials);
    shell.setChildrenCollapsible(false);

    shell.resize(620, 290);
    shell.setSizes({120, 350, 150});
    lesson::widget("三栏初始宽度", shell);
    shell.setSizes({175, 265, 180});
    lesson::widget("调整分栏后：检查输入框和资料栏的 geometry", shell);
}
