#include "course_evidence.hpp"

#include <QJsonArray>
#include <QMap>
#include <QPainter>
#include <QPainterPath>
#include <QSet>
#include <algorithm>
#include <cmath>

namespace {
using Frames = QList<QJsonObject>;
using Phases = QList<CourseEvidence::Phase>;
using Field = QPair<QString, QString>;
using Fields = QList<Field>;

const QColor ink("#e0efff"), soft("#9bb3ce"), border("#3b526c"), panel("#22334a"), surface("#182434");
const QColor cyan("#79ccff"), mint("#83e1b3"), amber("#f6cd87"), pink("#ffaaad"), violet("#c7b7ff");

Fields fields(const QJsonObject& frame)
{
    Fields values;
    for (const auto& entry : frame.value("rows").toArray()) {
        const auto pair = entry.toArray();
        if (pair.size() == 2)
            values.append({pair.at(0).toString(), pair.at(1).toString()});
    }
    return values;
}

QString get(const QJsonObject& frame, const QString& key)
{
    const auto values = fields(frame);
    const auto found = std::ranges::find(values, key, &Field::first);
    return found == values.cend() ? QString{} : found->second;
}

QString first(const QJsonObject& frame, std::initializer_list<QString> keys)
{
    for (const auto& key : keys) {
        const auto value = get(frame, key);
        if (!value.isEmpty())
            return value;
    }
    return {};
}

QJsonObject latest(const Frames& frames, int index, const QString& key)
{
    for (int i = index; i >= 0; --i) {
        if (!get(frames.at(i), key).isEmpty())
            return frames.at(i);
    }
    return {};
}

void label(QPainter& p, const QRectF& box, const QString& text, const QColor& color = ink,
           Qt::Alignment alignment = Qt::AlignLeft, bool bold = false)
{
    p.save();
    auto font = p.font();
    font.setBold(bold);
    p.setFont(font);
    p.setPen(color);
    p.drawText(box, alignment | Qt::AlignVCenter,
               QFontMetrics(font).elidedText(text, Qt::ElideRight, qMax(0, int(box.width()))));
    p.restore();
}

QRectF heading(QPainter& p, QRectF area, const QString& title, const QString& context = {})
{
    label(p, area.adjusted(0, 0, 0, 23 - area.height()), title, cyan, Qt::AlignLeft, true);
    label(p, QRectF(area.center().x(), area.top(), area.width() / 2, 23), context, soft, Qt::AlignRight);
    area.adjust(0, 28, 0, 0);
    return area;
}

void box(QPainter& p, const QRectF& area, const QString& title, const QString& data, const QColor& accent = cyan)
{
    p.setPen(QPen(border));
    p.setBrush(panel);
    p.drawRoundedRect(area, 4, 4);
    label(p, {area.left() + 8, area.top() + 3, area.width() - 16, 20}, title, soft);
    label(p, {area.left() + 8, area.top() + 23, area.width() - 16, area.height() - 25}, data, accent,
          Qt::AlignLeft, true);
}

void arrow(QPainter& p, QPointF start, QPointF end, const QColor& color = cyan)
{
    const QLineF line(start, end);
    if (line.length() < 1)
        return;
    const auto direction = (end - start) / line.length();
    const QPointF normal(-direction.y(), direction.x());
    p.setPen(QPen(color, 1.7));
    p.drawLine(line);
    p.drawLine(end, end - direction * 7 + normal * 4);
    p.drawLine(end, end - direction * 7 - normal * 4);
}

void properties(QPainter& p, QRectF area, const Fields& items, const QColor& accent = cyan)
{
    const int rows = qMin(int(items.size()), qMax(0, int(area.height() / 23)));
    for (int i = 0; i < rows; ++i) {
        const QRectF row(area.left(), area.top() + i * 23, area.width(), 22);
        if (i % 2 == 0)
            p.fillRect(row, panel);
        label(p, {row.left() + 7, row.top(), row.width() * .42 - 10, row.height()}, items[i].first, soft);
        label(p, {row.left() + row.width() * .42, row.top(), row.width() * .58 - 6, row.height()}, items[i].second, accent);
    }
}

QList<QPointF> series(const Frames& frames, int current, const QString& field)
{
    QList<QPointF> data;
    for (int i = qMax(0, current - 119); i <= current; ++i) {
        bool ok = false;
        const auto y = get(frames.at(i), field).toDouble(&ok);
        if (ok && std::isfinite(y))
            data.append({double(i + 1), y});
    }
    return data;
}

void curve(QPainter& p, const QRectF& area, const QList<QPointF>& data, const QColor& color)
{
    if (data.isEmpty())
        return;
    auto [lowest, highest] = std::ranges::minmax_element(data, {}, &QPointF::y);
    const auto span = qMax(1.0, highest->y() - lowest->y());
    const auto elapsed = qMax(1.0, data.last().x() - data.first().x());
    const auto x = [&](qreal value) { return area.left() + (value - data.first().x()) * area.width() / elapsed; };
    const auto y = [&](qreal value) { return area.bottom() - (value - lowest->y()) * area.height() / span; };
    p.setPen(QPen(border));
    for (int tick = 0; tick <= 3; ++tick) {
        const double level = area.top() + area.height() * tick / 3;
        p.drawLine(QPointF(area.left(), level), QPointF(area.right(), level));
    }
    QPainterPath line({x(data.first().x()), y(data.first().y())});
    for (const auto& point : data)
        line.lineTo(x(point.x()), y(point.y()));
    p.setPen(QPen(color, 2));
    p.drawPath(line);
    p.setBrush(color);
    p.drawEllipse(QPointF(x(data.last().x()), y(data.last().y())), 3, 3);
}

void basics(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto now = fields(frame);
    const auto previous = frames.value(index - 1);
    const auto area = heading(p, bounds, QStringLiteral("变量监视"), QStringLiteral("第 %1 步").arg(index + 1));
    const auto width = area.width() / 3;
    const auto col = [&](int column, int row) {
        return QRectF(area.left() + column * width + 7, area.top() + row * 23, width - 12, 23);
    };
    label(p, col(0, 0), QStringLiteral("表达式 / 变量"), soft);
    label(p, col(1, 0), QStringLiteral("上一步"), soft);
    label(p, col(2, 0), QStringLiteral("当前值"), soft);
    for (int i = 0; i < qMin(4, int(now.size())); ++i) {
        const auto& [name, value] = now.at(i);
        const auto prior = get(previous, name);
        p.fillRect(QRectF(area.left(), col(0, i + 1).top(), area.width(), 22),
                   !prior.isEmpty() && prior != value ? QColor("#3a3740") : panel);
        label(p, col(0, i + 1), name, ink);
        label(p, col(1, i + 1), prior.isEmpty() ? QStringLiteral("—") : prior, soft);
        label(p, col(2, i + 1), value, prior == value ? ink : amber, Qt::AlignLeft, true);
    }
}

void network(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto wire = frame.value("wire").toObject();
    const auto area = heading(p, bounds, wire.isEmpty() ? QStringLiteral("协议解析器") : QStringLiteral("收发时序"),
                              wire.value("protocol").toString());
    if (wire.isEmpty()) {
        const auto remaining = latest(frames, index, QStringLiteral("剩余缓冲"));
        const auto head = latest(frames, index, QStringLiteral("字节"));
        if (!head.isEmpty()) {
            QMap<int, int> bytes;
            for (int i = 0; i <= index; ++i) {
                const auto byte = get(frames.at(i), QStringLiteral("字节"));
                const auto offset = get(frames.at(i), QStringLiteral("偏移"));
                if (!byte.isEmpty() && !offset.isEmpty()) bytes[offset.toInt()] = byte.toInt();
            }
            const auto width = (area.width() - 15) / 4;
            for (int i = 0; i < 4; ++i) {
                const auto hex = bytes.contains(i) ? QStringLiteral("%1").arg(bytes.value(i), 2, 16, QChar('0')).toUpper() : QStringLiteral("--");
                box(p, {area.left() + i * (width + 5), area.top(), width, 54}, QStringLiteral("字节 %1").arg(i), hex);
            }
            properties(p, area.adjusted(0, 60, 0, 0), fields(frame), cyan);
        } else if (!remaining.isEmpty()) {
            box(p, {area.left(), area.top(), area.width(), 50}, QStringLiteral("接收缓冲区"), get(remaining, QStringLiteral("剩余缓冲")));
            properties(p, area.adjusted(0, 58, 0, 0), fields(frame), mint);
        } else {
            properties(p, area, fields(frame), cyan);
        }
        return;
    }
    const auto left = area.left() + area.width() * .19;
    const auto right = area.right() - area.width() * .19;
    const auto local = first(frame, {QStringLiteral("本地端"), QStringLiteral("目的端")});
    label(p, {area.left(), area.top(), area.width() * .38, 22}, wire.value("left").toString(), cyan, Qt::AlignHCenter, true);
    label(p, {right - area.width() * .19, area.top(), area.width() * .38, 22}, wire.value("right").toString(), mint, Qt::AlignHCenter, true);
    p.setPen(QPen(border, 1, Qt::DashLine));
    p.drawLine(QPointF(left, area.top() + 25), QPointF(left, area.bottom() - 19));
    p.drawLine(QPointF(right, area.top() + 25), QPointF(right, area.bottom() - 19));
    int row = 0;
    for (int i = qMax(0, index - 3); i <= index; ++i) {
        const auto event = frames.at(i).value("wire").toObject();
        if (event.isEmpty()) continue;
        const auto y = area.top() + 38 + 24 * row++;
        const auto reverse = event.value("reverse").toBool();
        const auto active = i == index ? cyan : soft;
        const auto segment = event.value("segment").toString();
        const auto summary = segment + QStringLiteral(" · %1 B").arg(event.value("length").toInteger());
        if (segment == QStringLiteral("接收") || segment == QStringLiteral("服务端解析头")) {
            p.setPen(QPen(active, 1.2, Qt::DotLine));
            p.drawLine(QPointF((left + right) / 2, y), QPointF(right, y));
            p.setPen(Qt::NoPen);
            p.setBrush(active);
            p.drawEllipse(QPointF(right, y), 4, 4);
        } else {
            arrow(p, {reverse ? right : left, y}, {reverse ? left : right, y}, active);
        }
        const QRectF caption(left + 7, y - 20, right - left - 14, 19);
        label(p, caption, summary, active, Qt::AlignHCenter, i == index);
    }
    const auto hex = wire.value("hex").toString();
    label(p, {area.left(), area.bottom() - 20, area.width(), 20}, hex.isEmpty() ? local : QStringLiteral("HEX　") + hex, mint);
}

void solid(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("对象协作与分派"));
    QList<QString> calls;
    for (int i = 0; i <= index; ++i) {
        const auto name = get(frames.at(i), QStringLiteral("事件"));
        if (!name.isEmpty()) calls.append(name);
    }
    if (!calls.isEmpty()) {
        const auto col = area.width() / 3;
        for (int i = 0; i < 3; ++i) {
            const QString name = i == 0 ? QStringLiteral("checkout") : i == 1 ? QStringLiteral("charge") : QStringLiteral("receipt");
            const auto x = area.left() + (i + .5) * col;
            label(p, {area.left() + i * col, area.top(), col, 21}, name, i == 0 || calls.contains(name) ? cyan : soft, Qt::AlignHCenter);
            p.setPen(QPen(border, 1, Qt::DashLine));
            p.drawLine(QPointF(x, area.top() + 25), QPointF(x, area.bottom() - 5));
        }
        for (int i = 0; i < qMin(3, int(calls.size())); ++i) {
            const auto x = area.left() + (calls.at(i) == "charge" ? 1.5 : 2.5) * col;
            const auto y = area.top() + 44 + i * 29;
            arrow(p, {area.left() + col * .5, y}, {x, y}, i + 1 == calls.size() ? mint : cyan);
        }
        const auto result = get(frame, QStringLiteral("成功"));
        if (!result.isEmpty()) label(p, {area.left(), area.bottom() - 25, area.width(), 22}, QStringLiteral("调用结果　") + result, result == QStringLiteral("是") ? mint : pink);
    } else {
        const auto implementation = first(frame, {QStringLiteral("实际对象"), QStringLiteral("结果"), QStringLiteral("展示金额")});
        const auto col = (area.width() - 30) / 2;
        box(p, {area.left(), area.top(), col, 57}, QStringLiteral("调用 / 接口"), first(frame, {QStringLiteral("接口"), QStringLiteral("调用方")}));
        box(p, {area.right() - col, area.top(), col, 57}, QStringLiteral("实际分派 / 返回"), implementation, mint);
        arrow(p, {area.left() + col + 4, area.top() + 30}, {area.right() - col - 4, area.top() + 30});
        properties(p, area.adjusted(0, 65, 0, 0), fields(frame), violet);
    }
}

