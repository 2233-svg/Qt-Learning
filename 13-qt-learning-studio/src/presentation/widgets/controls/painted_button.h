#pragma once

// TODO: 按 docs/02-大模型式界面布局.md 手写自绘按钮。
#include <QAbstractButton>

class QEnterEvent;
class QEvent;
class QPaintEvent;

class PaintedButton final : public QAbstractButton
{
public:
    enum class Tone
    {
        Neutral,
        Accent
    };

    explicit PaintedButton(const QString& text, Tone tone = Tone::Neutral,
                           QWidget* parent = nullptr);

    [[nodiscard]] auto sizeHint() const -> QSize override;

protected:
    auto paintEvent(QPaintEvent* event) -> void override;
    auto enterEvent(QEnterEvent* event) -> void override;
    auto leaveEvent(QEvent* event) -> void override;

private:
    Tone m_tone;
};
