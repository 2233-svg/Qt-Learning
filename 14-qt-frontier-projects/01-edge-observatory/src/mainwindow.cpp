#include "mainwindow.h"
#include <QColor>
#include <QDateTime>
#include <QHeaderView>
#include <QLabel>
#include <QPainter>
#include <QPainterPath>
#include <QPushButton>
#include <QRandomGenerator>
#include <QTableView>
#include <QVBoxLayout>
#include <QHBoxLayout>
#include <cmath>
namespace orbit {
TelemetryModel::TelemetryModel(QObject* parent) : QAbstractTableModel(parent) {}
int TelemetryModel::rowCount(const QModelIndex& parent) const { return parent.isValid() ? 0 : m_readings.size(); }
int TelemetryModel::columnCount(const QModelIndex& parent) const { return parent.isValid() ? 0 : 3; }
QVariant TelemetryModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_readings.size()) return {};
    const Reading& r = m_readings.at(index.row());
    if (role == Qt::BackgroundRole && r.anomaly) return QColor(74, 31, 42);
    if (role == Qt::ForegroundRole && r.anomaly) return QColor(255, 184, 190);
    if (role != Qt::DisplayRole) return {};
    switch (index.column()) {
    case 0: return QDateTime::fromMSecsSinceEpoch(r.timestampMs).toString("HH:mm:ss.zzz");
    case 1: return QStringLiteral("edge-sensor-01");
    case 2: return QString::number(r.value, 'f', 2) + QStringLiteral(" °C");
    default: return {};
    }
}
QVariant TelemetryModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (role != Qt::DisplayRole || orientation != Qt::Horizontal) return {};
    if (section == 0) return QStringLiteral("时间");
    if (section == 1) return QStringLiteral("设备");
    if (section == 2) return QStringLiteral("温度");
    return {};
}
void TelemetryModel::append(Reading reading)
{
    constexpr int capacity = 240;
    if (m_readings.size() == capacity) {
        beginRemoveRows({}, 0, 0); m_readings.removeFirst(); endRemoveRows();
    }
    const int row = m_readings.size();
    beginInsertRows({}, row, row); m_readings.append(reading); endInsertRows();
}
const QVector<Reading>& TelemetryModel::readings() const { return m_readings; }
TrendWidget::TrendWidget(const TelemetryModel* model, QWidget* parent) : QWidget(parent), m_model(model)
{
    setMinimumHeight(190);
    setSizePolicy(QSizePolicy::Expanding, QSizePolicy::Expanding);
    connect(model, &QAbstractItemModel::rowsInserted, this, [this] { update(); });
    connect(model, &QAbstractItemModel::rowsRemoved, this, [this] { update(); });
}
void TrendWidget::paintEvent(QPaintEvent*)
{
    QPainter painter(this); painter.setRenderHint(QPainter::Antialiasing);
    painter.fillRect(rect(), QColor(19, 25, 36));
    const QRectF area = QRectF(rect()).adjusted(18, 16, -18, -20);
    painter.setPen(QColor(57, 68, 86));
    for (int i = 0; i <= 4; ++i) {
        const qreal y = area.top() + area.height() * i / 4.0;
        painter.drawLine(QPointF(area.left(), y), QPointF(area.right(), y));
    }
    const auto& readings = m_model->readings();
    if (readings.size() < 2) {
        painter.setPen(QColor(160, 172, 190));
        painter.drawText(area, Qt::AlignCenter, QStringLiteral("等待边缘遥测数据…")); return;
    }
    const int first = qMax(0, readings.size() - 72), count = readings.size() - first;
    double low = readings.at(first).value, high = low;
    for (int i = first; i < readings.size(); ++i) {
        low = qMin(low, readings.at(i).value); high = qMax(high, readings.at(i).value);
    }
    if (high - low < 0.5) { high += 0.25; low -= 0.25; }
    QPainterPath path;
    for (int i = first; i < readings.size(); ++i) {
        const qreal x = area.left() + area.width() * (i - first) / qMax(1, count - 1);
        const qreal y = area.bottom() - area.height() * (readings.at(i).value - low) / (high - low);
        if (i == first) path.moveTo(x, y); else path.lineTo(x, y);
    }
    painter.setPen(QPen(QColor(90, 210, 190), 2.2)); painter.drawPath(path);
    painter.setPen(QColor(160, 172, 190));
    painter.drawText(QRectF(area.left(), area.top() - 13, 90, 16), QStringLiteral("%1 °C").arg(high, 0, 'f', 1));
    painter.drawText(QRectF(area.left(), area.bottom() + 2, 90, 16), QStringLiteral("%1 °C").arg(low, 0, 'f', 1));
}
MainWindow::MainWindow(QWidget* parent) : QWidget(parent)
{
    setWindowTitle(QStringLiteral("Edge Observatory · 边缘设备实时观测")); resize(1040, 700);
    setStyleSheet("QWidget { background:#111722; color:#e6edf7; font-family:'Microsoft YaHei UI'; }"
                  "QPushButton { background:#243246; border:1px solid #354762; border-radius:8px; padding:9px 16px; }"
                  "QPushButton:hover { background:#31435c; }"
                  "QTableView { background:#151d29; alternate-background-color:#1a2432; gridline-color:#2b3748; }");
    auto* root = new QVBoxLayout(this);
    auto* title = new QLabel(QStringLiteral("EDGE OBSERVATORY  /  实时边缘遥测"));
    title->setStyleSheet("font-size:22px; font-weight:700; color:#87e0d0;");
    auto* subtitle = new QLabel(QStringLiteral("本地安全模拟流 · 有界帧解码 · 异常读数实时标记"));
    subtitle->setStyleSheet("color:#91a0b5; padding-bottom:8px;");
    auto* header = new QHBoxLayout; auto* heading = new QVBoxLayout;
    heading->addWidget(title); heading->addWidget(subtitle);
    m_toggle = new QPushButton(QStringLiteral("暂停采集")); m_status = new QLabel(QStringLiteral("启动中"));
    header->addLayout(heading); header->addStretch(); header->addWidget(m_status); header->addWidget(m_toggle);
    root->addLayout(header);
    auto* section = new QLabel(QStringLiteral("温度趋势 · 最近 72 个样本"));
    section->setStyleSheet("font-size:15px; font-weight:600; padding-top:8px;"); root->addWidget(section);
    m_model = new TelemetryModel(this); root->addWidget(new TrendWidget(m_model, this), 1);
    auto* table = new QTableView(this); table->setModel(m_model); table->setAlternatingRowColors(true);
    table->horizontalHeader()->setStretchLastSection(true);
    table->horizontalHeader()->setSectionResizeMode(0, QHeaderView::ResizeToContents);
    table->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
    table->setMaximumHeight(230); root->addWidget(table);
    connect(&m_timer, &QTimer::timeout, this, [this] { tick(); });
    connect(m_toggle, &QPushButton::clicked, this, [this] {
        if (m_timer.isActive()) {
            m_timer.stop(); m_toggle->setText(QStringLiteral("恢复采集")); m_status->setText(QStringLiteral("已暂停"));
        } else {
            m_timer.start(350); m_toggle->setText(QStringLiteral("暂停采集"));
            m_status->setText(QStringLiteral("模拟流运行中"));
        }
    });
    m_timer.start(350); m_status->setText(QStringLiteral("模拟流运行中"));
}
void MainWindow::tick()
{
    ++m_tick; m_phase += 0.22;
    double value = 22.0 + 1.8 * std::sin(m_phase)
        + QRandomGenerator::global()->generateDouble() * 0.6 - 0.3;
    if (m_tick % 29 == 0) value += 7.0;
    const QByteArray frame = encodeFrame(QByteArray::number(value, 'f', 3));
    QVector<QByteArray> packets; QString error;
    if (!m_decoder.feed(frame, &packets, &error) || packets.size() != 1) {
        m_status->setText(QStringLiteral("协议错误: ") + error); return;
    }
    double decoded = 0.0;
    if (!parseReading(packets.first(), &decoded)) {
        m_status->setText(QStringLiteral("拒绝无效遥测值")); return;
    }
    QVector<double> recent; const auto& rows = m_model->readings();
    for (int i = qMax(0, rows.size() - 24); i < rows.size(); ++i) recent.append(rows.at(i).value);
    const bool anomaly = isAnomaly(recent, decoded);
    m_model->append({QDateTime::currentMSecsSinceEpoch(), decoded, anomaly});
    m_status->setText(anomaly ? QStringLiteral("异常尖峰已检测") : QStringLiteral("模拟流运行中"));
}
}