void engineering(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases& phases)
{
    const auto area = heading(p, bounds, QStringLiteral("构建链与耗时"));
    if (phases.isEmpty())
        return;
    qint64 total = 0;
    for (const auto& phase : phases) total += qMax<qint64>(0, phase.durationMs);
    const auto width = (area.width() - 14) / 3;
    for (qsizetype i = 0; i < phases.size(); ++i) {
        const auto& phase = phases.at(i);
        const QRectF block(area.left() + i * (width + 7), area.top(), width, 54);
        const auto color = phase.durationMs < 0 ? cyan : phase.success ? mint : pink;
        const auto value = phase.durationMs < 0 ? QStringLiteral("执行中") : QStringLiteral("%1 ms").arg(phase.durationMs);
        box(p, block, phase.name, value, color);
        if (total > 0 && phase.durationMs >= 0)
            p.fillRect(QRectF(block.left(), block.bottom() - 3, block.width() * phase.durationMs / total, 3), color);
    }
    properties(p, area.adjusted(0, 61, 0, 0), fields(frames.value(index)), mint);
}

void robustness(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("边界检查与解码判定"));
    const auto observed = first(frame, {QStringLiteral("传入字节"), QStringLiteral("总字节"), QStringLiteral("原字节数"), QStringLiteral("声明长度")});
    const auto limit = first(frame, {QStringLiteral("允许上限"), QStringLiteral("所需字节")});
    const auto decision = first(frame, {QStringLiteral("接受"), QStringLiteral("通过"), QStringLiteral("有结果")});
    const auto width = (area.width() - 25) / 3;
    box(p, {area.left(), area.top(), width, 51}, QStringLiteral("实测输入"), observed.isEmpty() ? QStringLiteral("—") : observed + QStringLiteral(" B"));
    box(p, {area.left() + width + 12, area.top(), width, 51}, QStringLiteral("约束"), limit.isEmpty() ? QStringLiteral("格式检查") : limit + QStringLiteral(" B"), amber);
    box(p, {area.right() - width, area.top(), width, 51}, QStringLiteral("判定"), decision.isEmpty() ? frame.value("message").toString() : decision == QStringLiteral("是") ? QStringLiteral("接受") : QStringLiteral("拒绝"),
        decision == QStringLiteral("否") || frame.value("failed").toBool() ? pink : mint);
    properties(p, area.adjusted(0, 57, 0, 0), fields(frame));
}

