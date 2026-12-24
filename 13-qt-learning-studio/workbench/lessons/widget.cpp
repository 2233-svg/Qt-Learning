#include "lesson_trace.hpp"
#include "lesson_qt_trace.hpp"
#include <QApplication>
#include <QMainWindow>

int main()
{
    int argc = 1;
    char name[] = "exercise";
    char* argv[] = {name, nullptr};
    QApplication app(argc, argv);
    QMainWindow window;
    window.setWindowTitle("学习工作台");
    window.resize(640, 360);
    lesson::step("空窗口", {{"标题", window.windowTitle().toStdString()},
        {"宽度", lesson::number(window.width())}, {"高度", lesson::number(window.height())}});
    window.setStyleSheet("background: #3d4450;");
    lesson::widget("窗口内容的离屏预览", window);
}
