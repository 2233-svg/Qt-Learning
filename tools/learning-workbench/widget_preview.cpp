#include "widget_preview.hpp"

#include <QGraphicsItem>
#include <QGraphicsScene>
#include <QGraphicsView>
#include <QHeaderView>
#include <QJsonObject>
#include <QLabel>
#include <QMouseEvent>
#include <QPainter>
#include <QPushButton>
#include <QSignalBlocker>
#include <QSplitter>
#include <QTreeWidget>
#include <QVBoxLayout>
#include <algorithm>
#include <cmath>

namespace {
class FormCanvas final : public QGraphicsView {
public:
    using QGraphicsView::QGraphicsView;

protected:
    void drawBackground(QPainter* painter, const QRectF& area) override
    {
        painter->fillRect(area, QColor("#e4e9ef"));
        const qreal step = painter->worldTransform().m11() < 0.5 ? 32.0 : 16.0;
        const qreal firstX = std::ceil(area.left() / step) * step;
        const qreal firstY = std::ceil(area.top() / step) * step;
        painter->setPen(QPen(QColor("#9ca9b9"), 1.0));
        for (qreal y = firstY; y < area.bottom(); y += step) {
            for (qreal x = firstX; x < area.right(); x += step)
                painter->drawPoint(QPointF(x, y));
        }
    }
};

QRectF objectRect(const QJsonObject& object)
{
    const auto values = object.value("rect").toArray();
    if (values.size() != 4)
        return {};
    return {values.at(0).toDouble(), values.at(1).toDouble(),
            values.at(2).toDouble(), values.at(3).toDouble()};
}
}

