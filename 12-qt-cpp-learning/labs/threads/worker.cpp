#include "worker.h"

#include <QThread>

void Worker::doWork()
{
    for (int value = 0; value <= 100; value += 10) {
        if (QThread::currentThread()->isInterruptionRequested())
            break;
        QThread::msleep(80); // 仅作练习：模拟耗时工作，真实任务应等待 I/O/计算
        emit progress(value);
    }
    emit finished();
}
