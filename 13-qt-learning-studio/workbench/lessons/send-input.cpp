// 学习目标：用真实 textChanged 更新按钮可用性，发送入口再验证输入。
// 动手实验：将 text 改成只有空格，比较按钮可用与发送次数。
// 运行前预测：禁用按钮以后，业务入口还需要验证参数吗？
// 验收：默认正文使按钮可用，发送一次；空白输入不发送。

#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QHBoxLayout>
#include <QLineEdit>
#include <QPushButton>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QWidget composer;
    composer.setWindowTitle("消息输入");
    composer.resize(420, 76);
    auto* layout = new QHBoxLayout(&composer);
    QLineEdit input(&composer);
    input.setObjectName("messageInput");
    input.setPlaceholderText("输入消息");
    QPushButton send("发送", &composer);
    send.setObjectName("sendButton");
    send.setEnabled(false);
    layout->addWidget(&input, 1);
    layout->addWidget(&send);
    int sent = 0;
    QObject::connect(&input, &QLineEdit::textChanged, &send, [&](const QString& text) {
        send.setEnabled(!text.trimmed().isEmpty());
    });
    QObject::connect(&send, &QPushButton::clicked, &input, [&] {
        if (!input.text().trimmed().isEmpty())
            ++sent;
    });
    lesson::widget("空输入：发送按钮禁用", composer);
    const QString text="hello";
    input.setText(text);
    send.click();
    lesson::widget("输入后：对照文本内容和按钮状态", composer);
    lesson::step("发送交互",{{"按钮可用",lesson::yes(send.isEnabled())},{"发送次数",lesson::number(sent)}});
}
