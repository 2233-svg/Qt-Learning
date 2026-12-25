#include "concurrency_view.hpp"

#include <QColor>
#include <QHeaderView>
#include <QJsonArray>
#include <QLabel>
#include <QListWidget>
#include <QMap>
#include <QPainter>
#include <QScrollBar>
#include <QSet>
#include <QSignalBlocker>
#include <QTreeWidget>
#include <QTreeWidgetItemIterator>
#include <QVBoxLayout>
#include <algorithm>
#include <cmath>

namespace {
constexpr double mebibyte = 1024.0 * 1024.0;
const QString unavailable = QStringLiteral("—");

QString number(double value, const QString& unit)
{
    return QString::number(value, 'f', 1) + unit;
}

QColor stateColor(const QString& state)
{
    if (state.contains(QStringLiteral("异常")))
        return QColor("#ff9eac");
    if (state.contains(QStringLiteral("等待")) || state.contains(QStringLiteral("持锁")))
        return QColor("#f1cc88");
    if (state.contains(QStringLiteral("停止")))
        return QColor("#f9ab88");
    if (state.contains(QStringLiteral("退出")))
        return QColor("#afbbdc");
    return QColor("#91e2bf");
}

struct ProcessRow {
    const SampledProcess* sample = nullptr;
    std::optional<int> exitCode;
    bool crashed = false;
    QMap<qint64, QPair<QString, QString>> threads;
};
}

class ConcurrencyMetric final : public QWidget {
public:
    ConcurrencyMetric(QString title, QString unit, QColor line, double scaleStep)
        : title_(std::move(title)), unit_(std::move(unit)), line_(line), scaleStep_(scaleStep)
    {
        setFixedHeight(83);
        setAccessibleName(title_);
    }

    void setSeries(QList<QPointF> series, bool available)
    {
        series_ = std::move(series);
        value_ = available && !series_.isEmpty() ? number(series_.constLast().y(), unit_) : unavailable;
        setAccessibleDescription(value_);
        update();
    }

private:
    void paintEvent(QPaintEvent*) override
    {
        QPainter painter(this);
        painter.setRenderHint(QPainter::Antialiasing);
        painter.setPen(QColor("#405875"));
        painter.setBrush(QColor("#202c3e"));
        painter.drawRoundedRect(rect().adjusted(0, 0, -1, -1), 5, 5);
        const QRectF banner(9, 4, width() - 18, 20);
        painter.setPen(QColor("#e4eeff"));
        painter.drawText(banner, Qt::AlignLeft | Qt::AlignVCenter, title_);
        painter.setPen(line_);
        painter.drawText(banner, Qt::AlignRight | Qt::AlignVCenter, value_);

        const QRectF area(10, 29, width() - 20, height() - 39);
        painter.setPen(QColor("#384d67"));
        for (int line = 0; line <= 3; ++line) {
            const auto y = area.top() + area.height() * line / 3;
            painter.drawLine(QPointF(area.left(), y), QPointF(area.right(), y));
        }
        if (series_.isEmpty())
            return;
        const auto peak = std::ranges::max_element(series_, {}, &QPointF::y)->y();
        const double maximum = qMax(scaleStep_, std::ceil(peak / scaleStep_) * scaleStep_);
        const auto end = qMax(1000.0, series_.constLast().x());
        QPolygonF curve;
        for (const auto& point : std::as_const(series_)) {
            curve.append({area.left() + point.x() * area.width() / end,
                          area.bottom() - point.y() * area.height() / maximum});
        }
        painter.setPen(QPen(line_, 2));
        painter.drawPolyline(curve);
        painter.setBrush(line_);
        painter.drawEllipse(curve.constLast(), 2.3, 2.3);
    }

    QString title_;
    QString unit_;
    QColor line_;
    double scaleStep_;
    QList<QPointF> series_;
    QString value_ = unavailable;
};

