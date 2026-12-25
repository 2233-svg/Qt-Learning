// 学习目标：用真实 textChanged 更新按钮可用性，发送入口再验证输入。
// 动手实验：将 text 改成只有空格，比较按钮可用与发送次数。
// 运行前预测：禁用按钮以后，业务入口还需要验证参数吗？
// 验收：默认正文使按钮可用，发送一次；空白输入不发送。

#include "lesson_trace.hpp"

#include <QApplication>
#include <QLineEdit>
#include <QPushButton>
int main(int argc,char** argv){
    QApplication app(argc,argv);QLineEdit input;QPushButton send;send.setEnabled(false);int sent=0;
    QObject::connect(&input,&QLineEdit::textChanged,&send,[&](const QString& text){send.setEnabled(!text.trimmed().isEmpty());});
    QObject::connect(&send,&QPushButton::clicked,&input,[&]{if(!input.text().trimmed().isEmpty())++sent;});
    const QString text="hello";input.setText(text);send.click();
    lesson::step("发送交互",{{"按钮可用",lesson::yes(send.isEnabled())},{"发送次数",lesson::number(sent)}});
}