WidgetPreview::WidgetPreview(QWidget* parent) : QWidget(parent)
{
    auto* column = new QVBoxLayout(this);
    column->setContentsMargins(0, 0, 0, 0);
    auto* tools = new QHBoxLayout;
    auto* label = new QLabel(QStringLiteral("界面画板"));
    label->setObjectName(QStringLiteral("widgetPanelTitle"));
    tools->addWidget(label);
    sizeLabel_ = new QLabel;
    sizeLabel_->setObjectName(QStringLiteral("widgetCanvasSize"));
    sizeLabel_->setTextFormat(Qt::PlainText);
    tools->addWidget(sizeLabel_, 1);
    const auto zoomButton = [this, tools](const QString& name, const QString& hint, qreal factor) {
        auto* button = new QPushButton(name);
        button->setAccessibleName(hint);
        button->setToolTip(hint);
        tools->addWidget(button);
        connect(button, &QPushButton::clicked, this, [this, factor] {
            zoom_ = factor == 0 ? 0 : qBound(0.125, view_->transform().m11() * factor, 4.0);
            updateZoom();
        });
    };
    zoomButton(QStringLiteral("−"), QStringLiteral("缩小画板"), 0.8);
    zoomButton(QStringLiteral("+"), QStringLiteral("放大画板"), 1.25);
    zoomButton(QStringLiteral("适应"), QStringLiteral("适应画板尺寸"), 0);
    column->addLayout(tools);

    sourceChanged_ = new QLabel(QStringLiteral("代码已修改。运行本节以更新画板。"));
    sourceChanged_->setObjectName(QStringLiteral("widgetSourceChanged"));
    sourceChanged_->hide();
    column->addWidget(sourceChanged_);

    auto* split = new QSplitter(Qt::Horizontal);
    split->setChildrenCollapsible(false);
    scene_ = new QGraphicsScene(this);
    view_ = new FormCanvas(scene_);
    view_->setObjectName(QStringLiteral("widgetPreview"));
    view_->setAccessibleName(QStringLiteral("Qt 界面画板"));
    view_->setRenderHint(QPainter::SmoothPixmapTransform);
    view_->setMinimumWidth(158);
    view_->viewport()->installEventFilter(this);
    split->addWidget(view_);

    auto* inspector = new QSplitter(Qt::Vertical);
    inspector->setMinimumWidth(166);
    inspector->setChildrenCollapsible(false);
    const auto panel = [inspector](const QString& heading, const QString& name) {
        auto* body = new QWidget;
        auto* layout = new QVBoxLayout(body);
        layout->setContentsMargins(0, 0, 0, 0);
        layout->setSpacing(4);
        auto* title = new QLabel(heading);
        title->setObjectName(QStringLiteral("widgetPanelTitle"));
        layout->addWidget(title);
        auto* tree = new QTreeWidget;
        tree->setObjectName(name);
        tree->setAccessibleName(heading);
        tree->setAlternatingRowColors(true);
        tree->setUniformRowHeights(true);
        layout->addWidget(tree);
        inspector->addWidget(body);
        return tree;
    };
    tree_ = panel(QStringLiteral("对象树"), QStringLiteral("widgetObjectTree"));
    tree_->setHeaderLabels({QStringLiteral("对象名"), QStringLiteral("类型")});
    properties_ = panel(QStringLiteral("属性"), QStringLiteral("widgetProperties"));
    properties_->setHeaderLabels({QStringLiteral("参数"), QStringLiteral("当前值")});
    properties_->setRootIsDecorated(false);
    inspector->setSizes({175, 315});
    for (auto* tree : {tree_, properties_}) {
        tree->setIndentation(13);
        tree->header()->setDefaultSectionSize(90);
        tree->header()->setStretchLastSection(true);
    }
    split->addWidget(inspector);
    split->setStretchFactor(0, 1);
    split->setSizes({460, 228});
    column->addWidget(split, 1);

    form_ = scene_->addRect({}, QPen(QColor("#74859b"), 0), QColor("#f7f9fc"));
    title_ = scene_->addSimpleText({});
    title_->setBrush(QColor("#20344c"));
    image_ = scene_->addPixmap({});
    selection_ = scene_->addRect({}, QPen(QColor("#006fdb"), 0), QColor(0, 111, 219, 28));
    connect(tree_, &QTreeWidget::currentItemChanged, this, [this](QTreeWidgetItem* item) {
        showProperties(item ? item->data(0, Qt::UserRole).toInt() : -1);
    });

    setStyleSheet(QStringLiteral(R"css(
        #widgetPanelTitle { color: #c7dbef; font-weight: 600; padding: 0 3px; }
        #widgetCanvasSize, #widgetSourceChanged { color: #b9cce3; padding-left: 4px; }
        #widgetPreview { border: 1px solid #536987; }
        QTreeWidget { background: #1b222e; alternate-background-color: #232e3f;
                      border: 1px solid #40516c; selection-background-color: #315b80; }
        QHeaderView::section { background: #29374b; color: #d8e7f9; padding: 3px 5px; border: 0; }
    )css"));
    clear();
}

void WidgetPreview::clear()
{
    items_.clear();
    objects_ = {};
    tree_->clear();
    properties_->clear();
    sizeLabel_->setText(QStringLiteral("运行本节后显示控件"));
    setSourceChanged(false);
    formRect_ = {};
    form_->hide();
    title_->hide();
    image_->setPixmap({});
    selection_->hide();
    scene_->setSceneRect({});
    zoom_ = 0;
}

void WidgetPreview::showFrame(const QJsonObject& frame)
{
    const int previous = items_.indexOf(tree_->currentItem());
    const auto previousObject = previous >= 0 ? objects_.at(previous).toObject() : QJsonObject{};
    const auto widget = frame.value("widget").toObject();
    QPixmap pixmap;
    const auto bytes = QByteArray::fromBase64(frame.value("png").toString().toLatin1());
    if (!pixmap.loadFromData(bytes, "PNG")) {
        clear();
        sizeLabel_->setText(QStringLiteral("无法读取控件预览"));
        return;
    }
    const QSize size(widget.value("width").toInt(pixmap.width()),
                     widget.value("height").toInt(pixmap.height()));
    if (size.isEmpty()) {
        clear();
        return;
    }
    const bool newSize = formRect_.size() != QSizeF(size);
    formRect_ = QRectF(QPointF(), size);
    const QString type = widget.value("class").toString();
    const QString caption = widget.value("title").toString();
    title_->setText(caption.isEmpty() ? type : caption);
    title_->setPos(8, -23);
    title_->show();
    form_->setRect(QRectF(0, -25, qMax<qreal>(size.width(), title_->boundingRect().width() + 16), size.height() + 25));
    form_->show();
    image_->setPixmap(pixmap);
    image_->setTransform(QTransform::fromScale(qreal(size.width()) / pixmap.width(),
                                              qreal(size.height()) / pixmap.height()));
    scene_->setSceneRect(form_->rect().adjusted(-24, -20, 24, 24));

    const auto objects = frame.value("objects").toArray();
    if (objects != objects_) {
        const QSignalBlocker block(tree_);
        tree_->clear();
        items_.clear();
        objects_ = objects;
        for (const auto& value : objects_) {
            const auto object = value.toObject();
            const auto name = object.value("name").toString();
            const auto typeName = object.value("class").toString();
            const int parent = object.value("parent").toInt(-1);
            auto* item = new QTreeWidgetItem(QStringList{name.isEmpty() ? typeName : name, typeName});
            item->setToolTip(0, name.isEmpty() ? typeName : name);
            item->setToolTip(1, typeName);
            item->setData(0, Qt::UserRole, items_.size());
            if (parent >= 0 && parent < items_.size())
                items_.at(parent)->addChild(item);
            else
                tree_->addTopLevelItem(item);
            items_.append(item);
        }
        tree_->expandAll();
        int index = 0;
        if (previous >= 0 && previous < objects_.size()) {
            const auto nextObject = objects_.at(previous).toObject();
            if (nextObject.value("name") == previousObject.value("name")
                && nextObject.value("class") == previousObject.value("class"))
                index = previous;
        }
        if (index < items_.size())
            tree_->setCurrentItem(items_.at(index));
        showProperties(index);
    }
    if (newSize || zoom_ == 0)
        updateZoom();
}

void WidgetPreview::setSourceChanged(bool changed)
{
    sourceChanged_->setVisible(changed && !image_->pixmap().isNull());
}

void WidgetPreview::updateZoom()
{
    if (formRect_.isEmpty())
        return;
    const auto bounds = scene_->sceneRect().size();
    const auto viewport = view_->maximumViewportSize();
    const qreal fit = std::min((viewport.width() - 4) / bounds.width(),
                               (viewport.height() - 4) / bounds.height());
    const qreal scale = zoom_ > 0 ? zoom_ : qBound(0.05, fit, 1.0);
    view_->setTransform(QTransform::fromScale(scale, scale));
    sizeLabel_->setText(QStringLiteral("%1 × %2 px  ·  %3%")
        .arg(qRound(formRect_.width())).arg(qRound(formRect_.height())).arg(qRound(scale * 100)));
}

bool WidgetPreview::eventFilter(QObject* watched, QEvent* event)
{
    if (watched == view_->viewport()) {
        if (event->type() == QEvent::Resize && zoom_ == 0)
            updateZoom();
        if (event->type() == QEvent::MouseButtonPress) {
            const auto* mouse = static_cast<QMouseEvent*>(event);
            if (mouse->button() == Qt::LeftButton) {
                selectAt(view_->mapToScene(mouse->position().toPoint()));
                return true;
            }
        }
    }
    return QWidget::eventFilter(watched, event);
}

void WidgetPreview::selectAt(const QPointF& position)
{
    if (!formRect_.contains(position))
        return;
    for (qsizetype index = objects_.size() - 1; index >= 0; --index) {
        const auto object = objects_.at(index).toObject();
        if (object.value("layout").toBool() || !object.value("visible").toBool()
            || !objectRect(object).contains(position))
            continue;
        int parent = object.value("parent").toInt(-1);
        while (parent >= 0 && parent < index && objectRect(objects_.at(parent).toObject()).contains(position))
            parent = objects_.at(parent).toObject().value("parent").toInt(-1);
        if (parent < 0) {
            tree_->setCurrentItem(items_.at(index));
            return;
        }
    }
}

void WidgetPreview::showProperties(int index)
{
    properties_->clear();
    selection_->hide();
    if (index < 0 || index >= objects_.size())
        return;
    const auto object = objects_.at(index).toObject();
    const auto add = [this](const QString& property, const QString& value) {
        auto* item = new QTreeWidgetItem(properties_, {property, value});
        item->setToolTip(1, value);
    };
    add("objectName", object.value("name").toString());
    add(QStringLiteral("类型"), object.value("class").toString());
    for (const auto& value : object.value("properties").toArray()) {
        const auto property = value.toArray();
        if (property.size() == 2)
            add(property.at(0).toString(), property.at(1).toString());
    }
    const auto bounds = objectRect(object).intersected(formRect_);
    if (object.value("visible").toBool() && !bounds.isEmpty()) {
        selection_->setBrush(index == 0 ? QBrush(Qt::NoBrush) : QBrush(QColor(0, 111, 219, 28)));
        selection_->setRect(bounds);
        selection_->show();
    }
}
