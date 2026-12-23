#pragma once

#include <QString>
#include <QWidget>

class FeatureCanvas final : public QWidget {
public:
    explicit FeatureCanvas(QWidget* parent = nullptr);

    void setScenario(const QString& id, const QString& name,
                     const QString& situation, const QString& expected);
    void setExecutionStage(int stage, const QString& status);
    void setActualResult(const QString& result);

protected:
    void paintEvent(QPaintEvent* event) override;

private:
    QString id_;
    QString name_;
    QString situation_;
    QString expected_;
    QString actual_;
    QString status_;
    int executionStage_ = -1;
};
