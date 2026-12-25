#pragma once

#include <QJsonObject>
#include <QList>
#include <QRectF>
#include <QWidget>

#include <optional>

class VisualCanvas final : public QWidget {
public:
    explicit VisualCanvas(QWidget* parent = nullptr);

    void setFrame(const QJsonObject& frame);
    void clear();
    QSize minimumSizeHint() const override;
    std::optional<QPoint> focusedPointer() const;

protected:
    void paintEvent(QPaintEvent* event) override;
    bool event(QEvent* event) override;

private:
    QJsonObject frame_;
    QList<QPair<QRectF, QString>> pointerLabels_;
};
