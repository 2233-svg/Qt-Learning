#pragma once

#include <QJsonArray>
#include <QWidget>

class QGraphicsPixmapItem;
class QGraphicsRectItem;
class QGraphicsScene;
class QGraphicsSimpleTextItem;
class QGraphicsView;
class QJsonObject;
class QLabel;
class QTreeWidget;
class QTreeWidgetItem;

class WidgetPreview final : public QWidget {
public:
    explicit WidgetPreview(QWidget* parent = nullptr);
    void clear();
    void showFrame(const QJsonObject& frame);
    void setSourceChanged(bool changed);

protected:
    bool eventFilter(QObject* watched, QEvent* event) override;

private:
    void updateZoom();
    void selectAt(const QPointF& position);
    void showProperties(int index);

    QGraphicsView* view_;
    QGraphicsScene* scene_;
    QGraphicsPixmapItem* image_;
    QGraphicsRectItem* form_;
    QGraphicsRectItem* selection_;
    QGraphicsSimpleTextItem* title_;
    QLabel* sizeLabel_;
    QLabel* sourceChanged_;
    QTreeWidget* tree_;
    QTreeWidget* properties_;
    QList<QTreeWidgetItem*> items_;
    QJsonArray objects_;
    QRectF formRect_;
    qreal zoom_ = 0;
};