void tasks(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("任务清单"), frame.value("message").toString());
    if (!frame.contains("tasks")) {
        properties(p, area, fields(frame), mint);
        return;
    }
    const auto list = frame.value("tasks").toArray();
    const auto width = (area.width() - 12) / 2;
    int rows[2]{0, 0};
    for (int col = 0; col < 2; ++col) {
        const auto left = area.left() + col * (width + 12);
        p.fillRect(QRectF(left, area.top(), width, area.height()), panel);
        label(p, {left + 8, area.top(), width - 16, 23}, col == 0 ? QStringLiteral("待完成") : QStringLiteral("已完成"), col == 0 ? amber : mint, Qt::AlignLeft, true);
    }
    for (const auto& item : list) {
        const auto task = item.toObject();
        const int column = task.value("done").toBool() ? 1 : 0;
        const auto y = area.top() + 25 + rows[column]++ * 27;
        if (y + 25 > area.bottom()) continue;
        const auto left = area.left() + column * (width + 12);
        const auto active = task.value("id") == frame.value("activeTask");
        if (active) p.fillRect(QRectF(left + 4, y, width - 8, 24), QColor("#345771"));
        label(p, {left + 8, y, width - 16, 24}, QStringLiteral("#%1　%2").arg(task.value("id").toInt()).arg(task.value("title").toString()), active ? cyan : ink);
    }
}

