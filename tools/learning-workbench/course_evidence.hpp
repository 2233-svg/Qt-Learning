#pragma once

#include <QJsonObject>
#include <QWidget>

class CourseEvidence final : public QWidget {
public:
    struct Phase {
        QString name;
        qint64 durationMs = -1;
        bool success = true;
    };

    static CourseEvidence* create(const QString& course);
    void setTrace(const QList<QJsonObject>& frames, int current);
    void clear();
    void startPhase(const QString& name);
    void finishPhase(qint64 durationMs, bool success);

protected:
    void paintEvent(QPaintEvent*) override;

private:
    using Render = void (*)(QPainter&, const QRectF&, const QList<QJsonObject>&, int, const QList<Phase>&);
    explicit CourseEvidence(Render render, int height, const QString& name, bool trackPhases);

    Render render_;
    bool trackPhases_;
    QList<QJsonObject> frames_;
    QList<Phase> phases_;
    int current_ = -1;
};
