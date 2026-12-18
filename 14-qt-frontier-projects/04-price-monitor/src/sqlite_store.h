#pragma once

#include "price_types.h"

#include <QSqlDatabase>
#include <QJsonDocument>
#include <QVector>

namespace price_monitor
{

class SqliteStore final
{
public:
    explicit SqliteStore(const QString& databasePath);
    ~SqliteStore();

    SqliteStore(const SqliteStore&) = delete;
    auto operator=(const SqliteStore&) -> SqliteStore& = delete;

    [[nodiscard]] auto loadProducts() -> QVector<ProductRecord>;
    [[nodiscard]] auto loadPriceHistory(int productId) -> QVector<PricePoint>;
    auto addProduct(ProductRecord product) -> int;
    auto updateProductComparisonInfo(const ProductRecord& product) -> void;
    auto updateTargetPrice(int productId, double targetPrice) -> void;
    auto setProductEnabled(int productId, bool enabled) -> void;
    auto updateProductAlertSettings(int productId, bool alertOn30DayLow,
                                    double alertDropPercent) -> void;
    auto updatePrice(int productId, const PriceResult& result) -> void;
    auto addPriceAlert(int productId, const QString& alertType, const QString& message,
                       double observedPrice, const QDateTime& triggeredAt) -> void;
    [[nodiscard]] auto loadPriceAlerts(int limit = 100) -> QVector<PriceAlert>;
    [[nodiscard]] auto exportPortableBackup() -> QJsonDocument;
    auto mergePortableBackup(const QJsonDocument& backup) -> BackupMergeResult;
    auto removeProduct(int productId) -> void;

private:
    QString m_connectionName;
    QSqlDatabase m_database;
};

} // namespace price_monitor
