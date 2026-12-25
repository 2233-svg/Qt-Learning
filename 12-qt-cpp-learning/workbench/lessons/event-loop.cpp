// 学习目标：在事件循环前后观察排队任务，不用阻塞等待。
// 动手实验：把定时器改为 20ms；观察 enter、callback、exit 的顺序。
// 运行前预测：注册 singleShot 会马上执行回调吗？
// 验收：先出现进入事件循环，再执行回调，最后退出。

#include "lesson_trace.hpp"

#include <QCoreApplication>
#include <QTimer>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);int count=0;
    QTimer::singleShot(0,&app,[&]{++count;lesson::step("执行排队回调",{{"count",lesson::number(count)}});app.quit();});
    lesson::step("即将进入事件循环",{{"count",lesson::number(count)}});
    app.exec();lesson::step("事件循环返回",{{"count",lesson::number(count)}});
}