void qtObject(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto widget = frame.value("widget").toObject();
    const auto area = heading(p, bounds, QStringLiteral("Qt 对象检查器"), widget.value("class").toString());
    if (widget.isEmpty()) {
        const auto alive = get(frame, QStringLiteral("子对象有效"));
        if (alive.isEmpty()) {
            properties(p, area, fields(frame), violet);
            return;
        }
        const auto width = (area.width() - 29) / 2;
        box(p, {area.left(), area.top(), width, 57}, QStringLiteral("QObject 父对象"), alive == QStringLiteral("是") ? QStringLiteral("存活") : QStringLiteral("已销毁"));
        box(p, {area.right() - width, area.top(), width, 57}, QStringLiteral("子对象 QPointer"), alive == QStringLiteral("是") ? QStringLiteral("有效") : QStringLiteral("nullptr"), alive == QStringLiteral("是") ? mint : pink);
        arrow(p, {area.left() + width + 2, area.top() + 28}, {area.right() - width - 2, area.top() + 28});
        return;
    }
    const auto prior = frames.value(index - 1).value("widget").toObject();
    Fields items{{QStringLiteral("objectName"), widget.value("name").toString()},
        {QStringLiteral("尺寸"), QStringLiteral("%1 × %2").arg(widget.value("width").toInt()).arg(widget.value("height").toInt())},
        {QStringLiteral("enabled"), widget.value("enabled").toBool() ? QStringLiteral("true") : QStringLiteral("false")}};
    const auto text = widget.value("text").toString();
    if (widget.contains("text"))
        items.prepend({QStringLiteral("text"), prior.contains("text") && prior.value("text") != widget.value("text")
            ? prior.value("text").toString() + QStringLiteral(" → ") + text : text});
    properties(p, area, items, cyan);
}

