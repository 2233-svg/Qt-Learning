// 学习目标：使用 QueuedConnection，让接收动作发生在主线程。
// 动手实验：将乘数从 3 改为 4，观察接收值与线程判断。
// 运行前预测：worker 的计算结果可以直接修改 GUI 吗？
// 验收：工作线程计算 21；接收回调确认在主线程。

#include "lesson_trace.hpp"

#include <QCoreApplication>
#include <QThread>
#include <QMetaObject>
#include <thread>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);
    std::thread worker([&]{
        const int result=7*3;
        QMetaObject::invokeMethod(&app,[&app,result]{
            lesson::step("主线程处理结果",{{"值",lesson::number(result)},
                {"主线程",lesson::yes(QThread::currentThread()==app.thread())}});app.quit();
        },Qt::QueuedConnection);
    });
    app.exec();worker.join();
}
