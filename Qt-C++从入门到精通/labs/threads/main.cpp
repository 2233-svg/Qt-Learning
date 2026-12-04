#include "worker.h"

#include <QApplication>
#include <QLabel>
#include <QProgressBar>
#include <QPushButton>
#include <QThread>
#include <QVBoxLayout>
#include <QWidget>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QWidget window;
    window.setWindowTitle(QStringLiteral("Qt Threads：工作对象模式"));
    auto *layout = new QVBoxLayout(&window);
    auto *status = new QLabel(QStringLiteral("后台工作线程尚未启动"));
    auto *progress = new QProgressBar;
    auto *start = new QPushButton(QStringLiteral("启动工作线程"));
    layout->addWidget(status);
    layout->addWidget(progress);
    layout->addWidget(start);

    QThread thread; // 存活到 app.exec() 返回之后，避免窗口关闭时销毁仍在运行的 QThread。
    auto *worker = new Worker;
    worker->moveToThread(&thread);
    QObject::connect(start, &QPushButton::clicked, &window, [&thread, worker, start] {
        if (!thread.isRunning()) {
            start->setEnabled(false);
            thread.start();
            QMetaObject::invokeMethod(worker, &Worker::doWork, Qt::QueuedConnection);
        }
    });
    QObject::connect(worker, &Worker::progress, progress, &QProgressBar::setValue);
    QObject::connect(worker, &Worker::progress, status, [status](int value) {
        status->setText(QStringLiteral("工作线程报告进度：%1%").arg(value));
    });
    QObject::connect(worker, &Worker::finished, &thread, &QThread::quit);
    QObject::connect(&thread, &QThread::finished, worker, &QObject::deleteLater);
    QObject::connect(&thread, &QThread::finished, status, [status] {
        status->setText(QStringLiteral("后台任务完成"));
    });

    window.resize(420, 160);
    window.show();
    const int result = app.exec();
    if (thread.isRunning()) {
        thread.requestInterruption();
        thread.quit();
        thread.wait();
    }
    return result;
}