ConcurrencyView::ConcurrencyView(std::function<void(int)> selectEvent, QWidget* parent) : QWidget(parent)
{
    setObjectName(QStringLiteral("concurrencyMonitor"));
    setMinimumWidth(425);
    auto* layout = new QVBoxLayout(this);
    layout->setContentsMargins(0, 0, 0, 0);
    layout->setSpacing(6);
#ifdef Q_OS_WIN
    auto* charts = new QHBoxLayout;
    cpu_ = new ConcurrencyMetric(QStringLiteral("CPU · 进程树"), QStringLiteral("%"), QColor("#77bdfb"), 5);
    cpu_->setObjectName(QStringLiteral("concurrencyCpu"));
    cpu_->setToolTip(QStringLiteral("Windows 进程 CPU 时间增量 ÷ 采样间隔 ÷ 逻辑处理器数。曲线纵轴随采样峰值调整。"));
    memory_ = new ConcurrencyMetric(QStringLiteral("内存 · 工作集"), QStringLiteral(" MiB"), QColor("#a3e395"), 4);
    memory_->setObjectName(QStringLiteral("concurrencyMemory"));
    memory_->setToolTip(QStringLiteral("本练习进程工作集之和。进程之间的共享内存页可能重复计入。"));
    charts->addWidget(cpu_, 1);
    charts->addWidget(memory_, 1);
    layout->addLayout(charts);
#endif

    sampleInfo_ = new QLabel;
    sampleInfo_->setObjectName(QStringLiteral("concurrencySampleInfo"));
    sampleInfo_->setToolTip(QStringLiteral("系统快照只计入采样时仍存在的进程和线程。树中还保留代码曾观测到的线程。"));
    layout->addWidget(sampleInfo_);
    tree_ = new QTreeWidget;
    tree_->setObjectName(QStringLiteral("concurrencyTree"));
    tree_->setAccessibleName(QStringLiteral("进程与线程"));
    tree_->setHeaderLabels({QStringLiteral("进程 / 线程"), QStringLiteral("PID / TID"),
                            QStringLiteral("状态"), QStringLiteral("CPU / 内存")});
    tree_->setIndentation(13);
    tree_->setUniformRowHeights(true);
    tree_->setAlternatingRowColors(true);
    tree_->setSelectionMode(QAbstractItemView::NoSelection);
    tree_->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    tree_->setMinimumHeight(122);
    tree_->header()->setMinimumSectionSize(62);
    tree_->header()->setStretchLastSection(false);
    tree_->header()->setSectionResizeMode(0, QHeaderView::Stretch);
    tree_->setColumnWidth(1, 83);
    tree_->setColumnWidth(2, 118);
    tree_->setColumnWidth(3, 107);
    const auto rememberThreadGroup = [this](const QTreeWidgetItem* item) {
        const auto pid = item->data(0, Qt::UserRole + 1).toLongLong();
        if (pid > 0)
            systemThreadsExpanded_[pid] = item->isExpanded();
    };
    connect(tree_, &QTreeWidget::itemExpanded, this, rememberThreadGroup);
    connect(tree_, &QTreeWidget::itemCollapsed, this, rememberThreadGroup);
    layout->addWidget(tree_, 3);

    auto* title = new QLabel(QStringLiteral("事件时间线"));
    title->setObjectName(QStringLiteral("concurrencyTimelineTitle"));
    layout->addWidget(title);
    timeline_ = new QListWidget;
    timeline_->setObjectName(QStringLiteral("concurrencyTimeline"));
    timeline_->setAccessibleName(title->text());
    timeline_->setToolTip(QStringLiteral("时间是工作台收到事件的时刻。同批到达的事件按输出顺序排列。"));
    timeline_->setUniformItemSizes(true);
    timeline_->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    timeline_->setMinimumHeight(92);
    layout->addWidget(timeline_, 2);
    detail_ = new QLabel;
    detail_->setObjectName(QStringLiteral("concurrencyEventDetail"));
    detail_->setTextFormat(Qt::PlainText);
    detail_->setWordWrap(true);
    detail_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    layout->addWidget(detail_);

    setStyleSheet(QStringLiteral(R"css(
        QTreeWidget#concurrencyTree, QListWidget#concurrencyTimeline {
            background: #1b2432; alternate-background-color: #243042;
            border: 1px solid #405875; border-radius: 4px;
            selection-background-color: #345d86; selection-color: #ffffff;
        }
        #concurrencyTree QHeaderView::section {
            background: #2b3b53; color: #bcdbff;
            border: none; padding: 5px 4px; font-weight: 600;
        }
        #concurrencyTree::item, #concurrencyTimeline::item { padding: 4px 2px; }
        #concurrencyTimeline::item:selected { background: #345d86; color: #ffffff; }
        #concurrencyTimelineTitle, #concurrencySampleInfo { color: #bcdbff; font-weight: 600; }
        #concurrencyEventDetail { color: #e5efff; background: #25344a; padding: 6px; border-radius: 4px; }
    )css"));
    connect(timeline_, &QListWidget::currentRowChanged, this, [selectEvent](int index) {
        if (index >= 0)
            selectEvent(index);
    });
    sampleTimer_.setInterval(125);
    connect(&sampleTimer_, &QTimer::timeout, this, &ConcurrencyView::takeSample);
    clear();
}