void studio(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("会话状态"), frame.value("message").toString());
    const auto generation = get(frame, QStringLiteral("当前代数"));
    if (!generation.isEmpty()) {
        const auto returned = get(frame, QStringLiteral("返回代数"));
        const auto accepted = get(frame, QStringLiteral("接受"));
        const auto col = (area.width() - 25) / 3;
        box(p, {area.left(), area.top(), col, 58}, QStringLiteral("当前会话"), QStringLiteral("#") + generation);
        box(p, {area.left() + col + 12, area.top(), col, 58}, QStringLiteral("返回响应"), QStringLiteral("#") + returned, violet);
        box(p, {area.right() - col, area.top(), col, 58}, QStringLiteral("界面接纳"), accepted, accepted == QStringLiteral("是") ? mint : pink);
        properties(p, area.adjusted(0, 64, 0, 0), {{QStringLiteral("界面文本"), get(frame, QStringLiteral("显示内容"))}});
    } else {
        const auto content = first(frame, {QStringLiteral("展示层读取的内容"), QStringLiteral("转义后"), QStringLiteral("内容")});
        if (!content.isEmpty()) {
            p.fillRect(QRectF(area.left() + 18, area.top(), area.width() - 18, 37), QColor("#304b72"));
            label(p, {area.left() + 28, area.top(), area.width() - 36, 37}, content, ink);
            properties(p, area.adjusted(0, 45, 0, 0), fields(frame), violet);
        } else {
            properties(p, area, fields(frame), violet);
        }
    }
}

void edge(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto data = frame.value("points").toArray();
    const auto area = heading(p, bounds, QStringLiteral("遥测接收"), QStringLiteral("采样 %1").arg(index + 1));
    if (!data.isEmpty()) {
        QList<QPointF> readings;
        for (const auto& item : data) {
            const auto pair = item.toArray();
            if (pair.size() == 2) readings.append({pair.at(0).toDouble(), pair.at(1).toDouble()});
        }
        curve(p, area.adjusted(0, 7, 0, -25), readings, mint);
        if (!readings.isEmpty()) label(p, {area.left(), area.bottom() - 24, area.width(), 24},
            QStringLiteral("最新读数 %1　·　累计 %2 点").arg(readings.last().y()).arg(readings.size()), mint);
    } else if (const auto size = get(frame, QStringLiteral("帧长度")).toInt(); size > 0) {
        const auto received = get(frame, QStringLiteral("已收到字节")).toInt();
        const auto chunk = get(frame, QStringLiteral("本段字节")).toInt();
        const auto prefix = qBound(0, received - chunk, size);
        const auto ratio = qBound(0.0, double(received) / size, 1.0);
        const QRectF buffer(area.left(), area.top() + 4, area.width(), 26);
        p.fillRect(buffer, panel);
        p.fillRect(QRectF(buffer.left(), buffer.top(), buffer.width() * ratio, buffer.height()), QColor("#2b6c74"));
        p.fillRect(QRectF(buffer.left(), buffer.top(), buffer.width() * prefix / size, buffer.height()), QColor("#364d69"));
        label(p, buffer.adjusted(7, 0, -7, 0), QStringLiteral("帧输入  %1 / %2 B").arg(received).arg(size), ink, Qt::AlignLeft, true);
        properties(p, area.adjusted(0, 37, 0, 0), {
            {QStringLiteral("本段 HEX"), get(frame, QStringLiteral("本段 HEX"))},
            {QStringLiteral("累计完整帧"), get(frame, QStringLiteral("累计完整帧"))},
            {QStringLiteral("载荷"), get(frame, QStringLiteral("已解出的载荷"))}}, mint);
    } else {
        const auto incoming = first(frame, {QStringLiteral("本段字节"), QStringLiteral("帧数"), QStringLiteral("有效值"), QStringLiteral("告警")});
        box(p, {area.left(), area.top(), area.width(), 49}, QStringLiteral("本次采样 / 解码"),
            incoming.isEmpty() ? frame.value("message").toString() : incoming, mint);
        properties(p, area.adjusted(0, 56, 0, 0), fields(frame), cyan);
    }
}

void vault(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto query = latest(frames, index, QStringLiteral("搜索词"));
    auto area = heading(p, bounds, QStringLiteral("本地索引检索"), get(query, QStringLiteral("搜索词")));
    QList<Field> hits;
    double highest = 0;
    for (int i = 0; i <= index; ++i) {
        const auto& candidate = frames.at(i);
        const auto document = first(candidate, {QStringLiteral("文档"), QStringLiteral("路径")});
        const auto score = first(candidate, {QStringLiteral("得分"), QStringLiteral("分数")});
        if (document.isEmpty() || score.isEmpty()) continue;
        hits.append({document, score});
        highest = qMax(highest, score.toDouble());
    }
    if (hits.isEmpty()) {
        properties(p, area, fields(frame), violet);
        return;
    }
    for (int i = 0; i < qMin(4, int(hits.size())); ++i) {
        const QRectF row(area.left(), area.top() + i * 28, area.width(), 24);
        p.fillRect(row, panel);
        const auto fraction = highest > 0 ? qBound(0.0, hits.at(i).second.toDouble() / highest, 1.0) : 0;
        p.fillRect(QRectF(row.left(), row.top(), row.width() * fraction, row.height()), QColor("#38496e"));
        label(p, row.adjusted(7, 0, -64, 0), QStringLiteral("%1  %2").arg(i + 1).arg(hits.at(i).first));
        label(p, row.adjusted(row.width() - 62, 0, -6, 0), hits.at(i).second, violet, Qt::AlignRight, true);
    }
}

