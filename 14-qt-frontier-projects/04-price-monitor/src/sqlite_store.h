#pragma once

#include "price_types.h"

#include <QSqlDatabase>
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
    auto updatePrice(int productId, const PriceResult& result) -> void;
    auto removeProduct(int productId) -> void;

private:
    QString m_connectionName;
    QSqlDatabase m_database;
};

} // namespace price_monitor
