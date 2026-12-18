#include "sqlite_store.h"
#include "url_parser.h"

#include <QCoreApplication>
#include <QJsonArray>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QJsonObject>
#include <QTemporaryDir>

#include <cmath>
#include <exception>
#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QCoreApplication app(argc, argv);
    try
    {
    QTemporaryDir temporaryDirectory;
    if (!temporaryDirectory.isValid())
    {
        std::cerr << "Cannot create temporary test directory\n";
        return 1;
    }

    price_monitor::SqliteStore store(
        temporaryDirectory.filePath(QStringLiteral("prices.sqlite3")));
    price_monitor::ProductRecord product;
    product.originalUrl = QStringLiteral("https://user:secret@item.jd.com/123.html?utm_source=ad");
    product.canonicalUrl = QStringLiteral("https://item.jd.com/123.html");
    product.platform = price_monitor::Platform::Jd;
    product.productId = QStringLiteral("123");
    product.comparisonGroup = QStringLiteral("wireless-headphones");
    product.comparisonModel = QStringLiteral("Audio Brand Model X");
    product.shopName = QStringLiteral("JD self-operated");
    product.targetPrice = 99.0;
    product.id = store.addProduct(product);

    const auto savedProducts = store.loadProducts();
    if (savedProducts.size() != 1 || savedProducts.first().productId != QStringLiteral("123") ||
        savedProducts.first().comparisonGroup != QStringLiteral("wireless-headphones") ||
        savedProducts.first().comparisonModel != QStringLiteral("Audio Brand Model X") ||
        savedProducts.first().shopName != QStringLiteral("JD self-operated") ||
        std::abs(savedProducts.first().targetPrice - 99.0) > 0.001)
    {
        std::cerr << "Product persistence failed\n";
        return 1;
    }

    store.updateTargetPrice(product.id, 95.0);
    if (std::abs(store.loadProducts().first().targetPrice - 95.0) > 0.001)
    {
        std::cerr << "Updating the price threshold failed\n";
        return 1;
    }

    product.comparisonGroup = QStringLiteral("GPU RTX 5080");
    product.comparisonModel = QStringLiteral("ASUS TUF OC");
    product.shopName = QStringLiteral("JD self-operated store");
    store.updateProductComparisonInfo(product);
    const auto updatedComparisonInfo = store.loadProducts().first();
    if (updatedComparisonInfo.comparisonGroup != product.comparisonGroup ||
        updatedComparisonInfo.comparisonModel != product.comparisonModel ||
        updatedComparisonInfo.shopName != product.shopName)
    {
        std::cerr << "Updating product comparison information failed\n";
        return 1;
    }

    price_monitor::PriceResult result;
    result.success = true;
    result.title = QStringLiteral("Test product");
    result.price = 89.50;
    result.coupon = 5.0;
    result.confidence = price_monitor::PriceConfidence::High;
    result.source = QStringLiteral("test structured price");
    result.checkedAt = QDateTime::currentDateTime();
    store.updatePrice(product.id, result);
    const auto history = store.loadPriceHistory(product.id);
    if (history.size() != 1 || std::abs(history.first().price - 89.50) > 0.001 ||
        std::abs(history.first().coupon - 5.0) > 0.001 ||
        history.first().confidence != price_monitor::PriceConfidence::High ||
        history.first().source != result.source)
    {
        std::cerr << "Price history persistence failed\n";
        return 1;
    }

    store.updateProductAlertSettings(product.id, true, 5.0);
    store.setProductEnabled(product.id, false);
    const auto configuredProduct = store.loadProducts().first();
    if (configuredProduct.enabled || !configuredProduct.alertOn30DayLow ||
        std::abs(configuredProduct.alertDropPercent - 5.0) > 0.001)
    {
        std::cerr << "Product enable and alert settings persistence failed\n";
        return 1;
    }
    store.addPriceAlert(product.id, QStringLiteral("test"), QStringLiteral("new low"), 89.50,
                        result.checkedAt);
    if (store.loadPriceAlerts().size() != 1)
    {
        std::cerr << "Price alert persistence failed\n";
        return 1;
    }

    const QJsonDocument backup = store.exportPortableBackup();
    const QByteArray backupBytes = backup.toJson(QJsonDocument::Compact);
    if (backupBytes.contains("user:secret") || backupBytes.contains("utm_source"))
    {
        std::cerr << "Portable backup exposed non-canonical URL data\n";
        return 1;
    }
    const QString mergedPath = temporaryDirectory.filePath(QStringLiteral("merged.sqlite3"));
    {
        price_monitor::SqliteStore mergedStore(mergedPath);
        const auto mergeResult = mergedStore.mergePortableBackup(backup);
        if (mergeResult.addedProducts != 1 || mergeResult.mergedHistoryPoints != 1 ||
            mergeResult.importedAlerts != 1)
        {
            std::cerr << "Portable backup merge did not import expected data\n";
            return 1;
        }
        const auto imported = mergedStore.loadProducts();
        if (imported.size() != 1 || imported.first().enabled ||
            !imported.first().alertOn30DayLow ||
            std::abs(imported.first().alertDropPercent - 5.0) > 0.001 ||
            mergedStore.loadPriceHistory(imported.first().id).size() != 1 ||
            mergedStore.loadPriceAlerts().size() != 1)
        {
            std::cerr << "Portable backup merge lost product, history, or alert data\n";
            return 1;
        }
        const auto repeatedMerge = mergedStore.mergePortableBackup(backup);
        if (repeatedMerge.addedProducts != 0 || repeatedMerge.mergedHistoryPoints != 0 ||
            repeatedMerge.importedAlerts != 0 || mergedStore.loadPriceHistory(imported.first().id).size() != 1 ||
            mergedStore.loadPriceAlerts().size() != 1)
        {
            std::cerr << "Repeated portable backup merge created duplicates\n";
            return 1;
        }
    }
    {
        const QString existingPath = temporaryDirectory.filePath(QStringLiteral("existing.sqlite3"));
        price_monitor::SqliteStore existingStore(existingPath);
        price_monitor::ProductRecord existingProduct = product;
        existingProduct.targetPrice = 0.0;
        existingProduct.comparisonGroup.clear();
        existingProduct.comparisonModel.clear();
        existingProduct.shopName.clear();
        existingProduct.id = existingStore.addProduct(existingProduct);
        const auto mergeResult = existingStore.mergePortableBackup(backup);
        const auto mergedProduct = existingStore.loadProducts().first();
        if (mergeResult.addedProducts != 0 || mergeResult.mergedHistoryPoints != 1 ||
            mergeResult.importedAlerts != 1 ||
            std::abs(mergedProduct.targetPrice - 95.0) > 0.001 ||
            !mergedProduct.alertOn30DayLow ||
            std::abs(mergedProduct.alertDropPercent - 5.0) > 0.001 ||
            mergedProduct.comparisonGroup != product.comparisonGroup)
        {
            std::cerr << "Portable backup merge did not fill existing product data\n";
            return 1;
        }

        QJsonObject invalidBackupObject = backup.object();
        QJsonArray invalidProducts = invalidBackupObject.value(QStringLiteral("products")).toArray();
        QJsonObject invalidProduct = invalidProducts.first().toObject();
        invalidProduct.insert(QStringLiteral("canonicalUrl"), QStringLiteral("file:///C:/private.txt"));
        invalidProducts.replace(0, invalidProduct);
        invalidBackupObject.insert(QStringLiteral("products"), invalidProducts);
        bool rejectedInvalidUrl = false;
        try
        {
            existingStore.mergePortableBackup(QJsonDocument(invalidBackupObject));
        }
        catch (const std::exception&)
        {
            rejectedInvalidUrl = true;
        }
        if (!rejectedInvalidUrl || existingStore.loadProducts().size() != 1 ||
            existingStore.loadPriceHistory(mergedProduct.id).size() != 1)
        {
            std::cerr << "Invalid portable backup was not rejected atomically\n";
            return 1;
        }
    }

    {
        const QString pinduoduoPath = temporaryDirectory.filePath(QStringLiteral("pinduoduo.sqlite3"));
        price_monitor::SqliteStore pinduoduoStore(pinduoduoPath);
        const auto parsed = price_monitor::parseProductUrl(QStringLiteral(
            "https://mobile.yangkeduo.com/goods.html?goods_id=556677&sku_id=8899"));
        if (!parsed.success)
        {
            std::cerr << "Pinduoduo URL did not parse for persistence test\n";
            return 1;
        }
        const int pinduoduoId = pinduoduoStore.addProduct(parsed.product);
        const auto pinduoduoProducts = pinduoduoStore.loadProducts();
        if (pinduoduoProducts.size() != 1 ||
            pinduoduoProducts.first().platform != price_monitor::Platform::Pinduoduo ||
            pinduoduoProducts.first().productId != QStringLiteral("556677") ||
            pinduoduoProducts.first().skuId != QStringLiteral("8899"))
        {
            std::cerr << "Pinduoduo platform persistence failed\n";
            return 1;
        }

        const QJsonDocument pinduoduoBackup = pinduoduoStore.exportPortableBackup();
        price_monitor::SqliteStore restoredStore(
            temporaryDirectory.filePath(QStringLiteral("pinduoduo-restored.sqlite3")));
        const auto mergeResult = restoredStore.mergePortableBackup(pinduoduoBackup);
        const auto restoredProducts = restoredStore.loadProducts();
        if (mergeResult.addedProducts != 1 || restoredProducts.size() != 1 ||
            restoredProducts.first().platform != price_monitor::Platform::Pinduoduo ||
            restoredProducts.first().canonicalUrl != parsed.product.canonicalUrl ||
            pinduoduoId <= 0)
        {
            std::cerr << "Pinduoduo platform backup migration failed\n";
            return 1;
        }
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

    const QString legacyPath = temporaryDirectory.filePath(QStringLiteral("legacy.sqlite3"));
    const QString legacyConnection = QStringLiteral("legacy-store-test");
    {
        QSqlDatabase legacy = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), legacyConnection);
        legacy.setDatabaseName(legacyPath);
        if (!legacy.open())
        {
            std::cerr << "Cannot open legacy test database\n";
            return 1;
        }
        QSqlQuery query(legacy);
        if (!query.exec(QStringLiteral(
                "CREATE TABLE products (id INTEGER PRIMARY KEY AUTOINCREMENT,"
                "original_url TEXT NOT NULL, canonical_url TEXT NOT NULL UNIQUE,"
                "platform TEXT NOT NULL, product_id TEXT, sku_id TEXT, title TEXT,"
                "target_price REAL NOT NULL DEFAULT 0, current_price REAL NOT NULL DEFAULT -1,"
                "coupon REAL NOT NULL DEFAULT 0, last_error TEXT NOT NULL DEFAULT '',"
                "checked_at INTEGER NOT NULL DEFAULT 0, enabled INTEGER NOT NULL DEFAULT 1)")))
        {
            std::cerr << "Cannot create legacy products table\n";
            return 1;
        }
        query.clear();
        if (!query.exec(QStringLiteral(
                "CREATE TABLE price_history (id INTEGER PRIMARY KEY AUTOINCREMENT,"
                "product_id INTEGER NOT NULL,price REAL NOT NULL,coupon REAL NOT NULL DEFAULT 0,"
                "checked_at INTEGER NOT NULL)")))
        {
            std::cerr << "Cannot create legacy price history table\n";
            return 1;
        }
        query.clear();
        if (!query.exec(QStringLiteral(
                "INSERT INTO price_history(product_id,price,coupon,checked_at) "
                "VALUES(77,123.45,0,1767225600000)")))
        {
            std::cerr << "Cannot insert legacy price history row\n";
            return 1;
        }
        query.clear();
        legacy.close();
    }
    QSqlDatabase::removeDatabase(legacyConnection);
    {
        price_monitor::SqliteStore migrated(legacyPath);
        const auto legacyHistory = migrated.loadPriceHistory(77);
        if (legacyHistory.size() != 1 ||
            legacyHistory.first().confidence != price_monitor::PriceConfidence::Medium ||
            legacyHistory.first().source != QStringLiteral("历史记录"))
        {
            std::cerr << "Legacy price history confidence migration failed\n";
            return 1;
        }
        price_monitor::ProductRecord migratedProduct;
        migratedProduct.originalUrl = QStringLiteral("https://item.jd.com/456.html");
        migratedProduct.canonicalUrl = migratedProduct.originalUrl;
        migratedProduct.platform = price_monitor::Platform::Jd;
        migratedProduct.productId = QStringLiteral("456");
        migratedProduct.comparisonGroup = QStringLiteral("wireless-headphones");
        migratedProduct.comparisonModel = QStringLiteral("Legacy model migration");
        migratedProduct.shopName = QStringLiteral("Legacy store migration");
        migratedProduct.id = migrated.addProduct(migratedProduct);
        const auto migratedProducts = migrated.loadProducts();
        if (migratedProducts.size() != 1 ||
            migratedProducts.first().comparisonGroup != QStringLiteral("wireless-headphones") ||
            migratedProducts.first().comparisonModel != migratedProduct.comparisonModel ||
            migratedProducts.first().shopName != migratedProduct.shopName)
        {
            std::cerr << "Legacy database comparison-group migration failed\n";
            return 1;
        }
    }
    return 0;
    }
    catch (const std::exception& error)
    {
        std::cerr << "Store test raised an exception: " << error.what() << '\n';
        return 1;
    }
}
