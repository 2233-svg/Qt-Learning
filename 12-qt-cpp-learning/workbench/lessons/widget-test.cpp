#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QPushButton>
#include <QSignalSpy>
#include <QTest>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QPushButton button("点我");
    button.setObjectName("testedButton");
    button.resize(150, 45);
    button.setEnabled(true);
    QSignalSpy clicks(&button, &QPushButton::clicked);
    lesson::widget("点击前：检查按钮的 enabled 属性", button);
    QTest::mouseClick(&button, Qt::LeftButton);
    lesson::check(clicks.size() == 1, "鼠标点击发出一次 clicked",
                  {{"信号次数", lesson::number(clicks.size())}, {"期望次数", "1"}});
}
