#pragma once
#include <QObject>
#include <QThread>
#include <QStringList>
#include <atomic>
#include <memory>

class ImportWorker : public QObject {
    Q_OBJECT
public:
    ImportWorker(QStringList titles, std::shared_ptr<std::atomic_bool> cancel)
        : titles_(std::move(titles)), cancel_(std::move(cancel)) {}
public slots:
    void execute();
signals:
    void item(QString title);
    void progress(int count);
    void done(bool cancelled);
private:
    QStringList titles_;
    std::shared_ptr<std::atomic_bool> cancel_;
};
class ImportController : public QObject {
    Q_OBJECT
public:
    using QObject::QObject;
    ~ImportController() override;
    bool start(const QStringList& titles, std::shared_ptr<std::atomic_bool> cancellation = {});
    void cancel();
    bool busy() const { return thread_ != nullptr; }
signals:
    void item(QString title);
    void progress(int count);
    void completed(bool cancelled);
    void busyChanged(bool busy);
private:
    QThread* thread_ = nullptr;
    std::shared_ptr<std::atomic_bool> cancellation_;
};
