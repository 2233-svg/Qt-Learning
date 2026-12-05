#include "paintwidget.h"

#include <QPainter>
#include <QPaintEvent>

PaintWidget::PaintWidget(QWidget *parent)
    : QWidget(parent)
{
    setMinimumSize(360, 220);
    setAutoFillBackground(true);
}

void PaintWidget::paintEvent(QPaintEvent *event)
{
    Q_UNUSED(event);
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);

    const QRectF area = rect().adjusted(20, 20, -20, -20);
    painter.setPen(QPen(QColor("#315a9b"), 3));
    painter.setBrush(QColor("#d9e8ff"));
    painter.drawRoundedRect(area, 18, 18);
    painter.setPen(QColor("#17345f"));
    painter.drawText(area, Qt::AlignCenter,
                     QStringLiteral("QPainter：在 paintEvent() 中绘制"));
}