void agent(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("调度记录"));
    QStringList scheduled;
    for (int i = 0; i <= index; ++i) {
        const auto& event = frames.at(i);
        const auto name = get(event, QStringLiteral("ID"));
        const auto message = event.value("message").toString();
        if (!name.isEmpty()) scheduled.append(name);
        else if (message.startsWith(QStringLiteral("计划加入："))) scheduled.append(message.sliced(5));
    }
    if (!scheduled.isEmpty()) {
        label(p, {area.left(), area.top(), area.width(), 24}, QStringLiteral("已排入计划"), soft);
        const auto count = qMin(5, int(scheduled.size()));
        const auto width = (area.width() - (count - 1) * 8) / count;
        for (int i = 0; i < count; ++i) {
            const auto x = area.left() + i * (width + 8);
            box(p, {x, area.top() + 27, width, 53}, QString::number(scheduled.size() - count + i + 1),
                scheduled.at(scheduled.size() - count + i), i + 1 == count ? mint : cyan);
        }
    } else {
        const auto error = get(frame, QStringLiteral("原因"));
        if (!error.isEmpty()) box(p, {area.left(), area.top(), area.width(), 54}, QStringLiteral("依赖检查结果"), error, pink);
        properties(p, area.adjusted(0, error.isEmpty() ? 0 : 60, 0, 0), fields(frame), violet);
    }
}

void cpu(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto pc = get(frame, QStringLiteral("本条 PC"));
    const bool cache = !get(frame, QStringLiteral("槽 0")).isEmpty();
    const auto area = heading(p, bounds, cache ? QStringLiteral("直接映射缓存")
        : pc.isEmpty() ? QStringLiteral("寄存器与内存") : QStringLiteral("取指 → 执行 → 回写"));
    if (!pc.isEmpty()) {
        const auto width = (area.width() - 16) / 3;
        box(p, {area.left(), area.top(), width, 57}, QStringLiteral("当前 PC"), pc);
        box(p, {area.left() + width + 8, area.top(), width, 57}, QStringLiteral("指令寄存器"),
            get(frame, QStringLiteral("指令")) + QStringLiteral(" ") + get(frame, QStringLiteral("操作数")), amber);
        box(p, {area.right() - width, area.top(), width, 57}, QStringLiteral("ACC 回写"), get(frame, QStringLiteral("ACC")), mint);
        const auto updates = series(frames, index, QStringLiteral("ACC"));
        curve(p, area.adjusted(4, 66, -4, -28), updates, mint);
        label(p, {area.left(), area.bottom() - 23, area.width(), 22}, QStringLiteral("下一条 PC = ") + get(frame, QStringLiteral("下一 PC")), soft);
    } else if (cache) {
        const auto slot = get(frame, QStringLiteral("槽位")).toInt();
        const auto tag = get(frame, QStringLiteral("tag"));
        const auto hit = get(frame, QStringLiteral("命中")) == QStringLiteral("是");
        const auto width = (area.width() - 24) / 3;
        box(p, {area.left(), area.top(), width, 53}, QStringLiteral("访问地址"), get(frame, QStringLiteral("地址")));
        for (int index = 0; index < 2; ++index) {
            const auto name = QStringLiteral("槽 %1").arg(index);
            const auto stored = get(frame, name);
            box(p, {area.left() + (index + 1) * (width + 12), area.top(), width, 53}, name,
                stored == "-1" ? QStringLiteral("空") : QStringLiteral("tag ") + stored,
                index == slot ? hit ? mint : amber : soft);
        }
        properties(p, area.adjusted(0, 59, 0, 0), {{QStringLiteral("映射到"), QStringLiteral("槽 %1 / tag %2").arg(slot).arg(tag)},
            {QStringLiteral("原 tag"), get(frame, QStringLiteral("旧 tag"))},
            {QStringLiteral("访问结果"), hit ? QStringLiteral("命中") : QStringLiteral("未命中，填入或替换")}}, hit ? mint : amber);
    } else {
        properties(p, area, fields(frame), amber);
    }
}

