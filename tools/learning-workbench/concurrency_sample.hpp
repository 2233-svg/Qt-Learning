#pragma once

#include <QList>
#include <QString>
#include <optional>

struct SampledProcess {
    qint64 pid = 0;
    qint64 parent = 0;
    QString name;
    QList<qint64> threads;
    std::optional<quint64> workingSet;
    std::optional<double> cpuPercent;
    quint64 created = 0;
    quint64 cpuTime = 0;
};

struct ConcurrencySample {
    qint64 elapsedMs = 0;
    QList<SampledProcess> processes;
};

ConcurrencySample sampleConcurrency(qint64 rootPid, qint64 elapsedMs, const ConcurrencySample* previous);
