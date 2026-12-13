// TODO: 在第二课中亲手实现 QPainter 绘制、悬停和按压状态。
#include "presentation/widgets/controls/painted_button.h"

#include <QEnterEvent>
#include <QEvent>
#include <QPainter>
#include <QPaintEvent>

PaintedButton::PaintedButton(const QString& text, Tone tone, QWidget* parent)
    : QAbstractButton{parent}, m_tone{tone}
{
    setText(text);
    setCursor(Qt::PointingHandCursor);
    setFocusPolicy(Qt::StrongFocus);
    setMinimumHeight(40);
}
