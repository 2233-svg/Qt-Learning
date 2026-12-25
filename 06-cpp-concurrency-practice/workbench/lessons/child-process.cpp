// 学习目标：启动本程序的子进程模式，通过管道收集输出并等待退出。
// 动手实验：把 childExit 改成 3，观察父进程收到的退出码。
// 运行前预测：启动成功是否等于任务执行成功？
// 验收：默认收到 child ready 与退出码 0；改成 3 后父进程仍能获取输出与失败状态。

#include "lesson_trace.hpp"

#include <QCoreApplication>
#include <QProcess>
#include <iostream>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);const int childExit=0;
    if(argc>1){std::cout<<"child ready\n";return childExit;}
    QProcess process;
#ifdef Q_OS_WIN
    process.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* options){options->flags|=CREATE_NO_WINDOW;});
#endif
    process.start(QCoreApplication::applicationFilePath(),{"--child"});
    if(!process.waitForFinished(5000))return 1;
    lesson::step("等待与管道结果",{{"输出",process.readAllStandardOutput().trimmed().toStdString()},
        {"退出码",lesson::number(process.exitCode())}});
}
