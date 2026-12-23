#include "visual_canvas.hpp"

#include <QJsonArray>
#include <QPainter>
#include <QPolygonF>
#include <QStringList>

#include <algorithm>
#include <cmath>
#include <functional>
#include <numbers>
#include <vector>

namespace {
const QColor background("#1e1e1e");
const QColor foreground("#efeff5");
const QColor muted("#ababba");
const QColor edgeColor("#747482");
const QColor accent("#b59ae8");
const QColor success("#64d99b");

void cell(QPainter& painter, const QRectF& box, const QString& text,
          bool active, bool complete = false, bool empty = false)
{
    painter.setBrush(active ? QColor("#47365f")
                            : complete ? QColor("#245944")
                                       : empty ? background : QColor("#303038"));
    painter.setPen(QPen(active ? accent : complete ? success : edgeColor, 1.5));
    painter.drawRoundedRect(box, 5, 5);
    painter.setPen(foreground);
    painter.drawText(box, Qt::AlignCenter,
                     painter.fontMetrics().elidedText(text, Qt::ElideRight,
                                                      qMax(0, qFloor(box.width()) - 4)));
}

void circle(QPainter& painter, QPointF point, qreal radius, const QString& text,
            bool active, bool complete = false)
{
    painter.setBrush(active && !complete ? QColor("#47365f")
                                         : complete ? QColor("#245944") : QColor("#303038"));
    painter.setPen(QPen(complete ? success : active ? accent : edgeColor, 2));
    painter.drawEllipse(point, radius, radius);
    painter.setPen(foreground);
    painter.drawText(QRectF(point.x() - radius, point.y() - radius, radius * 2, radius * 2),
                     Qt::AlignCenter, text);
}

struct Node {
    int key = 0;
    int parent = -1;
    int left = -1;
    int right = -1;
    int height = 1;
};

void drawTree(QPainter& painter, const QRectF& area, const QJsonObject& frame, bool heap)
{
    const auto data = frame.value(heap ? "values" : "nodes").toArray();
    if (data.isEmpty()) {
        painter.setPen(muted);
        painter.drawText(area, Qt::AlignCenter, heap ? QStringLiteral("空堆") : QStringLiteral("空树"));
        return;
    }

    const int count = static_cast<int>(data.size());
    std::vector<Node> nodes(count);
    for (int id = 0; id < count; ++id) {
        if (heap) {
            nodes[id].key = data[id].toInt();
            nodes[id].left = 2 * id + 1 < count ? 2 * id + 1 : -1;
            nodes[id].right = 2 * id + 2 < count ? 2 * id + 2 : -1;
            continue;
        }
        const QJsonObject item = data[id].toObject();
        nodes[id].key = item.value("key").toInt();
        nodes[id].height = item.value("height").toInt(1);
        const int parent = item.value("parent").toInt(-1);
        if (parent >= 0 && parent < count && parent != id) {
            nodes[id].parent = parent;
            if (item.value("side").toString() == QStringLiteral("l"))
                nodes[parent].left = id;
            else
                nodes[parent].right = id;
        }
    }

    std::vector<int> order;
    std::vector<int> depths(count, -1);
    int maxDepth = 0;
    std::function<void(int, int)> visit = [&](int id, int depth) {
        if (id < 0 || id >= count || depths[id] >= 0)
            return;
        depths[id] = depth;
        maxDepth = qMax(maxDepth, depth);
        visit(nodes[id].left, depth + 1);
        order.push_back(id);
        visit(nodes[id].right, depth + 1);
    };
    visit(heap ? 0 : frame.value("root").toInt(0), 0);
    if (order.empty())
        return;
    const qreal gap = area.width() / static_cast<qreal>(order.size());
    const qreal level = qMin(86.0, area.height() / (maxDepth + 1));
    const qreal radius = qMin(22.0, qMin(gap, level) * 0.42);
    std::vector<QPointF> points(count);
    for (std::size_t index = 0; index < order.size(); ++index) {
        const int id = order[index];
        points[id] = QPointF(area.left() + gap * (index + 0.5),
                             area.top() + level * (depths[id] + 0.5));
    }
    const int active = frame.value("active").toInt(-1);
    for (const int id : order) {
        for (const int child : {nodes[id].left, nodes[id].right}) {
            if (child < 0 || depths[child] != depths[id] + 1)
                continue;
            painter.setPen(QPen(child == active ? accent : edgeColor, 2));
            painter.drawLine(points[id], points[child]);
            if (!heap && level >= 52) {
                const QPointF midpoint = (points[id] + points[child]) / 2;
                painter.setPen(muted);
                painter.drawText(QRectF(midpoint.x() - 14, midpoint.y() - 8, 28, 16),
                                 Qt::AlignCenter,
                                 child == nodes[id].left ? QStringLiteral("左") : QStringLiteral("右"));
            }
        }
    }
    for (const int id : order) {
        circle(painter, points[id], radius, QString::number(nodes[id].key),
               id == active, id == active && frame.value("found").toBool());
        if (frame.value("showHeight").toBool() && level >= 62) {
            painter.setPen(muted);
            painter.drawText(QRectF(points[id].x() - 22, points[id].y() + radius, 44, 18),
                             Qt::AlignCenter, QStringLiteral("高 %1").arg(nodes[id].height));
        }
    }
}

void drawSequence(QPainter& painter, const QRectF& area, const QJsonObject& frame,
                  const QString& kind)
{
    const bool stack = kind == QStringLiteral("stack");
    const bool ring = kind == QStringLiteral("ring");
    const bool hash = kind == QStringLiteral("hash");
    const QJsonArray values = frame.value(ring || hash ? "slots" : "values").toArray();
    const int count = static_cast<int>(values.size());
    if (count == 0) {
        painter.setPen(muted);
        painter.drawText(area, Qt::AlignCenter, stack ? QStringLiteral("空栈") : QStringLiteral("无元素"));
        return;
    }

    const int head = frame.value("head").toInt();
    const int size = frame.value("size").toInt();
    const int tail = (head + size) % count;
    const int active = frame.value("active").toInt(-1);
    const int first = frame.value("first").toInt(-1);
    const int second = frame.value("second").toInt(-1);
    const int sorted = frame.value("sortedThrough").toInt(-1);
    const qreal width = stack ? 120.0 : qMin(90.0, area.width() / count);
    const qreal height = stack ? qMin(43.0, (area.height() - 28) / count) : 52.0;

    for (int index = 0; index < count; ++index) {
        const bool occupied = !ring || (index - head + count) % count < size;
        const QString value = stack ? QString(QChar(values[index].toInt()))
                            : hash ? values[index].toString()
                            : occupied ? QString::number(values[index].toInt())
                                       : QStringLiteral("空");
        const qreal x = stack ? area.center().x() - width / 2
                              : area.center().x() + width * (index - count / 2.0);
        const qreal y = stack ? area.center().y() + height * (count / 2.0 - index - 1)
                              : area.center().y() - height / 2;
        const QRectF box(x + 2, y + 2, qMax(1.0, width - 4), qMax(1.0, height - 4));
        cell(painter, box, value,
             index == active || index == first || index == second || (stack && index == count - 1),
             index <= sorted, !occupied);
        painter.setPen(muted);
        if (stack && index == count - 1) {
            painter.drawText(QRectF(box.right() + 8, y, 70, height), Qt::AlignVCenter,
                             QStringLiteral("栈顶"));
        } else if (!stack) {
            painter.drawText(QRectF(x, y + height + 3, width, 20), Qt::AlignCenter,
                             QStringLiteral("[%1]").arg(index));
            QString marker;
            if (ring && index == head)
                marker = QStringLiteral("队头");
            if (ring && index == tail)
                marker += marker.isEmpty() ? QStringLiteral("下次写入") : QStringLiteral(" / 写入");
            painter.drawText(QRectF(x, y + height + 24, width, 20), Qt::AlignCenter,
                             painter.fontMetrics().elidedText(marker, Qt::ElideRight, qFloor(width)));
        }
    }
}

void drawRecords(QPainter& painter, const QRectF& area, const QJsonObject& frame)
{
    const QJsonArray items = frame.value("items").toArray();
    const int count = static_cast<int>(items.size());
    if (count == 0)
        return;
    const qreal width = qMin(108.0, area.width() / count);
    const int first = frame.value("first").toInt(-1);
    const int second = frame.value("second").toInt(-1);
    for (int index = 0; index < count; ++index) {
        const auto item = items[index].toObject();
        const QRectF box(area.center().x() + width * (index - count / 2.0) + 2,
                         area.center().y() - 30, qMax(1.0, width - 4), 60);
        cell(painter, box,
             QStringLiteral("%1\n%2").arg(item.value("key").toInt())
                 .arg(item.value("label").toString()),
             index == first || index == second);
        painter.setPen(muted);
        painter.drawText(QRectF(box.left(), box.bottom() + 3, box.width(), 20),
                         Qt::AlignCenter, QStringLiteral("[%1]").arg(index));
    }
    painter.setPen(accent);
    painter.drawText(QRectF(area.left(), area.bottom() - 24, area.width(), 20),
                     Qt::AlignLeft | Qt::AlignVCenter,
                     QStringLiteral("比较次数：%1").arg(frame.value("comparisons").toInt()));
}

void drawMatrix(QPainter& painter, const QRectF& area, const QJsonObject& frame)
{
    const QJsonArray rows = frame.value("values").toArray();
    qsizetype columns = 0;
    for (const auto& row : rows)
        columns = qMax(columns, row.toArray().size());
    if (rows.isEmpty() || columns == 0)
        return;

    const qreal width = qMin(55.0, area.width() / (columns + 1));
    const qreal height = qMin(38.0, area.height() / (rows.size() + 1));
    const qreal x = area.center().x() - width * (columns + 1) / 2;
    const qreal y = area.center().y() - height * (rows.size() + 1) / 2;
    const int activeRow = frame.value("activeRow").toInt(-1);
    const int activeColumn = frame.value("activeColumn").toInt(-1);
    const QJsonArray path = frame.value("path").toArray();
    for (qsizetype column = 0; column < columns; ++column) {
        painter.setPen(muted);
        painter.drawText(QRectF(x + width * (column + 1), y, width, height), Qt::AlignCenter,
                         QString::number(column));
    }
    for (qsizetype row = 0; row < rows.size(); ++row) {
        painter.setPen(muted);
        painter.drawText(QRectF(x, y + height * (row + 1), width, height), Qt::AlignCenter,
                         QString::number(row));
        const auto values = rows[row].toArray();
        for (qsizetype column = 0; column < values.size(); ++column) {
            bool onPath = false;
            for (const auto& entry : path) {
                const auto point = entry.toArray();
                onPath |= point.size() == 2 && point[0].toInt() == row
                    && point[1].toInt() == column;
            }
            cell(painter, QRectF(x + width * (column + 1) + 1, y + height * (row + 1) + 1,
                                 qMax(1.0, width - 2), qMax(1.0, height - 2)),
                 QString::number(values[column].toInt()), row == activeRow && column == activeColumn,
                 onPath);
        }
    }
    const QString annotation = frame.value("annotation").toString();
    if (!annotation.isEmpty()) {
        painter.setPen(success);
        painter.drawText(QRectF(area.left(), area.bottom() - 22, area.width(), 20),
                         Qt::AlignLeft | Qt::AlignVCenter, annotation);
    }
}

void drawGraph(QPainter& painter, QRectF area, const QJsonObject& frame)
{
    const auto visited = frame.value("visited").toArray();
    const auto distances = frame.value("distances").toArray();
    const auto edges = frame.value("edges").toArray();
    const auto queue = frame.value("queue").toArray();
    const auto path = frame.value("path").toArray();
    const bool directed = frame.value("directed").toBool();
    const int active = frame.value("active").toInt(-1);
    const int count = static_cast<int>(visited.size());
    if (count == 0)
        return;

    const QRectF footer(area.left(), area.bottom() - 25, area.width(), 25);
    area.adjust(0, 0, 0, -28);
    const qreal radius = qMin(area.width(), area.height()) * 0.36;
    const qreal nodeRadius = qMin(23.0, radius * 2.5 / count);
    std::vector<QPointF> points;
    for (int index = 0; index < count; ++index) {
        const qreal angle = -std::numbers::pi / 2 + 2 * std::numbers::pi * index / count;
        points.push_back(area.center() + radius * QPointF(std::cos(angle), std::sin(angle)));
    }
    for (const auto& entry : edges) {
        const auto edge = entry.toArray();
        if (edge.size() < 3)
            continue;
        const int from = edge[0].toInt(-1);
        const int to = edge[1].toInt(-1);
        if (from < 0 || from >= count || to < 0 || to >= count)
            continue;
        if (from == to) {
            painter.setPen(edgeColor);
            painter.setBrush(Qt::NoBrush);
            painter.drawEllipse(points[from] + QPointF(nodeRadius, -nodeRadius), nodeRadius, nodeRadius);
            continue;
        }

        bool inPath = false;
        for (qsizetype index = 1; index < path.size(); ++index) {
            const int first = path[index - 1].toInt();
            const int second = path[index].toInt();
            inPath |= (first == from && second == to) || (!directed && second == from && first == to);
        }
        const QColor color = inPath ? success : edgeColor;
        painter.setPen(QPen(color, inPath ? 3 : 1.5));
        const QPointF delta = points[to] - points[from];
        const QPointF unit = delta / std::hypot(delta.x(), delta.y());
        const QPointF normal(-unit.y(), unit.x());
        const QPointF tip = points[to] - unit * nodeRadius;
        painter.drawLine(points[from] + unit * nodeRadius, tip);
        if (directed) {
            painter.setBrush(color);
            painter.drawPolygon(QPolygonF{tip, tip - unit * 9 + normal * 4,
                                          tip - unit * 9 - normal * 4});
        }
        if (frame.value("weighted").toBool()) {
            const auto center = (points[from] + points[to]) / 2;
            const QRectF label(center.x() - 13, center.y() - 9, 26, 18);
            painter.fillRect(label, background);
            painter.setPen(foreground);
            painter.drawText(label, Qt::AlignCenter, QString::number(edge[2].toInt()));
        }
    }

    const QString metric = frame.value("metric").toString();
    for (int index = 0; index < count; ++index) {
        circle(painter, points[index], nodeRadius, QString::number(index),
               index == active, index != active && visited[index].toBool());
        if (index < distances.size()) {
            const int distance = distances[index].toInt();
            const QString value = distance < 0 ? QStringLiteral("∞") : QString::number(distance);
            const QString text = metric.isEmpty() ? value : metric + QStringLiteral(" ") + value;
            const QPointF position = points[index] + QPointF(0, nodeRadius + 2);
            const QRectF label(position.x() - 31, position.y(), 62, 18);
            painter.fillRect(label, background);
            painter.setPen(muted);
            painter.drawText(label, Qt::AlignCenter, text);
        }
    }

    const bool showPath = !path.isEmpty();
    QStringList labels;
    for (const auto& value : showPath ? path : queue)
        labels << QString::number(value.toInt());
    const QString title = showPath ? QStringLiteral("路径  ") : frame.value("pendingLabel").toString();
    if (!title.isEmpty()) {
        painter.setPen(showPath ? success : muted);
        painter.drawText(footer, Qt::AlignVCenter,
                         title + (labels.isEmpty() ? QStringLiteral("空") : labels.join(
                             showPath ? QStringLiteral(" → ") : QStringLiteral("  "))));
    }
}
} // namespace

