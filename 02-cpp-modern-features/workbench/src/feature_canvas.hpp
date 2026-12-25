#pragma once

#include <QString>
#include <QWidget>

class FeatureCanvas final : public QWidget {
public:
    explicit FeatureCanvas(QWidget* parent = nullptr);

    void setLesson(const QString& id, const QString& name,
                   const QString& situation, bool application);
    void setExecutionStage(int stage, const QString& status);
    void setActualResult(const QString& result);

protected:
    void paintEvent(QPaintEvent* event) override;

private:
    QString id_;
    QString name_;
    QString situation_;
    bool application_ = false;
    QString actual_;
    QString status_;
    int executionStage_ = -1;
};
