#include "visual_canvas.hpp"

#include <QHash>
#include <QHelpEvent>
#include <QJsonArray>
#include <QPainter>
#include <QPainterPath>
#include <QPolygonF>
#include <QStringList>
#include <QToolTip>
#include <QVector>

#include <algorithm>
#include <array>
#include <cmath>
#include <functional>
#include <numbers>
#include <vector>

namespace {
const QColor background("#1c2330");
const QColor foreground("#edf4ff");
const QColor muted("#adc0dc");
const QColor edgeColor("#6584ae");
const QColor accent("#8bc5fb");
const QColor success("#87dfbb");

void cell(QPainter& painter, const QRectF& box, const QString& text,
          bool active, bool complete = false, bool empty = false)
{
    painter.setBrush(active ? QColor("#324d6a")
                            : complete ? QColor("#294b44")
                                       : empty ? background : QColor("#2b364a"));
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
    painter.setBrush(active && !complete ? QColor("#324d6a")
                                         : complete ? QColor("#294b44") : QColor("#2b364a"));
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

struct PointerNode {
    QString address;
    QString value;
    QString firstLink;
    QString secondLink;
    int height = 0;
    std::array<int, 2> targets{-1, -1};
};

struct PointerFrame {
    QList<PointerNode> nodes;
    int root = -1;
    int active = -1;
    bool tree = false;
};

PointerFrame readPointers(const QJsonObject& frame)
{
    PointerFrame result;
    result.tree = frame.value("kind").toString() == QStringLiteral("pointerTree");
    QHash<QString, int> indices;
    for (const auto entry : frame.value("nodes").toArray()) {
        const auto node = entry.toObject();
        const auto address = node.value("address").toString();
        indices.insert(address, static_cast<int>(result.nodes.size()));
        result.nodes.append({address, QString::number(node.value(result.tree ? "key" : "value").toInt()),
                             node.value(result.tree ? "left" : "next").toString(),
                             node.value("right").toString(), node.value("height").toInt()});
    }
    for (auto& node : result.nodes) {
        node.targets = {indices.value(node.firstLink, -1), indices.value(node.secondLink, -1)};
    }
    result.root = indices.value(frame.value(result.tree ? "root" : "head").toString(), -1);
    result.active = indices.value(frame.value("active").toString(), -1);
    return result;
}

QList<QList<int>> pointerLevels(const PointerFrame& frame)
{
    if (frame.root < 0)
        return {};
    if (!frame.tree) {
        QList<int> order;
        for (int index = 0; index < frame.nodes.size(); ++index)
            order.append(index);
        return {order};
    }

    QList<QList<int>> levels{{frame.root}};
    QList<bool> seen(frame.nodes.size(), false);
    seen[frame.root] = true;
    while (true) {
        QList<int> nextLevel;
        for (int index : levels.last()) {
            for (int target : frame.nodes[index].targets) {
                if (target >= 0 && !seen[target]) {
                    seen[target] = true;
                    nextLevel.append(target);
                }
            }
        }
        if (nextLevel.isEmpty())
            return levels;
        levels.append(std::move(nextLevel));
    }
}

QString pointerText(const QString& link)
{
    return link.isEmpty() ? QStringLiteral("nullptr") : link;
}

void pointerArrow(QPainter& painter, const QList<QPointF>& route, const QColor& color)
{
    QPainterPath path(route.first());
    for (qsizetype index = 1; index < route.size(); ++index)
        path.lineTo(route[index]);
    painter.setPen(QPen(color, 2));
    painter.setBrush(Qt::NoBrush);
    painter.drawPath(path);
    const auto tip = route.last();
    const auto difference = tip - route[route.size() - 2];
    const qreal length = std::hypot(difference.x(), difference.y());
    if (length == 0)
        return;
    const auto unit = difference / length;
    const QPointF normal(-unit.y(), unit.x());
    painter.setBrush(color);
    painter.drawPolygon(QPolygonF{tip, tip - unit * 8 + normal * 4, tip - unit * 8 - normal * 4});
}

constexpr qreal pointerCardWidth = 142;
constexpr qreal pointerCardHeight = 81;
constexpr qreal pointerPitch = 176;
constexpr qreal pointerLevelHeight = 127;

QList<QRectF> pointerBoxes(const PointerFrame& frame, const QRectF& area)
{
    const auto levels = pointerLevels(frame);
    QList<QRectF> boxes(frame.nodes.size());
    const qreal top = frame.tree ? area.top() + 38 : area.center().y() - 46;
    for (qsizetype depth = 0; depth < levels.size(); ++depth) {
        const auto& nodes = levels[depth];
        for (qsizetype rank = 0; rank < nodes.size(); ++rank) {
            const qreal x = area.center().x() + (rank - (nodes.size() - 1) / 2.0) * pointerPitch;
            boxes[nodes[rank]] = QRectF(x - pointerCardWidth / 2, top + depth * pointerLevelHeight,
                                        pointerCardWidth, pointerCardHeight);
        }
    }
    return boxes;
}

void drawPointers(QPainter& painter, const QRectF& area, const QJsonObject& snapshot,
                  QList<QPair<QRectF, QString>>& labels)
{
    const auto frame = readPointers(snapshot);
    const QString entryName = frame.tree ? QStringLiteral("root") : QStringLiteral("head");
    painter.setPen(accent);
    const QString entry = frame.root < 0 ? QStringLiteral("nullptr") : frame.nodes[frame.root].address;
    painter.drawText(QRectF(area.left(), area.top(), area.width(), 24),
                     Qt::AlignLeft | Qt::AlignVCenter, entryName + QStringLiteral(" → ") + entry);
    if (frame.tree && frame.root >= 0) {
        painter.setPen(muted);
        painter.drawText(QRectF(area.left(), area.top(), area.width(), 24),
                         Qt::AlignRight | Qt::AlignVCenter, QStringLiteral("∅ = nullptr"));
    }
    if (frame.root < 0)
        return;

    const auto boxes = pointerBoxes(frame, area);

    const QColor loopColor("#f0bf79");
    for (qsizetype index = 0; index < frame.nodes.size(); ++index) {
        const auto& box = boxes[index];
        const auto& node = frame.nodes[index];
        for (int slot = 0; slot < (frame.tree ? 2 : 1); ++slot) {
            const int target = node.targets[slot];
            if (target < 0)
                continue;
            const auto& child = boxes[target];
            if (frame.tree && child.top() > box.top()) {
                const QPointF from(box.left() + box.width() * (slot == 0 ? 0.25 : 0.75), box.bottom());
                const QPointF to(child.center().x(), child.top() - 2);
                pointerArrow(painter, {from, to}, target == frame.active ? accent : edgeColor);
            } else if (!frame.tree && target > index) {
                const qreal y = box.bottom() - 15;
                pointerArrow(painter, {{box.right(), y}, {child.left() - 2, y}}, accent);
            } else {
                // A repeated address is still an edge to that exact node.
                const qreal lane = qMax(box.bottom(), child.bottom()) + 19 + slot * 7;
                const qreal startX = box.left() + box.width() * (slot == 0 ? 0.7 : 0.85);
                const qreal endX = child.left() + child.width() * 0.25;
                pointerArrow(painter, {{startX, box.bottom()}, {startX, lane},
                                      {endX, lane}, {endX, child.bottom() + 2}}, loopColor);
            }
        }
    }

    for (qsizetype index = 0; index < frame.nodes.size(); ++index) {
        const auto& box = boxes[index];
        const auto& node = frame.nodes[index];
        const bool active = index == frame.active;
        const QColor border = active && snapshot.value("found").toBool() ? success
            : active || index == frame.root ? accent : edgeColor;
        painter.setPen(QPen(border, active ? 2 : 1));
        painter.setBrush(active ? QColor("#304b67") : QColor("#28364b"));
        painter.drawRoundedRect(box, 6, 6);

        QString value = (frame.tree ? QStringLiteral("key  ") : QStringLiteral("value  ")) + node.value;
        if (frame.tree && snapshot.value("showHeight").toBool())
            value += QStringLiteral("   高 %1").arg(node.height);
        painter.setPen(foreground);
        painter.drawText(box.adjusted(6, 3, -6, -54), Qt::AlignCenter, value);
        painter.setPen(muted);
        painter.drawText(box.adjusted(4, 26, -4, -31), Qt::AlignCenter, node.address);

        const qreal splitY = box.bottom() - 27;
        painter.setPen(edgeColor);
        painter.drawLine(QPointF(box.left(), splitY), QPointF(box.right(), splitY));
        if (frame.tree)
            painter.drawLine(QPointF(box.center().x(), splitY), QPointF(box.center().x(), box.bottom()));
        const int linkCount = frame.tree ? 2 : 1;
        for (int slot = 0; slot < linkCount; ++slot) {
            const auto target = node.targets[slot];
            const QString name = frame.tree ? (slot == 0 ? QStringLiteral("left") : QStringLiteral("right"))
                                             : QStringLiteral("next");
            const QString valueText = target < 0
                ? (frame.tree ? name + QStringLiteral(" ∅") : name + QStringLiteral(" → nullptr"))
                : name + QStringLiteral(" →");
            painter.setPen(target < 0 ? muted : accent);
            const qreal slotWidth = box.width() / linkCount;
            painter.drawText(QRectF(box.left() + slot * slotWidth, splitY, slotWidth, 27),
                             Qt::AlignCenter, valueText);
        }

        QString details = QStringLiteral("%1\n%2 = %3\n%4 = %5")
            .arg(node.address, frame.tree ? QStringLiteral("key") : QStringLiteral("value"), node.value,
                 frame.tree ? QStringLiteral("left") : QStringLiteral("next"), pointerText(node.firstLink));
        if (frame.tree)
            details += QStringLiteral("\nright = ") + pointerText(node.secondLink);
        labels.append({box, details});
    }
}

void drawPlot(QPainter& painter, const QRectF& area, const QJsonObject& frame)
{
    const auto data = frame.value("points").toArray();
    if (data.isEmpty())
        return;

    QVector<QPointF> points;
    for (const auto& item : data) {
        const auto pair = item.toArray();
        points.push_back(QPointF(pair.at(0).toDouble(), pair.at(1).toDouble()));
    }

    const auto [minX, maxX] = std::minmax_element(points.begin(), points.end(),
        [](const QPointF& a, const QPointF& b) { return a.x() < b.x(); });
    const auto [minY, maxY] = std::minmax_element(points.begin(), points.end(),
        [](const QPointF& a, const QPointF& b) { return a.y() < b.y(); });
    const auto bounds = frame.value("bounds").toArray();
    const auto xMin = bounds.size() == 4 ? bounds.at(0).toDouble() : minX->x();
    const auto xMax = bounds.size() == 4 ? bounds.at(1).toDouble() : maxX->x();
    const auto yMin = bounds.size() == 4 ? bounds.at(2).toDouble() : minY->y();
    const auto yMax = bounds.size() == 4 ? bounds.at(3).toDouble() : maxY->y();
    const auto xRange = xMax > xMin ? xMax - xMin : 1.0;
    const auto yRange = yMax > yMin ? yMax - yMin : 1.0;
    const QRectF graph = area.adjusted(36, 18, -18, -26);
    const auto x = [&](qreal value) {
        return graph.left() + (value - xMin) / xRange * graph.width();
    };
    const auto y = [&](qreal value) {
        return graph.bottom() - (value - yMin) / yRange * graph.height();
    };

    painter.setPen(edgeColor);
    painter.drawLine(graph.topLeft(), graph.bottomLeft());
    painter.drawLine(graph.bottomLeft(), graph.bottomRight());
    painter.setPen(muted);
    painter.drawText(QPointF(area.left(), graph.top()), QString::number(yMax, 'g', 5));
    painter.drawText(QPointF(area.left(), graph.bottom()), QString::number(yMin, 'g', 5));
    painter.drawText(QPointF(graph.left(), graph.bottom() + 18), QString::number(xMin, 'g', 5));
    painter.drawText(QPointF(graph.right() - 26, graph.bottom() + 18), QString::number(xMax, 'g', 5));

    QPolygonF line;
    for (const QPointF& point : points)
        line << QPointF(x(point.x()), y(point.y()));
    painter.setClipRect(graph.adjusted(-5, -5, 5, 5));
    painter.setPen(QPen(accent, 2));
    painter.drawPolyline(line);
    painter.setBrush(accent);
    painter.drawEllipse(line.last(), 5, 5);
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
    const auto names = frame.value("labels").toArray();
    const auto distances = frame.value("distances").toArray();
    const auto edges = frame.value("edges").toArray();
    const auto queue = frame.value("queue").toArray();
    const auto path = frame.value("path").toArray();
    const bool directed = frame.value("directed").toBool();
    const int active = frame.value("active").toInt(-1);
    const int count = frame.value("vertexCount").toInt(static_cast<int>(visited.size()));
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
        const bool wasVisited = index < visited.size() && visited[index].toBool();
        circle(painter, points[index], nodeRadius, QString::number(index),
               index == active, index != active && wasVisited);
        if (index < names.size()) {
            const qreal labelY = points[index].y() > area.center().y()
                ? points[index].y() + nodeRadius + 3 : points[index].y() - nodeRadius - 25;
            const QRectF label(points[index].x() - 55, labelY, 110, 22);
            painter.fillRect(label, background);
            painter.setPen(foreground);
            painter.drawText(label, Qt::AlignCenter, painter.fontMetrics()
                .elidedText(names.at(index).toString(), Qt::ElideRight, 106));
        }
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
    setMinimumSize(minimumSizeHint());
}

void VisualCanvas::setFrame(const QJsonObject& frame)
{
    frame_ = frame;
    pointerLabels_.clear();
    setMinimumSize(minimumSizeHint());
    update();
}

void VisualCanvas::clear()
{
    setFrame({});
}

QSize VisualCanvas::minimumSizeHint() const
{
    const auto kind = frame_.value("kind").toString();
    QSize minimum(400, 260);
    if (kind == QStringLiteral("pointerTree") || kind == QStringLiteral("list")) {
        const auto levels = pointerLevels(readPointers(frame_));
        qsizetype width = 0;
        for (const auto& level : levels)
            width = qMax(width, level.size());
        minimum = minimum.expandedTo(QSize(qCeil(width * pointerPitch + 18),
                                           qCeil(levels.size() * pointerLevelHeight + 76)));
    }
    return minimum;
}

std::optional<QPoint> VisualCanvas::focusedPointer() const
{
    const auto kind = frame_.value("kind").toString();
    if (kind != QStringLiteral("pointerTree") && kind != QStringLiteral("list"))
        return std::nullopt;
    const auto frame = readPointers(frame_);
    if (frame.root < 0)
        return QPoint{};
    const auto boxes = pointerBoxes(frame, QRectF(rect()).adjusted(18, 16, -18, -18));
    return boxes[frame.active < 0 ? frame.root : frame.active].center().toPoint();
}

bool VisualCanvas::event(QEvent* event)
{
    if (event->type() != QEvent::ToolTip)
        return QWidget::event(event);

    const auto* help = static_cast<QHelpEvent*>(event);
    for (const auto& [box, text] : pointerLabels_) {
        if (box.contains(help->pos())) {
            QToolTip::showText(help->globalPos(), text, this, box.toAlignedRect());
            return true;
        }
    }
    QToolTip::hideText();
    event->ignore();
    return true;
}

void VisualCanvas::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.fillRect(rect(), background);

    if (frame_.isEmpty()) {
        painter.setPen(muted);
        painter.drawText(rect(), Qt::AlignCenter, QStringLiteral("运行本节后，在这里观察数据结构"));
        return;
    }

    const QRectF area = QRectF(rect()).adjusted(18, 16, -18, -18);
    const QString kind = frame_.value("kind").toString();
    pointerLabels_.clear();
    if (kind == QStringLiteral("pointerTree") || kind == QStringLiteral("list"))
        drawPointers(painter, area, frame_, pointerLabels_);
    else if (kind == QStringLiteral("tree")) {
        painter.setPen(muted);
        painter.drawText(QRectF(area.left(), area.top(), area.width(), 22),
                         Qt::AlignLeft | Qt::AlignVCenter, QStringLiteral("索引树 · 按下标连接"));
        drawTree(painter, area.adjusted(0, 22, 0, 0), frame_, false);
    } else if (kind == QStringLiteral("heap"))
        drawTree(painter, area, frame_, true);
    else if (kind == QStringLiteral("graph"))
        drawGraph(painter, area, frame_);
    else if (kind == QStringLiteral("matrix"))
        drawMatrix(painter, area, frame_);
    else if (kind == QStringLiteral("records"))
        drawRecords(painter, area, frame_);
    else if (kind == QStringLiteral("plot"))
        drawPlot(painter, area, frame_);
    else if (kind == QStringLiteral("array") || kind == QStringLiteral("stack")
             || kind == QStringLiteral("ring") || kind == QStringLiteral("hash"))
        drawSequence(painter, area, frame_, kind);
    else {
        painter.setPen(foreground);
        painter.drawText(area, Qt::AlignCenter | Qt::TextWordWrap, frame_.value("message").toString());
    }
}
