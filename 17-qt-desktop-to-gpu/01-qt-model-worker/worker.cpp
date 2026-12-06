#include "worker.hpp"

void ImportWorker::execute()
{
    int count = 0;
    for (const auto& title : titles_) {
        if (cancel_->load()) { emit done(true); return; }
        // Only the worker waits. The GUI remains in its event loop.
        QThread::msleep(15);
        if (cancel_->load()) { emit done(true); return; }
        emit item(title); emit progress(++count);
    }
    emit done(false);
}
bool ImportController::start(const QStringList& titles, std::shared_ptr<std::atomic_bool> cancellation)
{
    if (busy() || titles.size() > 100) return false;
    cancellation_ = cancellation ? std::move(cancellation) : std::make_shared<std::atomic_bool>(false);
    auto* thread = new QThread(this);
    auto* worker = new ImportWorker(titles, cancellation_);
    worker->moveToThread(thread);
    thread_ = thread;
    connect(thread, &QThread::started, worker, &ImportWorker::execute);
    connect(worker, &ImportWorker::item, this, &ImportController::item);
    connect(worker, &ImportWorker::progress, this, &ImportController::progress);
    connect(worker, &ImportWorker::done, this, &ImportController::completed);
    // quit is thread-safe; a direct connection also permits a safe destructor wait.
    connect(worker, &ImportWorker::done, thread, &QThread::quit, Qt::DirectConnection);
    connect(thread, &QThread::finished, worker, &QObject::deleteLater);
    connect(thread, &QThread::finished, this, [this, thread] {
        thread_ = nullptr; emit busyChanged(false); thread->deleteLater();
    });
    emit busyChanged(true); thread->start(); return true;
}
void ImportController::cancel() { if (cancellation_) cancellation_->store(true); }
ImportController::~ImportController()
{
    cancel();
    if (thread_) { thread_->quit(); thread_->wait(); }
}
