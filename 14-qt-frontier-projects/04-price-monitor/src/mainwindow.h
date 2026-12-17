#pragma once

#include "price_types.h"

#include <QAbstractTableModel>
#include <QMainWindow>
#include <QVector>

class QDoubleSpinBox;
class QLabel;
class QLineEdit;
class QPushButton;
class QSpinBox;
class QSystemTrayIcon;
class QTableView;
class QTimer;
class QWidget;

namespace price_monitor
{

class PriceFetcher;
class SqliteStore;

class PriceHistoryWidget final : public QWidget
{
public:
    explicit PriceHistoryWidget(QWidget* parent = nullptr);
    auto setHistory(QVector<PricePoint> points) -> void;

protected:
    auto paintEvent(QPaintEvent* event) -> void override;

private:
    QVector<PricePoint> m_points;
};

class ProductTableModel final : public QAbstractTableModel
{
public:
    explicit ProductTableModel(QObject* parent = nullptr);

    int rowCount(const QModelIndex& parent = {}) const override;
    int columnCount(const QModelIndex& parent = {}) const override;
    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;
    QVariant headerData(int section, Qt::Orientation orientation,
                        int role = Qt::DisplayRole) const override;

    auto setProducts(QVector<ProductRecord> products) -> void;
    auto append(ProductRecord product) -> void;
    auto update(ProductRecord product) -> void;
    auto remove(int row) -> ProductRecord;
    [[nodiscard]] auto at(int row) const -> ProductRecord;

private:
    QVector<ProductRecord> m_products;
};

class MainWindow final : public QMainWindow
{
public:
    explicit MainWindow(SqliteStore* store, QWidget* parent = nullptr);

private:
    auto addProduct() -> void;
    auto checkSelected() -> void;
    auto checkAll() -> void;
    auto handlePrice(int productId, PriceResult result) -> void;
    auto updateTimer() -> void;
    auto selectedProduct() const -> ProductRecord;

    SqliteStore* m_store = nullptr;
    PriceFetcher* m_fetcher = nullptr;
    ProductTableModel* m_model = nullptr;
    QLineEdit* m_urlEdit = nullptr;
    QDoubleSpinBox* m_targetPrice = nullptr;
    QSpinBox* m_interval = nullptr;
    QPushButton* m_monitorButton = nullptr;
    QLabel* m_status = nullptr;
    QTableView* m_table = nullptr;
    PriceHistoryWidget* m_history = nullptr;
    QTimer* m_timer = nullptr;
    QSystemTrayIcon* m_tray = nullptr;
};

} // namespace price_monitor
