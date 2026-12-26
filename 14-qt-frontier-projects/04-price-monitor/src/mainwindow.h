#pragma once

#include "price_types.h"
#include "price_trend_summary.h"

#include <QAbstractTableModel>
#include <QColor>
#include <QHash>
#include <QMainWindow>
#include <QPointF>
#include <QSet>
#include <QUrl>
#include <QVector>

class QDoubleSpinBox;
class QComboBox;
class QAction;
class QCloseEvent;
class QEvent;
class QHideEvent;
class QMouseEvent;
class QMenu;
class QWebEngineProfile;
class QLabel;
class QLineEdit;
class QPushButton;
class QSpinBox;
class QShowEvent;
class QSortFilterProxyModel;
class QScrollArea;
class QSystemTrayIcon;
class QTableView;
class QTimer;
class QVariantAnimation;
class QWidget;

namespace price_monitor
{

class PriceFetcher;
class SqliteStore;

class PriceHistoryWidget final : public QWidget
{
    Q_OBJECT

public:
    explicit PriceHistoryWidget(QWidget* parent = nullptr);
    auto setSeries(QVector<PriceSeries> series) -> void;
    auto setTrendSummary(RelativePriceTrendSummary summary) -> void;
    auto setPriceRanking(QVector<ProductRecord> products) -> void;

signals:
    void productDetailRequested(int productId);

protected:
    auto paintEvent(QPaintEvent* event) -> void override;
    auto mouseMoveEvent(QMouseEvent* event) -> void override;
    auto mouseReleaseEvent(QMouseEvent* event) -> void override;
    auto leaveEvent(QEvent* event) -> void override;

private:
    auto rankingRowAt(const QPointF& position) const -> int;
    QVector<PriceSeries> m_series;
    RelativePriceTrendSummary m_trendSummary;
    QVector<ProductRecord> m_priceRanking;
    bool m_showTrendSummary = false;
    bool m_showPriceRanking = false;
    QVariantAnimation* m_seriesAnimation = nullptr;
    qreal m_revealProgress = 1.0;
    QVector<QPointF> m_hitPoints;
    QVector<QString> m_hitTexts;
    QVector<QColor> m_hitColors;
    int m_hoveredHit = -1;
};

class ProductTableModel final : public QAbstractTableModel
{
public:
    explicit ProductTableModel(QObject* parent = nullptr);

    int rowCount(const QModelIndex& parent = {}) const override;
    int columnCount(const QModelIndex& parent = {}) const override;
    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;
    Qt::ItemFlags flags(const QModelIndex& index) const override;
    bool setData(const QModelIndex& index, const QVariant& value, int role) override;
    QVariant headerData(int section, Qt::Orientation orientation,
                        int role = Qt::DisplayRole) const override;

    auto setProducts(QVector<ProductRecord> products) -> void;
    auto append(ProductRecord product) -> void;
    auto update(ProductRecord product) -> void;
    auto setCheckState(int productId, PriceCheckState state) -> void;
    auto remove(int row) -> ProductRecord;
    [[nodiscard]] auto at(int row) const -> ProductRecord;

private:
    QVector<ProductRecord> m_products;
    QSet<int> m_checkedProductIds;
    QHash<int, PriceCheckState> m_checkStates;
};

class MainWindow final : public QMainWindow
{
public:
    explicit MainWindow(SqliteStore* store, QWidget* parent = nullptr);
    ~MainWindow() override;
protected:
    auto closeEvent(QCloseEvent* event) -> void override;
    auto changeEvent(QEvent* event) -> void override;
    auto showEvent(QShowEvent* event) -> void override;
    auto hideEvent(QHideEvent* event) -> void override;

private:
    auto addProduct() -> void;
    auto addProductsToMonitor(QVector<ProductRecord> products, QWidget* feedbackParent) -> QString;
    auto searchProductsByName() -> void;
    auto updateSelectedComparisonInfo() -> void;
    auto exportHistoryCsv() -> void;
    auto updateSelectedThreshold() -> void;
    auto toggleSelectedProduct() -> void;
    auto configureSelectedProduct() -> void;
    auto showComparison() -> void;
    auto showAlertHistory() -> void;
    auto exportPortableBackup() -> void;
    auto mergePortableBackup() -> void;
    auto setAutoStart(bool enabled) -> void;
    auto updateTrayMonitorAction() -> void;
    auto updateDecorativeAnimations() -> void;
    auto openAccountBrowser(const ProductRecord& product, Platform platform = Platform::Unknown,
                            const QUrl& url = {}, bool collectSearch = false) -> void;
    auto checkSelected() -> void;
    auto checkCheckedProducts() -> void;
    auto checkAll() -> void;
    auto handlePrice(int productId, PriceResult result) -> void;
    auto updateTimer() -> void;
    auto updateHistory(const ProductRecord& product, bool resetFilter = false) -> void;
    auto selectedProduct() const -> ProductRecord;
    auto checkedVisibleProducts() const -> QVector<ProductRecord>;

    SqliteStore* m_store = nullptr;
    QWebEngineProfile* m_browserProfile = nullptr;
    PriceFetcher* m_fetcher = nullptr;
    ProductTableModel* m_model = nullptr;
    QLineEdit* m_urlEdit = nullptr;
    QLineEdit* m_productSearchEdit = nullptr;
    QLineEdit* m_groupEdit = nullptr;
    QLineEdit* m_modelNameEdit = nullptr;
    QLineEdit* m_shopNameEdit = nullptr;
    QLineEdit* m_searchEdit = nullptr;
    QDoubleSpinBox* m_targetPrice = nullptr;
    QSpinBox* m_interval = nullptr;
    QPushButton* m_monitorButton = nullptr;
    QLabel* m_status = nullptr;
    QTableView* m_table = nullptr;
    QSortFilterProxyModel* m_proxyModel = nullptr;
    PriceHistoryWidget* m_history = nullptr;
    QScrollArea* m_historyScrollArea = nullptr;
    QLabel* m_forecastSummary = nullptr;
    QComboBox* m_historyModelFilter = nullptr;
    QComboBox* m_productSearchPlatform = nullptr;
    QTimer* m_timer = nullptr;
    QTimer* m_decorationTimer = nullptr;
    QVariantAnimation* m_monitorGlowAnimation = nullptr;
    QSystemTrayIcon* m_tray = nullptr;
    QMenu* m_trayMenu = nullptr;
    QAction* m_trayMonitorAction = nullptr;
    QAction* m_autoStartAction = nullptr;
};

} // namespace price_monitor
