#pragma once

#include <QJsonObject>
#include <QWidget>

class VisualCanvas final : public QWidget {
public:
    explicit VisualCanvas(QWidget* parent = nullptr);

    void setFrame(const QJsonObject& frame);
    void clear();

protected:
    void paintEvent(QPaintEvent* event) override;

private:
    QJsonObject frame_;
};