VisualCanvas::VisualCanvas(QWidget* parent) : QWidget(parent)
{
    setMinimumSize(480, 320);
}

void VisualCanvas::setFrame(const QJsonObject& frame)
{
    frame_ = frame;
    update();
}

void VisualCanvas::clear()
{
    setFrame({});
}

void VisualCanvas::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.fillRect(rect(), background);

    if (frame_.isEmpty()) {
        painter.setPen(muted);
        painter.drawText(rect(), Qt::AlignCenter, QStringLiteral("编译并运行后，在这里查看数据结构"));
        return;
    }

    const QRectF area = QRectF(rect()).adjusted(18, 16, -18, -18);
    const QString kind = frame_.value("kind").toString();
    if (kind == QStringLiteral("tree") || kind == QStringLiteral("heap"))
        drawTree(painter, area, frame_, kind == QStringLiteral("heap"));
    else if (kind == QStringLiteral("graph"))
        drawGraph(painter, area, frame_);
    else if (kind == QStringLiteral("matrix"))
        drawMatrix(painter, area, frame_);
    else if (kind == QStringLiteral("records"))
        drawRecords(painter, area, frame_);
    else if (kind == QStringLiteral("array") || kind == QStringLiteral("stack")
             || kind == QStringLiteral("ring") || kind == QStringLiteral("hash"))
        drawSequence(painter, area, frame_, kind);
    else {
        painter.setPen(foreground);
        painter.drawText(area, Qt::AlignCenter | Qt::TextWordWrap, frame_.value("message").toString());
    }
}
