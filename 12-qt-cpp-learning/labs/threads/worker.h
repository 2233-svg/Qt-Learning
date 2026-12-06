#pragma once

#include <QObject>

class Worker final : public QObject
{
    Q_OBJECT
public slots:
    void doWork();

signals:
    void progress(int value);
    void finished();
};