void workplace(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("执行报告"), frame.value("message").toString());
    const auto retry = get(frame, QStringLiteral("次数"));
    if (!retry.isEmpty()) {
        const auto count = qMin(6, index + 1);
        const auto width = (area.width() - 5 * (count - 1)) / count;
        for (int i = 0; i < count; ++i) {
            const auto event = frames.at(index - count + 1 + i);
            const auto success = get(event, QStringLiteral("成功")) == QStringLiteral("是");
            box(p, {area.left() + i * (width + 5), area.top(), width, 54},
                QStringLiteral("尝试 ") + get(event, QStringLiteral("次数")), success ? QStringLiteral("成功") : QStringLiteral("失败"), success ? mint : amber);
        }
        properties(p, area.adjusted(0, 61, 0, 0), fields(frame));
    } else {
        int verified = 0;
        for (int i = 0; i <= index; ++i) if (frames.at(i).value("failed").toBool()) ++verified;
        label(p, {area.left(), area.top(), area.width(), 25}, QStringLiteral("已记录 %1 步 · %2 项检查失败").arg(index + 1).arg(verified), verified ? pink : mint);
        properties(p, area.adjusted(0, 28, 0, 0), fields(frame));
    }
}

void gpu(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    auto area = heading(p, bounds, QStringLiteral("图形资源检查器"));
    const auto x = get(frame, QStringLiteral("NDC x"));
    if (!x.isEmpty()) {
        const auto y = get(frame, QStringLiteral("NDC y")).toDouble();
        const auto side = qMin(area.height(), area.width() * .45) - 5;
        const QRectF viewport(area.left() + 2, area.top() + 2, side, side);
        p.fillRect(viewport, panel);
        p.setPen(border);
        p.drawLine(QPointF(viewport.center().x(), viewport.top()), QPointF(viewport.center().x(), viewport.bottom()));
        p.drawLine(QPointF(viewport.left(), viewport.center().y()), QPointF(viewport.right(), viewport.center().y()));
        p.setPen(Qt::NoPen);
        p.setBrush(mint);
        if (std::abs(x.toDouble()) <= 1 && std::abs(y) <= 1)
            p.drawEllipse(QPointF(viewport.center().x() + x.toDouble() * side / 2, viewport.center().y() - y * side / 2), 4, 4);
        properties(p, area.adjusted(side + 13, 0, 0, 0), fields(frame), mint);
    } else {
        const auto reuse = get(frame, QStringLiteral("允许复用"));
        if (!reuse.isEmpty()) {
            const auto ready = reuse == QStringLiteral("是");
            box(p, {area.left(), area.top(), area.width(), 54}, QStringLiteral("在途资源 / Fence"),
                ready ? QStringLiteral("已完成，可以复用") : QStringLiteral("仍在使用，等待完成"), ready ? mint : amber);
            area.adjust(0, 61, 0, 0);
        }
        properties(p, area, fields(frame), violet);
    }
}

void game(QPainter& p, const QRectF& bounds, const Frames& frames, int index, const Phases&)
{
    const auto frame = frames.value(index);
    const auto area = heading(p, bounds, QStringLiteral("关卡与帧状态"));
    const auto collision = latest(frames, index, QStringLiteral("半径"));
    const auto grid = latest(frames, index, QStringLiteral("地图 0"));
    if (!collision.isEmpty()) {
        const auto start = get(collision, QStringLiteral("起点 x")).toDouble();
        const auto end = get(collision, QStringLiteral("终点 x")).toDouble();
        const auto y = get(collision, QStringLiteral("路径 y")).toDouble();
        const auto centerX = get(collision, QStringLiteral("圆心 x")).toDouble();
        const auto centerY = get(collision, QStringLiteral("圆心 y")).toDouble();
        const auto radius = get(collision, QStringLiteral("半径")).toDouble();
        const auto hit = get(collision, QStringLiteral("命中")) == QStringLiteral("是");
        const auto view = area.adjusted(5, 2, -5, -25);
        const auto scale = qMin(view.width() / qMax(8.0, std::abs(end - start) + 2),
                                view.height() / (2 * qMax(std::abs(y) + 1, radius + std::abs(centerY) + 1)));
        const auto project = [&](double x, double yy) { return view.center() + QPointF(x * scale, -yy * scale); };
        p.fillRect(view, panel);
        p.setPen(QPen(hit ? amber : violet, 2));
        p.setBrush(QColor("#34445e"));
        p.drawEllipse(project(centerX, centerY), radius * scale, radius * scale);
        arrow(p, project(start, y), project(end, y), hit ? mint : cyan);
        label(p, {area.left(), area.bottom() - 23, area.width(), 22}, hit ? QStringLiteral("运动线段穿过目标") : QStringLiteral("运动线段未命中目标"), hit ? mint : soft);
    } else if (!grid.isEmpty()) {
        const QStringList map{get(grid, QStringLiteral("地图 0")), get(grid, QStringLiteral("地图 1"))};
        const auto columns = map.first().size();
        const auto size = qMin((area.height() - 5) / 2, (area.width() - 18) / qMax<qsizetype>(1, columns));
        const int start = get(grid, QStringLiteral("起点")).toInt(), end = get(grid, QStringLiteral("终点")).toInt();
        QSet<int> path;
        for (int i = 0; i <= index; ++i) {
            const auto node = get(frames.at(i), QStringLiteral("cell"));
            if (!node.isEmpty()) path.insert(node.toInt());
        }
        for (int y = 0; y < map.size(); ++y) {
            for (int x = 0; x < map.at(y).size(); ++x) {
                const int cell = int(y * columns + x);
                const QRectF tile(area.left() + 4 + x * size, area.top() + y * size, size - 3, size - 3);
                const bool wall = map.at(y).at(x) == '#';
                p.fillRect(tile, wall ? QColor("#505780") : path.contains(cell) ? QColor("#285d62") : panel);
                const auto mark = cell == start ? QStringLiteral("起") : cell == end ? QStringLiteral("终") : wall ? QStringLiteral("墙") : path.contains(cell) ? QStringLiteral("•") : QString{};
                label(p, tile, mark, ink, Qt::AlignHCenter, true);
            }
        }
        label(p, area.adjusted((columns + 1) * size, 0, 0, 0), QStringLiteral("路径 %1 格").arg(path.size()), mint);
    } else {
        const auto update = latest(frames, index, QStringLiteral("累计位移"));
        const auto movement = series(frames, index, QStringLiteral("累计位移"));
        if (!movement.isEmpty()) {
            const auto width = (area.width() - 16) / 3;
            box(p, {area.left(), area.top(), width, 50}, QStringLiteral("渲染间隔"), get(update, QStringLiteral("真实间隔 (秒)")) + QStringLiteral(" s"));
            box(p, {area.left() + width + 8, area.top(), width, 50}, QStringLiteral("逻辑步数"), get(update, QStringLiteral("逻辑更新次数")), amber);
            box(p, {area.right() - width, area.top(), width, 50}, QStringLiteral("累计位移"), get(update, QStringLiteral("累计位移")), mint);
            curve(p, area.adjusted(5, 60, -5, -8), movement, mint);
        } else {
            properties(p, area, fields(frame), mint);
        }
    }
}
} // namespace

