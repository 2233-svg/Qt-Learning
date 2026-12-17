#include "sqlite_store.h"

#include <QCoreApplication>
#include <QTemporaryDir>

#include <cmath>
#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QCoreApplication app(argc, argv);
    QTemporaryDir temporaryDirectory;
    if (!temporaryDirectory.isValid())
    {
        std::cerr << "Cannot create temporary test directory\n";
        return 1;
    }

    price_monitor::SqliteStore store(
        temporaryDirectory.filePath(QStringLiteral("prices.sqlite3")));
    price_monitor::ProductRecord product;
    product.originalUrl = QStringLiteral("https://item.jd.com/123.html");
    product.canonicalUrl = product.originalUrl;
    product.platform = price_monitor::Platform::Jd;
    product.productId = QStringLiteral("123");
    product.targetPrice = 99.0;
    product.id = store.addProduct(product);

    const auto savedProducts = store.loadProducts();
    if (savedProducts.size() != 1 || savedProducts.first().productId != QStringLiteral("123") ||
        std::abs(savedProducts.first().targetPrice - 99.0) > 0.001)
    {
        std::cerr << "Product persistence failed\n";
        return 1;
    }

    price_monitor::PriceResult result;
    result.success = true;
    result.title = QStringLiteral("Test product");
    result.price = 89.50;
    result.checkedAt = QDateTime::currentDateTime();
    store.updatePrice(product.id, result);
    const auto history = store.loadPriceHistory(product.id);
    if (history.size() != 1 || std::abs(history.first().price - 89.50) > 0.001)
    {
        std::cerr << "Price history persistence failed\n";
        return 1;
    }

    price_monitor::PriceResult failedResult;
    failedResult.checkedAt = QDateTime::currentDateTime();
    failedResult.error = QStringLiteral("page unavailable");
    store.updatePrice(product.id, failedResult);
    const auto afterFailure = store.loadProducts();
    if (afterFailure.size() != 1 || afterFailure.first().lastError != failedResult.error ||
        store.loadPriceHistory(product.id).size() != 1)
    {
        std::cerr << "Failed check status was not persisted correctly\n";
        return 1;
    }
    return 0;
}