void ConcurrencyView::clear()
{
    sampleTimer_.stop();
    clock_.invalidate();
    rootPid_ = 0;
    exitState_.clear();
    samples_.clear();
    events_.clear();
    systemThreadsExpanded_.clear();
    sampleInfo_->setText(QStringLiteral("本节进程树"));
    tree_->clear();
    timeline_->clear();
    detail_->setText(QStringLiteral("运行本节后，这里显示练习进程、线程和执行事件。"));
    detail_->setToolTip({});
    showMetrics(0);
}

void ConcurrencyView::start(qint64 pid)
{
    rootPid_ = pid;
    clock_.start();
    takeSample();
    sampleTimer_.start();
}

void ConcurrencyView::append(const QJsonObject& frame)
{
    const qint64 elapsed = clock_.isValid() ? clock_.elapsed() : 0;
    events_.append({elapsed, frame});
    const auto actor = frame.value("actor").toString();
    const auto event = frame.value("message").toString();
    const auto state = frame.value("state").toString();
    const auto text = actor.isEmpty() ? event : actor + QStringLiteral(" · ") + event;
    auto* item = new QListWidgetItem(QStringLiteral("+%1 ms   %2").arg(elapsed).arg(text.left(155)), timeline_);
    item->setToolTip(text.left(500));
    if (!state.isEmpty())
        item->setForeground(stateColor(state));
}

void ConcurrencyView::finish(int exitCode, bool normalExit, bool cancelled)
{
    sampleTimer_.stop();
    exitState_ = cancelled ? QStringLiteral("已停止") : normalExit
        ? QStringLiteral("已退出 (%1)").arg(exitCode) : QStringLiteral("异常退出");
    render(events_.size() - 1, true);
}

void ConcurrencyView::followLive()
{
    render(events_.size() - 1, true);
}

void ConcurrencyView::showEvent(int index)
{
    render(index, index == events_.size() - 1);
}

void ConcurrencyView::takeSample()
{
    if (cpu_) {
        const auto sample = sampleConcurrency(rootPid_, clock_.elapsed(), samples_.isEmpty() ? nullptr : &samples_.constLast());
        if (!sample.processes.isEmpty())
            samples_.append(sample);
    }
    render(events_.size() - 1, true);
}