CourseEvidence* CourseEvidence::create(const QString& course)
{
    struct View { const char* id; Render render; int height; const char* name; };
    static const View views[]{
        {"basics", basics, 159, "变量监视"}, {"networking", network, 185, "收发时序"},
        {"solid", solid, 163, "对象协作"}, {"engineering", engineering, 147, "构建链"},
        {"robustness", robustness, 170, "边界检查"}, {"tasks", tasks, 166, "任务清单"},
        {"qt", qtObject, 142, "Qt 对象检查器"}, {"studio", studio, 157, "会话状态"},
        {"edge", edge, 164, "遥测接收"}, {"vault", vault, 161, "索引检索"},
        {"agent", agent, 148, "调度记录"}, {"architecture", cpu, 173, "寄存器与内存"},
        {"workplace", workplace, 151, "执行报告"}, {"gpu", gpu, 163, "图形资源"},
        {"game", game, 186, "关卡与帧状态"},
    };
    for (const auto& view : views) {
        if (course == QLatin1StringView(view.id)) {
            auto* panel = new CourseEvidence(view.render, view.height, QString::fromUtf8(view.name), course == "engineering");
            panel->setObjectName(QStringLiteral("courseEvidence-") + course);
            return panel;
        }
    }
    return nullptr;
}

CourseEvidence::CourseEvidence(Render render, int height, const QString& name, bool trackPhases)
    : render_(render), trackPhases_(trackPhases)
{
    setAccessibleName(name);
    setFixedHeight(height);
    hide();
}

void CourseEvidence::setTrace(const QList<QJsonObject>& frames, int current)
{
    const auto frame = frames.value(current);
    const auto kind = frame.value("kind").toString();
    const bool gameDetails = render_ == game && (!latest(frames, current, QStringLiteral("半径")).isEmpty()
        || !latest(frames, current, QStringLiteral("累计位移")).isEmpty());
    const bool showFrame = kind == "values" || render_ == edge || render_ == agent || gameDetails
        || (render_ == qtObject && frame.contains("widget"));
    frames_ = frames;
    current_ = current;
    setVisible(trackPhases_ || (current >= 0 && showFrame));
    update();
}

void CourseEvidence::clear()
{
    frames_.clear();
    phases_.clear();
    current_ = -1;
    hide();
}

void CourseEvidence::startPhase(const QString& name)
{
    if (!trackPhases_)
        return;
    phases_.append({name});
    show();
    update();
}

void CourseEvidence::finishPhase(qint64 durationMs, bool success)
{
    if (!trackPhases_ || phases_.isEmpty())
        return;
    phases_.last().durationMs = durationMs;
    phases_.last().success = success;
    update();
}

void CourseEvidence::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.fillRect(rect(), surface);
    render_(painter, QRectF(rect()).adjusted(9, 4, -9, -5), frames_, current_, phases_);
}
