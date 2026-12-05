#pragma once
#include "telemetry.h"
#include <QAbstractTableModel>
#include <QTimer>
#include <QWidget>
class QLabel;
class QPushButton;
class QTableView;
namespace orbit {
class TelemetryModel final : public QAbstractTableModel {
public:
    explicit TelemetryModel(QObject* parent = nullptr);
    int rowCount(const QModelIndex& parent = QModelIndex()) const override;
    int columnCount(const QModelIndex& parent = QModelIndex()) const override;
    QVariant data(const QModelIndex& index, int role) const override;
    QVariant headerData(int section, Qt::Orientation orientation, int role) const override;
    void append(Reading reading);
    const QVector<Reading>& readings() const;
private: QVector<Reading> m_readings;
};
class TrendWidget final : public QWidget {
public:
    explicit TrendWidget(const TelemetryModel* model, QWidget* parent = nullptr);
protected: void paintEvent(QPaintEvent* event) override;
private: const TelemetryModel* m_model;
};
class MainWindow final : public QWidget {
public: explicit MainWindow(QWidget* parent = nullptr);
private:
    void tick();
    TelemetryModel* m_model = nullptr;
    QLabel* m_status = nullptr;
    QPushButton* m_toggle = nullptr;
    QTimer m_timer;
    FrameDecoder m_decoder;
    int m_tick = 0;
    double m_phase = 0.0;
};
}
