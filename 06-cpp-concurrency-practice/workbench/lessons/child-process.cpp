#include "concurrency_trace.hpp"

#include <QCoreApplication>
#include <QProcess>
#include <chrono>
#include <iostream>
#include <thread>

int main(int argc, char** argv)
{
    QCoreApplication app(argc, argv);
    const int childExit = 0;
    if (argc > 1) {
        lesson::threadEvent("子进程主线程", "运行中", "子进程启动");
        std::cout << "child ready\n" << std::flush;
        lesson::threadEvent("子进程主线程", "等待中", "模拟子进程的短暂等待");
        std::this_thread::sleep_for(std::chrono::milliseconds(700));
        lesson::threadEvent("子进程主线程", "即将退出", "返回退出码");
        return childExit;
    }
    QProcess process;
#ifdef Q_OS_WIN
    process.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif
    QByteArray output;
    const auto readPipe = [&] {
        while (process.canReadLine()) {
            const auto line = process.readLine();
            if (line.startsWith("TRACE "))
                std::cout << line.toStdString() << std::flush;
            else
                output += line;
        }
    };
    QObject::connect(&process, &QProcess::readyReadStandardOutput, &process, readPipe);
    lesson::threadEvent("父进程主线程", "运行中", "创建子进程");
    process.start(QCoreApplication::applicationFilePath(), {"--child"});
    if (!process.waitForStarted())
        return 1;
    const auto childPid = process.processId();
    lesson::threadEvent("父进程主线程", "等待中", "通过管道读取并等待子进程",
                        {{"子进程 PID", lesson::number(childPid)}});
    if (process.state() != QProcess::NotRunning && !process.waitForFinished(5000))
        return 1;
    readPipe();
    lesson::childExited(childPid, process.exitCode(), process.exitStatus() == QProcess::NormalExit,
                        output.trimmed().toStdString());
    lesson::threadEvent("父进程主线程", "运行中", "回收子进程后继续执行");
}
