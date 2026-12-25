#pragma once

#include "concurrency_sample.hpp"

#include <QElapsedTimer>
#include <QHash>
#include <QJsonObject>
#include <QTimer>
#include <QWidget>
#include <functional>

class QLabel;
class QListWidget;
class QTreeWidget;
class ConcurrencyMetric;

class ConcurrencyView final : public QWidget {
public:
    explicit ConcurrencyView(std::function<void(int)> selectEvent, QWidget* parent = nullptr);
    void clear();
    void start(qint64 pid);
    void append(const QJsonObject& frame);
    void followLive();
    void finish(int exitCode, bool normalExit, bool cancelled);
    void showEvent(int index);

private:
    struct Event {
        qint64 elapsedMs;
        QJsonObject frame;
    };

    void takeSample();
    void render(int index, bool follow);
    void showMetrics(qint64 cutoff);

    QTreeWidget* tree_;
    QLabel* sampleInfo_;
    QListWidget* timeline_;
    QLabel* detail_;
    ConcurrencyMetric* cpu_ = nullptr;
    ConcurrencyMetric* memory_ = nullptr;
    QElapsedTimer clock_;
    QTimer sampleTimer_;
    QList<ConcurrencySample> samples_;
    QList<Event> events_;
    QHash<qint64, bool> systemThreadsExpanded_;
    qint64 rootPid_ = 0;
    QString exitState_;
};
