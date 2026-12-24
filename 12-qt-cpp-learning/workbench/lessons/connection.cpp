#include "lesson_trace.hpp"
#include "lesson_qt_trace.hpp"
#include <QApplication>
#include <QPushButton>
#include <QString>

int main()
{
    int argc = 1;
    char name[] = "exercise";
    char* argv[] = {name, nullptr};
    QApplication app(argc, argv);
    QPushButton button("待点击");
    button.resize(180, 48);
    QObject::connect(&button, &QPushButton::clicked, [&button] {
        button.setText("已收到 clicked 信号");
        lesson::widget("槽更新按钮文本之后", button);
    });
    lesson::widget("槽执行之前", button);
    button.click();
}