void ConcurrencyView::render(int index, bool follow)
{
    if (rootPid_ <= 0)
        return;
    const bool hasEvent = index >= 0 && index < events_.size();
    const auto cutoff = follow || !hasEvent ? clock_.elapsed() : events_.at(index).elapsedMs;
    const auto after = std::ranges::upper_bound(samples_, cutoff, {}, &ConcurrencySample::elapsedMs);
    const auto* sample = after == samples_.cbegin() ? nullptr : &*std::prev(after);
    QMap<qint64, ProcessRow> processes;
    processes[rootPid_];
    if (sample) {
        qsizetype threadCount = 0;
        for (const auto& proc : sample->processes) {
            threadCount += proc.threads.size();
            auto& row = processes[proc.pid];
            row.sample = &proc;
            for (const auto tid : proc.threads)
                row.threads[tid].second = QStringLiteral("采样存活");
        }
        sampleInfo_->setText(QStringLiteral("系统快照 +%1 ms  ·  %2 个进程 / %3 个线程")
                                 .arg(sample->elapsedMs).arg(sample->processes.size()).arg(threadCount));
    } else {
        sampleInfo_->setText(QStringLiteral("本节进程树 · 根据代码观测"));
    }
    for (int i = 0; i <= index; ++i) {
        const auto& frame = events_.at(i).frame;
        const auto pid = frame.value("pid").toInteger();
        if (pid <= 0)
            continue;
        auto& row = processes[pid];
        const auto tid = frame.value("tid").toInteger();
        if (tid > 0)
            row.threads[tid] = {frame.value("actor").toString(), frame.value("state").toString()};
        if (frame.contains("exitCode")) {
            row.exitCode = frame.value("exitCode").toInt();
            row.crashed = frame.value("crashed").toBool();
        }
    }

    QSet<qint64> collapsed;
    for (QTreeWidgetItemIterator item(tree_); *item; ++item) {
        const auto pid = (*item)->data(0, Qt::UserRole).toLongLong();
        if (pid && (*item)->childCount() > 0 && !(*item)->isExpanded())
            collapsed.insert(pid);
    }
    const auto scroll = tree_->verticalScrollBar()->value();
    const QSignalBlocker treeUpdates(tree_);
    tree_->clear();
    QHash<qint64, QTreeWidgetItem*> processItems;
    QHash<qint64, QTreeWidgetItem*> systemThreads;
    QMultiMap<qint64, qint64> parents;
    for (auto it = processes.cbegin(); it != processes.cend(); ++it) {
        const auto pid = it.key();
        const auto& process = it.value();
        const bool root = pid == rootPid_;
        const auto parent = process.sample ? process.sample->parent : 0;
        if (!root)
            parents.insert(processes.contains(parent) && parent != pid ? parent : rootPid_, pid);
        const auto label = root ? QStringLiteral("练习进程") : QStringLiteral("子进程");
        QString state = process.sample ? QStringLiteral("采样存活") : QStringLiteral("已观测");
        if (root && follow && !exitState_.isEmpty())
            state = exitState_;
        else if (process.crashed)
            state = QStringLiteral("异常退出");
        else if (process.exitCode)
            state = QStringLiteral("已退出 (%1)").arg(*process.exitCode);
        const auto cpu = process.sample && process.sample->cpuPercent
            ? number(*process.sample->cpuPercent, QStringLiteral("%")) : unavailable;
        const auto memory = process.sample && process.sample->workingSet
            ? number(*process.sample->workingSet / mebibyte, QStringLiteral(" MiB")) : unavailable;
        auto* item = new QTreeWidgetItem({label, QString::number(pid), state, cpu + QStringLiteral(" / ") + memory});
        item->setData(0, Qt::UserRole, pid);
        item->setForeground(2, process.exitCode.value_or(0) != 0 && !process.crashed
                                    ? QColor("#f9ab88") : stateColor(state));
        if (process.sample)
            item->setToolTip(0, label + QStringLiteral(" · ") + process.sample->name);
        processItems.insert(pid, item);
    }
    for (auto it = processes.cbegin(); it != processes.cend(); ++it) {
        const auto& threads = it->threads;
        auto* parent = processItems.value(it.key());
        int observed = 0;
        QTreeWidgetItem* systemGroup = nullptr;
        for (auto thread = threads.cbegin(); thread != threads.cend(); ++thread) {
            const auto& [name, state] = thread.value();
            auto* row = new QTreeWidgetItem({name.isEmpty() ? QStringLiteral("系统枚举线程") : name,
                                             QString::number(thread.key()), state, unavailable});
            if (name.isEmpty()) {
                if (!systemGroup)
                    systemGroup = new QTreeWidgetItem(parent);
                systemGroup->addChild(row);
            } else {
                parent->insertChild(observed++, row);
            }
            row->setForeground(2, stateColor(state));
            row->setToolTip(2, name.isEmpty() ? QStringLiteral("Windows 在这一采样中枚举到此线程。")
                                            : QStringLiteral("练习代码最后一次记录的状态。"));
        }
        if (systemGroup) {
            systemGroup->setText(0, QStringLiteral("其他线程 (%1)").arg(systemGroup->childCount()));
            systemGroup->setData(0, Qt::UserRole + 1, it.key());
            systemThreads.insert(it.key(), systemGroup);
        }
    }
    for (auto it = parents.cbegin(); it != parents.cend(); ++it)
        processItems.value(it.key())->addChild(processItems.value(it.value()));
    tree_->addTopLevelItem(processItems.value(rootPid_));
    for (auto it = processItems.cbegin(); it != processItems.cend(); ++it)
        it.value()->setExpanded(!collapsed.contains(it.key()));
    for (auto it = systemThreads.cbegin(); it != systemThreads.cend(); ++it)
        it.value()->setExpanded(systemThreadsExpanded_.value(it.key(), false));
    tree_->verticalScrollBar()->setValue(scroll);

    if (hasEvent) {
        const QSignalBlocker guard(timeline_);
        timeline_->setCurrentRow(index);
        const auto& frame = events_.at(index).frame;
        QStringList values;
        for (const auto& value : frame.value("rows").toArray()) {
            const auto pair = value.toArray();
            if (pair.size() == 2)
                values.append(pair.at(0).toString() + QStringLiteral(" = ") + pair.at(1).toString());
        }
        const auto description = frame.value("message").toString();
        const auto detail = values.isEmpty() ? description : description + QStringLiteral("   ·   ") + values.join(QStringLiteral("   |   "));
        detail_->setText(detail.left(240));
        detail_->setToolTip(detail.left(1000).toHtmlEscaped());
    } else {
        detail_->setText(exitState_.isEmpty() ? QStringLiteral("正在采集系统信息和代码事件…") : exitState_);
    }
    showMetrics(cutoff);
}

void ConcurrencyView::showMetrics(qint64 cutoff)
{
    if (!cpu_)
        return;
    QList<QPointF> cpuSeries, memorySeries;
    bool cpuAvailable = false, memoryAvailable = false;
    for (const auto& sample : std::as_const(samples_)) {
        if (sample.elapsedMs > cutoff)
            break;
        double cpu = 0, memory = 0;
        cpuAvailable = memoryAvailable = false;
        for (const auto& process : sample.processes) {
            if (process.cpuPercent) {
                cpu += *process.cpuPercent;
                cpuAvailable = true;
            }
            if (process.workingSet) {
                memory += *process.workingSet / mebibyte;
                memoryAvailable = true;
            }
        }
        if (cpuAvailable)
            cpuSeries.append({static_cast<double>(sample.elapsedMs), qMin(cpu, 100.0)});
        if (memoryAvailable)
            memorySeries.append({static_cast<double>(sample.elapsedMs), memory});
    }
    cpu_->setSeries(std::move(cpuSeries), cpuAvailable);
    memory_->setSeries(std::move(memorySeries), memoryAvailable);
}
