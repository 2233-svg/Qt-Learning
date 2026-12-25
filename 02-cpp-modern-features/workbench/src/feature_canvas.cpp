#include "feature_canvas.hpp"

#include <QPainter>
#include <QPolygonF>
#include <QStringList>

#include <array>
#include <cmath>

namespace {
const QColor canvasBackground("#1e2330");
const QColor panelBackground("#263248");
const QColor inactiveFill("#2a3548");
const QColor textColor("#e8effb");
const QColor mutedColor("#b2c3da");
const QColor accentColor("#8abaff");
const QColor successColor("#9ce4c4");
const QColor lineColor("#586b8b");

QRectF centeredCard(QPainter& painter, const QRectF& box, const QString& label,
                    bool active = false, const QColor& border = lineColor)
{
    painter.setBrush(active ? QColor("#314a68") : inactiveFill);
    painter.setPen(QPen(active ? accentColor : border, active ? 2 : 1));
    painter.drawRoundedRect(box, 7, 7);
    painter.setPen(textColor);
    painter.drawText(box.adjusted(6, 4, -6, -4), Qt::AlignCenter | Qt::TextWordWrap, label);
    return box;
}

void arrow(QPainter& painter, QPointF from, QPointF to, const QString& label = {})
{
    painter.setPen(QPen(accentColor, 2));
    painter.drawLine(from, to);
    const QPointF direction = to - from;
    const qreal length = std::hypot(direction.x(), direction.y());
    if (length > 0) {
        const QPointF unit = direction / length;
        const QPointF normal(-unit.y(), unit.x());
        painter.setBrush(accentColor);
        painter.drawPolygon(QPolygonF{to, to - unit * 10 + normal * 5,
                                      to - unit * 10 - normal * 5});
    }
    if (!label.isEmpty()) {
        painter.setPen(mutedColor);
        painter.drawText(QRectF((from.x() + to.x()) / 2 - 45,
                                (from.y() + to.y()) / 2 - 21, 90, 20),
                         Qt::AlignCenter, label);
    }
}

QString kindFor(const QString& id)
{
    if (id == "11.02") return QStringLiteral("ownership");
    if (id == "11.03" || id == "14.07") return QStringLiteral("move");
    if (id == "11.05" || id == "14.01") return QStringLiteral("lambda");
    if (id == "20.02") return QStringLiteral("ranges");
    if (id == "17.03") return QStringLiteral("optional");
    if (id == "17.04") return QStringLiteral("variant");
    if (id == "17.05") return QStringLiteral("any");
    if (id == "23.01") return QStringLiteral("expected");
    if (id == "17.01" || id == "17.09" || id == "17.10") return QStringLiteral("tuple");
    if (id == "17.06") return QStringLiteral("string-view");
    if (id == "20.08") return QStringLiteral("span");
    if (id == "23.06") return QStringLiteral("mdspan");
    if (id == "20.03") return QStringLiteral("coroutine");
    if (id == "11.13") return QStringLiteral("thread");
    if (id == "20.09") return QStringLiteral("thread-stop");
    if (id == "20.04") return QStringLiteral("module");
    if (id == "20.01" || id == "17.02" || id == "11.12") return QStringLiteral("constraint");
    if (id == "11.09" || id == "14.03" || id == "20.06" || id == "20.10"
        || id == "23.03" || id == "23.04" || id == "23.05")
        return QStringLiteral("compile");
    if (id == "17.07") return QStringLiteral("path");
    return QStringLiteral("flow");
}

void drawDiagram(QPainter& painter, const QRectF& area, const QString& kind,
                 const QString& name, bool application)
{
    const qreal centerY = area.center().y();
    if (kind == QStringLiteral("ownership")) {
        const auto unique = centeredCard(painter, QRectF(area.left() + 12, centerY - 68, 165, 52),
                                         QStringLiteral("unique_ptr\n独占所有权"), true);
        const auto exclusive = centeredCard(painter, QRectF(area.left() + 220, centerY - 68, 145, 52),
                                            QStringLiteral("资源对象"));
        arrow(painter, {unique.right(), centerY - 42}, {exclusive.left(), centerY - 42},
              QStringLiteral("拥有"));
        const auto first = centeredCard(painter, QRectF(area.left() + 12, centerY + 20, 130, 48),
                                        QStringLiteral("shared_ptr A"), true);
        const auto second = centeredCard(painter, QRectF(area.left() + 12, centerY + 82, 130, 48),
                                         QStringLiteral("shared_ptr B"), true);
        const auto resource = centeredCard(painter, QRectF(area.left() + 250, centerY + 45, 125, 60),
                                           QStringLiteral("共享计数\nowners = 2"));
        arrow(painter, {first.right(), first.center().y()}, {resource.left(), resource.top() + 15});
        arrow(painter, {second.right(), second.center().y()}, {resource.left(), resource.bottom() - 15});
        centeredCard(painter, QRectF(area.right() - 196, centerY + 48, 180, 54),
                     QStringLiteral("weak_ptr 观察，不增加 owners"), false, successColor);
    } else if (kind == QStringLiteral("move")) {
        const auto source = centeredCard(painter, QRectF(area.left() + 18, centerY - 42, 180, 78),
                                         QStringLiteral("源对象\npayload = …"), true);
        const auto destination = centeredCard(painter, QRectF(area.right() - 208, centerY - 42, 190, 78),
                                              QStringLiteral("目标对象\n获得资源"));
        arrow(painter, {source.right(), centerY - 3}, {destination.left(), centerY - 3},
              QStringLiteral("std::move"));
        centeredCard(painter, QRectF(area.center().x() - 105, centerY + 65, 210, 48),
                     QStringLiteral("源对象仍有效\n值处于有效但未指定状态"));
    } else if (kind == QStringLiteral("lambda")) {
        centeredCard(painter, QRectF(area.left() + 12, centerY - 43, 142, 78),
                     QStringLiteral("捕获区\n值 / 引用 / move"), true);
        centeredCard(painter, QRectF(area.center().x() - 78, centerY - 43, 156, 78),
                     QStringLiteral("Lambda 闭包\noperator()"), true);
        centeredCard(painter, QRectF(area.right() - 154, centerY - 43, 142, 78),
                     QStringLiteral("调用参数\n结果"));
        arrow(painter, {area.left() + 154, centerY - 4}, {area.center().x() - 78, centerY - 4});
        arrow(painter, {area.center().x() + 78, centerY - 4}, {area.right() - 154, centerY - 4});
        centeredCard(painter, QRectF(area.center().x() - 130, centerY + 72, 260, 42),
                     QStringLiteral("泛型 Lambda 在调用时推导形参类型"));
    } else if (kind == QStringLiteral("ranges")) {
        const std::array<QString, 4> labels{
            QStringLiteral("原范围\n1 2 3 4 5"), QStringLiteral("filter odd\n1 3 5"),
            QStringLiteral("transform ×2\n2 6 10"), QStringLiteral("排序结果\n2 6 10")};
        const qreal width = (area.width() - 44) / 4;
        for (int index = 0; index < 4; ++index) {
            const QRectF box(area.left() + index * (width + 14), centerY - 36, width, 72);
            centeredCard(painter, box, labels[static_cast<std::size_t>(index)], index == 1 || index == 2);
            if (index < 3)
                arrow(painter, {box.right(), centerY}, {box.right() + 14, centerY});
        }
    } else if (kind == QStringLiteral("optional") || kind == QStringLiteral("variant")
               || kind == QStringLiteral("any") || kind == QStringLiteral("expected")) {
        QString leftTitle;
        QString rightTitle;
        QString output;
        if (kind == QStringLiteral("optional")) {
            leftTitle = QStringLiteral("optional<int>\n有值 25");
            rightTitle = QStringLiteral("optional<int>\nstd::nullopt");
            output = QStringLiteral("has_value()\nvalue() / fallback");
        } else if (kind == QStringLiteral("variant")) {
            leftTitle = QStringLiteral("variant\nint: 42");
            rightTitle = QStringLiteral("variant\nstring: read");
            output = QStringLiteral("std::visit\n按当前替代类型分派");
        } else if (kind == QStringLiteral("any")) {
            leftTitle = QStringLiteral("any\n存入 int");
            rightTitle = QStringLiteral("any\n存入 string");
            output = QStringLiteral("any_cast<T>\n类型必须匹配");
        } else {
            leftTitle = QStringLiteral("expected<T,E>\nvalue = 25");
            rightTitle = QStringLiteral("expected<T,E>\nerror = invalid");
            output = QStringLiteral("operator bool\nvalue() / error()");
        }
        centeredCard(painter, QRectF(area.left() + 18, centerY - 55, 190, 72), leftTitle, true);
        centeredCard(painter, QRectF(area.left() + 18, centerY + 35, 190, 72), rightTitle);
        centeredCard(painter, QRectF(area.right() - 210, centerY - 12, 190, 72), output);
        arrow(painter, {area.left() + 208, centerY - 19}, {area.right() - 210, centerY - 6});
        arrow(painter, {area.left() + 208, centerY + 68}, {area.right() - 210, centerY + 8});
    } else if (kind == QStringLiteral("tuple")) {
        centeredCard(painter, QRectF(area.left() + 22, centerY - 48, 225, 96),
                     QStringLiteral("pair / tuple\n(2, Finish Lambda kata)"), true);
        centeredCard(painter, QRectF(area.right() - 235, centerY - 70, 210, 54),
                     QStringLiteral("id = 2"));
        centeredCard(painter, QRectF(area.right() - 235, centerY + 20, 210, 54),
                     QStringLiteral("title = Finish Lambda kata"));
        arrow(painter, {area.left() + 247, centerY - 12}, {area.right() - 235, centerY - 42});
        arrow(painter, {area.left() + 247, centerY + 22}, {area.right() - 235, centerY + 46});
    } else if (kind == QStringLiteral("span") || kind == QStringLiteral("mdspan")) {
        if (kind == QStringLiteral("span")) {
            for (int index = 0; index < 5; ++index) {
                const QRectF box(area.center().x() - 235 + index * 94, centerY - 22, 88, 48);
                centeredCard(painter, box, QString::number((index + 1) * 10),
                             index >= 1 && index <= 3);
                painter.setPen(mutedColor);
                painter.drawText(QRectF(box.left(), box.bottom() + 4, box.width(), 20),
                                 Qt::AlignCenter, QStringLiteral("[%1]").arg(index));
            }
            centeredCard(painter, QRectF(area.center().x() - 142, centerY + 64, 284, 44),
                         QStringLiteral("span 只描述连续区间\n不拥有底层数据"));
        } else {
            for (int row = 0; row < 2; ++row) {
                for (int column = 0; column < 7; ++column) {
                    const QRectF box(area.center().x() - 246 + column * 70,
                                     centerY - 70 + row * 56, 64, 48);
                    centeredCard(painter, box,
                                 QString::number(10 + row * 5 + column * 3),
                                 row == 1 && column == 3);
                }
            }
            centeredCard(painter, QRectF(area.center().x() - 155, centerY + 58, 310, 44),
                         QStringLiteral("mdspan[row, column] 映射到线性存储"));
        }
    } else if (kind == QStringLiteral("string-view")) {
        const auto storage = centeredCard(
            painter, QRectF(area.left() + 4, centerY - 43, 156, 86),
            QStringLiteral("std::string\nModern C++"), true);
        const auto view = centeredCard(painter,
                     QRectF(area.center().x() - 71, centerY - 48, 142, 96),
                     QStringLiteral("string_view\n\"dern C\"\ndata + size"), true,
                     successColor);
        const auto borrowed = centeredCard(painter,
                     QRectF(area.right() - 164, centerY - 43, 160, 86),
                     QStringLiteral("不拥有字符\n需保证原字符串存活"));
        arrow(painter, {storage.right(), centerY}, {view.left(), centerY});
        arrow(painter, {view.right(), centerY}, {borrowed.left(), centerY});
        painter.setPen(mutedColor);
        painter.drawText(QRectF(area.left(), centerY + 57, area.width(), 22),
                         Qt::AlignCenter,
                         QStringLiteral("string_view 只记录字符区间，不延长原字符串的生命周期"));
    } else if (kind == QStringLiteral("coroutine")) {
        centeredCard(painter, QRectF(area.left() + 12, centerY - 32, 142, 64),
                     QStringLiteral("生成器\nco_yield"), true);
        const std::array<QString, 4> values{
            QStringLiteral("yield 1"), QStringLiteral("yield 1"),
            QStringLiteral("yield 2"), QStringLiteral("yield 3")};
        for (int index = 0; index < 4; ++index) {
            const qreal x = area.left() + 180 + index * 92;
            const QRectF box(x, centerY - 24, 78, 48);
            centeredCard(painter, box, values[static_cast<std::size_t>(index)], index == 1);
            if (index == 0)
                arrow(painter, {area.left() + 154, centerY}, {x, centerY});
            if (index < 3)
                arrow(painter, {box.right(), centerY}, {box.right() + 14, centerY});
        }
        painter.setPen(mutedColor);
        painter.drawText(QRectF(area.left() + 177, centerY + 42, area.width() - 180, 22),
                         Qt::AlignCenter, QStringLiteral("co_yield 暂停 · 调用方取值 · 恢复执行"));
    } else if (kind == QStringLiteral("thread") || kind == QStringLiteral("thread-stop")) {
        centeredCard(painter, QRectF(area.left() + 20, centerY - 65, 190, 52),
                     QStringLiteral("工作线程 A\n请求 / 处理"), true);
        centeredCard(painter, QRectF(area.left() + 20, centerY + 24, 190, 52),
                     QStringLiteral("工作线程 B\n请求 / 处理"));
        centeredCard(painter, QRectF(area.center().x() - 66, centerY - 42, 132, 96),
                     kind == QStringLiteral("thread-stop")
                         ? QStringLiteral("stop_token\n请求安全停止")
                         : QStringLiteral("mutex\n互斥访问"), true);
        centeredCard(painter, QRectF(area.right() - 175, centerY - 35, 155, 82),
                     QStringLiteral("共享计数\n2000 次更新"));
        arrow(painter, {area.left() + 210, centerY - 39}, {area.center().x() - 66, centerY - 20});
        arrow(painter, {area.left() + 210, centerY + 50}, {area.center().x() - 66, centerY + 26});
        arrow(painter, {area.center().x() + 66, centerY + 6}, {area.right() - 175, centerY + 6});
    } else if (kind == QStringLiteral("module")) {
        const QString module = application ? QStringLiteral("study.plan")
                                           : QStringLiteral("practice.math");
        const auto provider = centeredCard(
            painter, QRectF(area.left() + 25, centerY - 42, 215, 84),
            QStringLiteral("%1\n模块接口与 export").arg(module), true);
        const auto consumer = centeredCard(
            painter, QRectF(area.right() - 240, centerY - 42, 215, 84),
            QStringLiteral("main.cpp\nimport %1;").arg(module));
        arrow(painter, {consumer.left(), centerY}, {provider.right(), centerY},
              QStringLiteral("导入"));
    } else if (kind == QStringLiteral("compile")) {
        centeredCard(painter, QRectF(area.left() + 20, centerY - 50, area.width() / 2 - 32, 100),
                     QStringLiteral("编译期\nconstexpr / consteval\n静态检查与常量计算"), true);
        centeredCard(painter, QRectF(area.center().x() + 10, centerY - 50, area.width() / 2 - 32, 100),
                     QStringLiteral("运行期\n实际参数与普通计算\n生成可执行结果"));
        arrow(painter, {area.center().x() - 22, centerY}, {area.center().x() + 10, centerY});
    } else if (kind == QStringLiteral("constraint")) {
        centeredCard(painter, QRectF(area.left() + 15, centerY - 40, 165, 80),
                     QStringLiteral("候选类型\nT"));
        centeredCard(painter, QRectF(area.center().x() - 85, centerY - 40, 170, 80),
                     QStringLiteral("requires\n检查表达式"), true);
        centeredCard(painter, QRectF(area.right() - 180, centerY - 55, 165, 50),
                     QStringLiteral("满足约束\n模板可用"), true, successColor);
        centeredCard(painter, QRectF(area.right() - 180, centerY + 16, 165, 50),
                     QStringLiteral("不满足\n候选被排除"));
        arrow(painter, {area.left() + 180, centerY}, {area.center().x() - 85, centerY});
        arrow(painter, {area.center().x() + 85, centerY - 8},
              {area.right() - 180, centerY - 30}, QStringLiteral("true"));
        arrow(painter, {area.center().x() + 85, centerY + 10},
              {area.right() - 180, centerY + 40}, QStringLiteral("false"));
    } else if (kind == QStringLiteral("path")) {
        const std::array<QString, 3> parts{
            QStringLiteral("plans"), QStringLiteral("/"), QStringLiteral("today.txt")};
        for (int index = 0; index < 3; ++index) {
            const qreal x = area.center().x() - 222 + index * 145;
            const QRectF box(x, centerY - 30, 126, 60);
            centeredCard(painter, box, parts[static_cast<std::size_t>(index)], index != 1);
            if (index < 2)
                arrow(painter, {box.right(), centerY}, {box.right() + 19, centerY});
        }
        painter.setPen(mutedColor);
        painter.drawText(QRectF(area.left(), centerY + 56, area.width(), 24),
                         Qt::AlignCenter, QStringLiteral("组合路径对象，不自动读写文件"));
    } else {
        centeredCard(painter, QRectF(area.left() + 15, centerY - 38, 175, 76),
                     application ? QStringLiteral("学习计划\n任务与属性")
                                 : QStringLiteral("示例输入\n变量与表达式"));
        centeredCard(painter, QRectF(area.center().x() - 86, centerY - 38, 172, 76),
                     QStringLiteral("当前特性\n%1").arg(name), true);
        centeredCard(painter, QRectF(area.right() - 190, centerY - 38, 175, 76),
                     QStringLiteral("运行输出\n观察代码行为"));
        arrow(painter, {area.left() + 190, centerY}, {area.center().x() - 86, centerY});
        arrow(painter, {area.center().x() + 86, centerY}, {area.right() - 190, centerY});
    }
}
} // namespace

