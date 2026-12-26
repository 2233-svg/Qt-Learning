#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QPushButton>
#include <QPainter>

class PaintedButton final : public QPushButton {
public:
    using QPushButton::QPushButton;

protected:
    void paintEvent(QPaintEvent*) override
    {
        QPainter painter(this);
        painter.setRenderHint(QPainter::Antialiasing);
        painter.setPen(Qt::NoPen);
        painter.setBrush(isDown() ? QColor("#0f514c") : QColor("#237a71"));
        painter.drawRoundedRect(rect().adjusted(1, 1, -1, -1), 8, 8);
        painter.setPen(Qt::white);
        painter.drawText(rect(), Qt::AlignCenter, text());
    }
};

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    PaintedButton button("开始练习");
    button.setObjectName("practiceButton");
    button.resize(178, 48);
    lesson::widget("默认状态", button);
    button.setDown(true);
    lesson::widget("按下状态：由 paintEvent 根据控件状态绘制", button);
}
