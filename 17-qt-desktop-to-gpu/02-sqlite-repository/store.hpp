#pragma once
#include <QSqlDatabase>
#include <QString>
#include <QStringList>
#include <QThread>
#include <QVector>

struct StoredTask { qint64 id; QString title; QString key; bool done; };
class TaskStore {
public:
    explicit TaskStore(const QString& path);
    ~TaskStore();
    TaskStore(const TaskStore&) = delete;
    TaskStore& operator=(const TaskStore&) = delete;
    StoredTask create(const QString& title, const QString& request_key);
    QVector<StoredTask> list() const;
    void insertBatch(const QStringList& titles);
    int version() const;
private:
    void checkThread() const;
    void cleanup();
    void migrate();
    QString connection_name_;
    QSqlDatabase database_;
    Qt::HANDLE owner_;
};