FeatureCanvas::FeatureCanvas(QWidget* parent) : QWidget(parent)
{
    setMinimumSize(400, 260);
}

void FeatureCanvas::setLesson(const QString& id, const QString& name,
                              const QString& situation, bool application)
{
    id_ = id;
    name_ = name;
    situation_ = situation;
    application_ = application;
    actual_.clear();
    status_ = QStringLiteral("待运行");
    executionStage_ = -1;
    update();
}

void FeatureCanvas::setExecutionStage(int stage, const QString& status)
{
    executionStage_ = stage;
    status_ = status;
    update();
}

void FeatureCanvas::setActualResult(const QString& result)
{
    actual_ = result;
    update();
}

void FeatureCanvas::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.fillRect(rect(), canvasBackground);
    const QRectF area = QRectF(rect()).adjusted(18, 14, -18, -14);

    painter.setPen(textColor);
    painter.drawText(QRectF(area.left(), area.top(), area.width(), 30),
                     Qt::AlignLeft | Qt::AlignVCenter,
                     id_ + QStringLiteral("  ·  ") + name_);
    painter.setPen(mutedColor);
    painter.drawText(QRectF(area.left(), area.top() + 30, area.width(), 42),
                     Qt::AlignLeft | Qt::AlignTop | Qt::TextWordWrap, situation_);

    const QRectF diagramArea(area.left(), area.top() + 78, area.width(), area.height() - 165);
    painter.fillRect(diagramArea, canvasBackground);
    drawDiagram(painter, diagramArea, kindFor(id_), name_, application_);

    const QStringList stages{QStringLiteral("配置"), QStringLiteral("编译"), QStringLiteral("运行")};
    const qreal totalWidth = qMin(area.width(), 350.0);
    const qreal stageWidth = totalWidth / stages.size();
    const qreal stageTop = area.bottom() - 70;
    for (int index = 0; index < stages.size(); ++index) {
        const QRectF stage(area.left() + index * stageWidth, stageTop,
                           stageWidth - 8, 28);
        painter.setBrush(index == executionStage_ ? QColor("#314a68") : panelBackground);
        painter.setPen(QPen(index == executionStage_ ? accentColor : lineColor,
                            index == executionStage_ ? 2 : 1));
        painter.drawRoundedRect(stage, 4, 4);
        painter.setPen(index <= executionStage_ ? textColor : mutedColor);
        painter.drawText(stage, Qt::AlignCenter, stages[index]);
    }

    const QRectF resultBox(area.left(), area.bottom() - 34, area.width(), 32);
    painter.setBrush(panelBackground);
    painter.setPen(QPen(executionStage_ == 3 ? successColor : lineColor, 1));
    painter.drawRoundedRect(resultBox, 4, 4);
    const QString resultText = actual_.isEmpty()
        ? status_ : QStringLiteral("实际：%1 · %2").arg(actual_, status_);
    painter.setPen(executionStage_ == 3 ? successColor : textColor);
    painter.drawText(resultBox.adjusted(8, 0, -8, 0), Qt::AlignLeft | Qt::AlignVCenter,
                     painter.fontMetrics().elidedText(resultText, Qt::ElideRight,
                                                      qMax(0, qFloor(resultBox.width()) - 16)));
}
