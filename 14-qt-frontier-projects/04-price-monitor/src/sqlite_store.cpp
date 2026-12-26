#include "sqlite_store.h"
#include "url_parser.h"

#include <QDir>
#include <QFileInfo>
#include <QSqlError>
#include <QSqlQuery>
#include <QSet>
#include <QJsonArray>
#include <QJsonObject>
#include <QJsonValue>
#include <QUuid>

#include <stdexcept>

namespace price_monitor
{

SqliteStore::SqliteStore(const QString& databasePath)
    : m_connectionName(QStringLiteral("price-monitor-%1")
                           .arg(QUuid::createUuid().toString(QUuid::WithoutBraces)))
{
    const QFileInfo info(databasePath);
    if (!QDir().mkpath(info.absolutePath()))
    {
        throw std::runtime_error("无法创建应用数据目录");
    }

    m_database = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), m_connectionName);
    m_database.setDatabaseName(databasePath);
    if (!m_database.open())
    {
        throw std::runtime_error(m_database.lastError().text().toStdString());
    }

    QSqlQuery query(m_database);
    const QStringList statements = {
        QStringLiteral("CREATE TABLE IF NOT EXISTS products ("
                       "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                       "original_url TEXT NOT NULL, canonical_url TEXT NOT NULL UNIQUE,"
                       "platform TEXT NOT NULL, product_id TEXT, sku_id TEXT,"
                       "comparison_group TEXT NOT NULL DEFAULT '',"
                       "comparison_model TEXT NOT NULL DEFAULT '', shop_name TEXT NOT NULL DEFAULT '', title TEXT,"
                       "target_price REAL NOT NULL DEFAULT 0, current_price REAL NOT NULL DEFAULT -1,"
                       "coupon REAL NOT NULL DEFAULT 0,"
                       "price_confidence INTEGER NOT NULL DEFAULT 2,"
                       "price_source TEXT NOT NULL DEFAULT '历史记录', last_error TEXT NOT NULL DEFAULT '',"
                       "checked_at INTEGER NOT NULL DEFAULT 0,"
                       "enabled INTEGER NOT NULL DEFAULT 1)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS price_history ("
                       "id INTEGER PRIMARY KEY AUTOINCREMENT, product_id INTEGER NOT NULL,"
                       "price REAL NOT NULL, coupon REAL NOT NULL DEFAULT 0,"
                       "confidence INTEGER NOT NULL DEFAULT 2,"
                       "source TEXT NOT NULL DEFAULT '历史记录', checked_at INTEGER NOT NULL,"
                       "FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE CASCADE)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS price_alerts ("
                       "id INTEGER PRIMARY KEY AUTOINCREMENT, product_id INTEGER NOT NULL,"
                       "alert_type TEXT NOT NULL, message TEXT NOT NULL, observed_price REAL NOT NULL,"
                       "triggered_at INTEGER NOT NULL,"
                       "FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE CASCADE)"),
    };
    if (!query.exec(QStringLiteral("PRAGMA foreign_keys = ON")))
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
    for (const QString& statement : statements)
    {
        if (!query.exec(statement))
        {
            throw std::runtime_error(query.lastError().text().toStdString());
        }
    }

    QSqlQuery columns(m_database);
    if (!columns.exec(QStringLiteral("PRAGMA table_info(products)")))
    {
        throw std::runtime_error(columns.lastError().text().toStdString());
    }
    QSet<QString> existingColumns;
    while (columns.next())
    {
        existingColumns.insert(columns.value(1).toString());
    }
    const QVector<QPair<QString, QString>> migrations = {
        {QStringLiteral("last_error"),
         QStringLiteral("ALTER TABLE products ADD COLUMN last_error TEXT NOT NULL DEFAULT ''")},
        {QStringLiteral("comparison_group"),
         QStringLiteral("ALTER TABLE products ADD COLUMN comparison_group TEXT NOT NULL DEFAULT ''")},
        {QStringLiteral("comparison_model"),
         QStringLiteral("ALTER TABLE products ADD COLUMN comparison_model TEXT NOT NULL DEFAULT ''")},
        {QStringLiteral("shop_name"),
         QStringLiteral("ALTER TABLE products ADD COLUMN shop_name TEXT NOT NULL DEFAULT ''")},
        {QStringLiteral("price_confidence"),
         QStringLiteral("ALTER TABLE products ADD COLUMN price_confidence INTEGER NOT NULL DEFAULT 2")},
        {QStringLiteral("price_source"),
         QStringLiteral("ALTER TABLE products ADD COLUMN price_source TEXT NOT NULL DEFAULT '历史记录'")},
        {QStringLiteral("alert_on_30d_low"),
         QStringLiteral("ALTER TABLE products ADD COLUMN alert_on_30d_low INTEGER NOT NULL DEFAULT 0")},
        {QStringLiteral("alert_drop_percent"),
         QStringLiteral("ALTER TABLE products ADD COLUMN alert_drop_percent REAL NOT NULL DEFAULT 0")},
    };
    for (const auto& migration : migrations)
    {
        if (!existingColumns.contains(migration.first) && !columns.exec(migration.second))
        {
            throw std::runtime_error(columns.lastError().text().toStdString());
        }
    }

    QSqlQuery historyColumns(m_database);
    if (!historyColumns.exec(QStringLiteral("PRAGMA table_info(price_history)")))
    {
        throw std::runtime_error(historyColumns.lastError().text().toStdString());
    }
    QSet<QString> existingHistoryColumns;
    while (historyColumns.next())
    {
        existingHistoryColumns.insert(historyColumns.value(1).toString());
    }
    const QVector<QPair<QString, QString>> historyMigrations = {
        {QStringLiteral("confidence"),
         QStringLiteral("ALTER TABLE price_history ADD COLUMN confidence INTEGER NOT NULL DEFAULT 2")},
        {QStringLiteral("source"),
         QStringLiteral("ALTER TABLE price_history ADD COLUMN source TEXT NOT NULL DEFAULT '历史记录'")},
    };
    for (const auto& migration : historyMigrations)
    {
        if (!existingHistoryColumns.contains(migration.first) &&
            !historyColumns.exec(migration.second))
        {
            throw std::runtime_error(historyColumns.lastError().text().toStdString());
        }
    }
}

SqliteStore::~SqliteStore()
{
    const QString connectionName = m_connectionName;
    m_database.close();
    m_database = QSqlDatabase();
    QSqlDatabase::removeDatabase(connectionName);
}

auto SqliteStore::loadProducts() -> QVector<ProductRecord>
{
    QVector<ProductRecord> products;
    QSqlQuery query(m_database);
    if (!query.exec(QStringLiteral(
            "SELECT id,original_url,canonical_url,platform,product_id,sku_id,comparison_group,"
            "comparison_model,shop_name,title,"
            "target_price,current_price,coupon,price_confidence,price_source,last_error,checked_at,enabled,"
            "alert_on_30d_low,alert_drop_percent "
            "FROM products "
            "ORDER BY id DESC")))
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }

    while (query.next())
    {
        ProductRecord product;
        product.id = query.value(0).toInt();
        product.originalUrl = query.value(1).toString();
        product.canonicalUrl = query.value(2).toString();
        const QString platform = query.value(3).toString();
        if (platform == QLatin1String("jd"))
            product.platform = Platform::Jd;
        else if (platform == QLatin1String("taobao"))
            product.platform = Platform::Taobao;
        else if (platform == QLatin1String("douyin"))
            product.platform = Platform::Douyin;
        else if (platform == QLatin1String("pinduoduo"))
            product.platform = Platform::Pinduoduo;
        product.productId = query.value(4).toString();
        product.skuId = query.value(5).toString();
        product.comparisonGroup = query.value(6).toString();
        product.comparisonModel = query.value(7).toString();
        product.shopName = query.value(8).toString();
        product.title = query.value(9).toString();
        product.targetPrice = query.value(10).toDouble();
        product.currentPrice = query.value(11).toDouble();
        product.coupon = query.value(12).toDouble();
        product.priceConfidence = static_cast<PriceConfidence>(query.value(13).toInt());
        product.priceSource = query.value(14).toString();
        product.lastError = query.value(15).toString();
        const qint64 checkedAt = query.value(16).toLongLong();
        if (checkedAt != 0)
            product.checkedAt = QDateTime::fromMSecsSinceEpoch(checkedAt);
        product.enabled = query.value(17).toInt() != 0;
        product.alertOn30DayLow = query.value(18).toInt() != 0;
        product.alertDropPercent = query.value(19).toDouble();
        products.append(product);
    }
    return products;
}

auto SqliteStore::loadPriceHistory(int productId) -> QVector<PricePoint>
{
    QVector<PricePoint> points;
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "SELECT price,coupon,checked_at,confidence,source FROM price_history "
        "WHERE product_id=? ORDER BY checked_at"));
    query.addBindValue(productId);
    if (!query.exec())
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
    while (query.next())
    {
        points.append({query.value(0).toDouble(), query.value(1).toDouble(),
                       QDateTime::fromMSecsSinceEpoch(query.value(2).toLongLong()),
                       static_cast<PriceConfidence>(query.value(3).toInt()),
                       query.value(4).toString()});
    }
    return points;
}

auto SqliteStore::addProduct(ProductRecord product) -> int
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "INSERT INTO products(original_url,canonical_url,platform,product_id,sku_id,comparison_group,"
        "comparison_model,shop_name,title,target_price) VALUES(?,?,?,?,?,?,?,?,?,?)"));
    query.addBindValue(product.originalUrl);
    query.addBindValue(product.canonicalUrl);
    const QString platform = product.platform == Platform::Jd
                                 ? QStringLiteral("jd")
                             : product.platform == Platform::Taobao
                                 ? QStringLiteral("taobao")
                             : product.platform == Platform::Douyin
                                 ? QStringLiteral("douyin")
                             : product.platform == Platform::Pinduoduo
                                 ? QStringLiteral("pinduoduo")
                                 : QString{};
    if (platform.isEmpty())
        throw std::runtime_error("不支持的平台类型");
    query.addBindValue(platform);
    query.addBindValue(product.productId);
    query.addBindValue(product.skuId);
    query.addBindValue(product.comparisonGroup.trimmed().isEmpty()
                           ? QStringLiteral("") : product.comparisonGroup.trimmed());
    query.addBindValue(product.comparisonModel.trimmed().isEmpty()
                           ? QStringLiteral("") : product.comparisonModel.trimmed());
    query.addBindValue(product.shopName.trimmed().isEmpty()
                           ? QStringLiteral("") : product.shopName.trimmed());
    query.addBindValue(product.title);
    query.addBindValue(product.targetPrice);
    if (!query.exec())
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
    return query.lastInsertId().toInt();
}

auto SqliteStore::updateProductComparisonInfo(const ProductRecord& product) -> void
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "UPDATE products SET comparison_group=?,comparison_model=?,shop_name=? WHERE id=?"));
    query.addBindValue(product.comparisonGroup.trimmed().isEmpty()
                           ? QStringLiteral("") : product.comparisonGroup.trimmed());
    query.addBindValue(product.comparisonModel.trimmed().isEmpty()
                           ? QStringLiteral("") : product.comparisonModel.trimmed());
    query.addBindValue(product.shopName.trimmed().isEmpty()
                           ? QStringLiteral("") : product.shopName.trimmed());
    query.addBindValue(product.id);
    if (!query.exec())
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
}

auto SqliteStore::updateTargetPrice(int productId, double targetPrice) -> void
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral("UPDATE products SET target_price=? WHERE id=?"));
    query.addBindValue(targetPrice);
    query.addBindValue(productId);
    if (!query.exec())
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
}

auto SqliteStore::setProductEnabled(int productId, bool enabled) -> void
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral("UPDATE products SET enabled=? WHERE id=?"));
    query.addBindValue(enabled ? 1 : 0);
    query.addBindValue(productId);
    if (!query.exec())
        throw std::runtime_error(query.lastError().text().toStdString());
}

auto SqliteStore::updateProductAlertSettings(int productId, bool alertOn30DayLow,
                                             double alertDropPercent) -> void
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "UPDATE products SET alert_on_30d_low=?,alert_drop_percent=? WHERE id=?"));
    query.addBindValue(alertOn30DayLow ? 1 : 0);
    query.addBindValue(alertDropPercent);
    query.addBindValue(productId);
    if (!query.exec())
        throw std::runtime_error(query.lastError().text().toStdString());
}

auto SqliteStore::updatePrice(int productId, const PriceResult& result) -> void
{
    if (!result.success)
    {
        QSqlQuery query(m_database);
        query.prepare(QStringLiteral("UPDATE products SET checked_at=?,last_error=? WHERE id=?"));
        query.addBindValue(result.checkedAt.toMSecsSinceEpoch());
        query.addBindValue(result.error);
        query.addBindValue(productId);
        if (!query.exec())
            throw std::runtime_error(query.lastError().text().toStdString());
        return;
    }

    if (!m_database.transaction())
        throw std::runtime_error(m_database.lastError().text().toStdString());

    QSqlQuery update(m_database);
    update.prepare(QStringLiteral(
        "UPDATE products SET title=?,current_price=?,coupon=?,price_confidence=?,price_source=?,"
        "last_error=?,checked_at=? WHERE id=?"));
    update.addBindValue(result.title);
    update.addBindValue(result.price);
    update.addBindValue(result.coupon);
    update.addBindValue(static_cast<int>(result.confidence));
    update.addBindValue(result.source.isEmpty() ? QStringLiteral("页面价格") : result.source);
    update.addBindValue(result.warning.isEmpty() ? QStringLiteral("") : result.warning);
    update.addBindValue(result.checkedAt.toMSecsSinceEpoch());
    update.addBindValue(productId);
    if (!update.exec())
    {
        m_database.rollback();
        throw std::runtime_error(update.lastError().text().toStdString());
    }

    QSqlQuery history(m_database);
    history.prepare(QStringLiteral(
        "INSERT INTO price_history(product_id,price,coupon,confidence,source,checked_at) "
        "VALUES(?,?,?,?,?,?)"));
    history.addBindValue(productId);
    history.addBindValue(result.price);
    history.addBindValue(result.coupon);
    history.addBindValue(static_cast<int>(result.confidence));
    history.addBindValue(result.source.isEmpty() ? QStringLiteral("页面价格") : result.source);
    history.addBindValue(result.checkedAt.toMSecsSinceEpoch());
    if (!history.exec())
    {
        m_database.rollback();
        throw std::runtime_error(history.lastError().text().toStdString());
    }
    if (!m_database.commit())
        throw std::runtime_error(m_database.lastError().text().toStdString());
}

auto SqliteStore::addPriceAlert(int productId, const QString& alertType, const QString& message,
                                double observedPrice, const QDateTime& triggeredAt) -> void
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "INSERT INTO price_alerts(product_id,alert_type,message,observed_price,triggered_at) "
        "VALUES(?,?,?,?,?)"));
    query.addBindValue(productId);
    query.addBindValue(alertType);
    query.addBindValue(message);
    query.addBindValue(observedPrice);
    query.addBindValue(triggeredAt.toMSecsSinceEpoch());
    if (!query.exec())
        throw std::runtime_error(query.lastError().text().toStdString());
}

auto SqliteStore::loadPriceAlerts(int limit) -> QVector<PriceAlert>
{
    QVector<PriceAlert> alerts;
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "SELECT a.id,a.product_id,COALESCE(p.title,''),COALESCE(p.comparison_model,''),"
        "COALESCE(p.shop_name,''),a.alert_type,a.message,a.observed_price,a.triggered_at "
        "FROM price_alerts a LEFT JOIN products p ON p.id=a.product_id "
        "ORDER BY a.triggered_at DESC LIMIT ?"));
    query.addBindValue(qBound(1, limit, 1000));
    if (!query.exec())
        throw std::runtime_error(query.lastError().text().toStdString());
    while (query.next())
    {
        PriceAlert alert;
        alert.id = query.value(0).toInt();
        alert.productId = query.value(1).toInt();
        alert.productTitle = query.value(2).toString();
        alert.comparisonModel = query.value(3).toString();
        alert.shopName = query.value(4).toString();
        alert.alertType = query.value(5).toString();
        alert.message = query.value(6).toString();
        alert.observedPrice = query.value(7).toDouble();
        alert.triggeredAt = QDateTime::fromMSecsSinceEpoch(query.value(8).toLongLong());
        alerts.append(std::move(alert));
    }
    return alerts;
}

auto SqliteStore::exportPortableBackup() -> QJsonDocument
{
    QJsonArray productsJson;
    for (const ProductRecord& product : loadProducts())
    {
        const UrlParseResult safeLink = parseProductUrl(product.canonicalUrl);
        if (!safeLink.success || safeLink.product.platform != product.platform)
            throw std::runtime_error("无法为迁移备份安全处理商品链接");
        const QString platform = safeLink.product.platform == Platform::Jd
                                     ? QStringLiteral("jd")
                                 : safeLink.product.platform == Platform::Taobao
                                     ? QStringLiteral("taobao")
                                 : safeLink.product.platform == Platform::Douyin
                                     ? QStringLiteral("douyin")
                                 : safeLink.product.platform == Platform::Pinduoduo
                                     ? QStringLiteral("pinduoduo")
                                     : QString{};
        if (platform.isEmpty())
            throw std::runtime_error("迁移备份中包含不支持的平台");
        QJsonObject item;
        item.insert(QStringLiteral("originalUrl"), safeLink.product.canonicalUrl);
        item.insert(QStringLiteral("canonicalUrl"), safeLink.product.canonicalUrl);
        item.insert(QStringLiteral("platform"), platform);
        item.insert(QStringLiteral("productId"), safeLink.product.productId);
        item.insert(QStringLiteral("skuId"), safeLink.product.skuId);
        item.insert(QStringLiteral("comparisonGroup"), product.comparisonGroup);
        item.insert(QStringLiteral("comparisonModel"), product.comparisonModel);
        item.insert(QStringLiteral("shopName"), product.shopName);
        item.insert(QStringLiteral("title"), product.title);
        item.insert(QStringLiteral("targetPrice"), product.targetPrice);
        item.insert(QStringLiteral("currentPrice"), product.currentPrice);
        item.insert(QStringLiteral("coupon"), product.coupon);
        item.insert(QStringLiteral("priceConfidence"), static_cast<int>(product.priceConfidence));
        item.insert(QStringLiteral("priceSource"), product.priceSource);
        item.insert(QStringLiteral("lastError"), product.lastError);
        item.insert(QStringLiteral("checkedAt"),
                    product.checkedAt.isValid() ? product.checkedAt.toMSecsSinceEpoch() : 0);
        item.insert(QStringLiteral("enabled"), product.enabled);
        item.insert(QStringLiteral("alertOn30DayLow"), product.alertOn30DayLow);
        item.insert(QStringLiteral("alertDropPercent"), product.alertDropPercent);

        QJsonArray historyJson;
        for (const PricePoint& point : loadPriceHistory(product.id))
        {
            QJsonObject historyPoint;
            historyPoint.insert(QStringLiteral("price"), point.price);
            historyPoint.insert(QStringLiteral("coupon"), point.coupon);
            historyPoint.insert(QStringLiteral("checkedAt"), point.checkedAt.toMSecsSinceEpoch());
            historyPoint.insert(QStringLiteral("confidence"), static_cast<int>(point.confidence));
            historyPoint.insert(QStringLiteral("source"), point.source);
            historyJson.append(historyPoint);
        }
        item.insert(QStringLiteral("history"), historyJson);
        productsJson.append(item);
    }

    QJsonArray alertsJson;
    QSqlQuery alerts(m_database);
    if (!alerts.exec(QStringLiteral(
            "SELECT p.canonical_url,a.alert_type,a.message,a.observed_price,a.triggered_at "
            "FROM price_alerts a JOIN products p ON p.id=a.product_id ORDER BY a.triggered_at")))
        throw std::runtime_error(alerts.lastError().text().toStdString());
    while (alerts.next())
    {
        QJsonObject item;
        item.insert(QStringLiteral("canonicalUrl"), alerts.value(0).toString());
        item.insert(QStringLiteral("type"), alerts.value(1).toString());
        item.insert(QStringLiteral("message"), alerts.value(2).toString());
        item.insert(QStringLiteral("price"), alerts.value(3).toDouble());
        item.insert(QStringLiteral("triggeredAt"), alerts.value(4).toLongLong());
        alertsJson.append(item);
    }

    QJsonObject backup;
    backup.insert(QStringLiteral("format"), QStringLiteral("qt-price-monitor-backup"));
    backup.insert(QStringLiteral("version"), 1);
    backup.insert(QStringLiteral("createdAt"), QDateTime::currentDateTimeUtc().toString(Qt::ISODate));
    backup.insert(QStringLiteral("products"), productsJson);
    backup.insert(QStringLiteral("alerts"), alertsJson);
    return QJsonDocument(backup);
}

auto SqliteStore::mergePortableBackup(const QJsonDocument& backup) -> BackupMergeResult
{
    const QJsonObject root = backup.object();
    if (!backup.isObject() || root.value(QStringLiteral("format")).toString() !=
                                  QLatin1String("qt-price-monitor-backup") ||
        root.value(QStringLiteral("version")).toInt() != 1 ||
        !root.value(QStringLiteral("products")).isArray())
        throw std::runtime_error("备份文件格式不受支持");

    if (!m_database.transaction())
        throw std::runtime_error(m_database.lastError().text().toStdString());

    BackupMergeResult result;
    QHash<QString, int> productIds;
    const auto fail = [this](const QString& message)
    {
        m_database.rollback();
        throw std::runtime_error(message.toStdString());
    };
    const auto platformFromString = [](const QString& name)
    {
        if (name == QLatin1String("jd"))
            return Platform::Jd;
        if (name == QLatin1String("taobao"))
            return Platform::Taobao;
        if (name == QLatin1String("douyin"))
            return Platform::Douyin;
        if (name == QLatin1String("pinduoduo"))
            return Platform::Pinduoduo;
        return Platform::Unknown;
    };
    const auto confidenceFromInt = [](int value)
    {
        return static_cast<PriceConfidence>(qBound(0, value, 3));
    };

    for (const QJsonValue& value : root.value(QStringLiteral("products")).toArray())
    {
        if (!value.isObject())
            fail(QStringLiteral("备份中包含格式错误的商品记录"));
        const QJsonObject item = value.toObject();
        ProductRecord imported;
        const QString backupUrl = item.value(QStringLiteral("canonicalUrl")).toString();
        const Platform backupPlatform = platformFromString(
            item.value(QStringLiteral("platform")).toString());
        const UrlParseResult parsedUrl = parseProductUrl(backupUrl);
        if (!parsedUrl.success || parsedUrl.product.platform != backupPlatform)
            fail(QStringLiteral("备份中包含无效的商品链接或平台"));
        imported.canonicalUrl = parsedUrl.product.canonicalUrl;
        imported.originalUrl = parsedUrl.product.originalUrl;
        imported.platform = parsedUrl.product.platform;
        imported.productId = parsedUrl.product.productId;
        imported.skuId = parsedUrl.product.skuId;
        imported.comparisonGroup = item.value(QStringLiteral("comparisonGroup")).toString();
        imported.comparisonModel = item.value(QStringLiteral("comparisonModel")).toString();
        imported.shopName = item.value(QStringLiteral("shopName")).toString();
        imported.title = item.value(QStringLiteral("title")).toString();
        imported.targetPrice = qMax(0.0, item.value(QStringLiteral("targetPrice")).toDouble());
        imported.currentPrice = item.value(QStringLiteral("currentPrice")).toDouble(-1.0);
        imported.coupon = qMax(0.0, item.value(QStringLiteral("coupon")).toDouble());
        imported.priceConfidence = confidenceFromInt(
            item.value(QStringLiteral("priceConfidence")).toInt());
        imported.priceSource = item.value(QStringLiteral("priceSource")).toString();
        imported.lastError = item.value(QStringLiteral("lastError")).toString();
        imported.checkedAt = QDateTime::fromMSecsSinceEpoch(
            item.value(QStringLiteral("checkedAt")).toVariant().toLongLong());
        imported.enabled = item.value(QStringLiteral("enabled")).toBool(true);
        imported.alertOn30DayLow = item.value(QStringLiteral("alertOn30DayLow")).toBool(false);
        imported.alertDropPercent = qBound(0.0,
            item.value(QStringLiteral("alertDropPercent")).toDouble(), 100.0);

        int localId = 0;
        qint64 localCheckedAt = 0;
        double localTargetPrice = 0.0;
        bool localAlertOnLow = false;
        double localAlertDropPercent = 0.0;
        QString localGroup;
        QString localModel;
        QString localShop;
        QString localTitle;
        QSqlQuery existing(m_database);
        existing.prepare(QStringLiteral(
            "SELECT id,checked_at,comparison_group,comparison_model,shop_name,COALESCE(title,''),"
            "target_price,alert_on_30d_low,alert_drop_percent "
            "FROM products WHERE canonical_url=?"));
        existing.addBindValue(imported.canonicalUrl);
        if (!existing.exec())
            fail(existing.lastError().text());
        if (existing.next())
        {
            localId = existing.value(0).toInt();
            localCheckedAt = existing.value(1).toLongLong();
            localGroup = existing.value(2).toString();
            localModel = existing.value(3).toString();
            localShop = existing.value(4).toString();
            localTitle = existing.value(5).toString();
            localTargetPrice = existing.value(6).toDouble();
            localAlertOnLow = existing.value(7).toInt() != 0;
            localAlertDropPercent = existing.value(8).toDouble();
            if (localGroup.isEmpty() || localModel.isEmpty() || localShop.isEmpty())
            {
                ProductRecord info;
                info.id = localId;
                info.comparisonGroup = localGroup.isEmpty() ? imported.comparisonGroup : localGroup;
                info.comparisonModel = localModel.isEmpty() ? imported.comparisonModel : localModel;
                info.shopName = localShop.isEmpty() ? imported.shopName : localShop;
                updateProductComparisonInfo(info);
            }
            QSqlQuery mergeSettings(m_database);
            mergeSettings.prepare(QStringLiteral(
                "UPDATE products SET target_price=?,alert_on_30d_low=?,alert_drop_percent=? "
                "WHERE id=?"));
            mergeSettings.addBindValue(localTargetPrice > 0.0 ? localTargetPrice
                                                               : imported.targetPrice);
            mergeSettings.addBindValue(localAlertOnLow || imported.alertOn30DayLow ? 1 : 0);
            mergeSettings.addBindValue(localAlertDropPercent > 0.0 ? localAlertDropPercent
                                                                   : imported.alertDropPercent);
            mergeSettings.addBindValue(localId);
            if (!mergeSettings.exec())
                fail(mergeSettings.lastError().text());
        }
        else
        {
            localId = addProduct(imported);
            setProductEnabled(localId, imported.enabled);
            updateProductAlertSettings(localId, imported.alertOn30DayLow,
                                       imported.alertDropPercent);
            ++result.addedProducts;
        }
        productIds.insert(imported.canonicalUrl, localId);

        if (imported.checkedAt.isValid() && imported.currentPrice >= 0.0 &&
            imported.checkedAt.toMSecsSinceEpoch() > localCheckedAt)
        {
            QSqlQuery update(m_database);
            update.prepare(QStringLiteral(
                "UPDATE products SET title=?,current_price=?,coupon=?,price_confidence=?,"
                "price_source=?,last_error=?,checked_at=? WHERE id=?"));
            update.addBindValue(imported.title.isEmpty() ? localTitle : imported.title);
            update.addBindValue(imported.currentPrice);
            update.addBindValue(imported.coupon);
            update.addBindValue(static_cast<int>(imported.priceConfidence));
            update.addBindValue(imported.priceSource);
            update.addBindValue(imported.lastError);
            update.addBindValue(imported.checkedAt.toMSecsSinceEpoch());
            update.addBindValue(localId);
            if (!update.exec())
                fail(update.lastError().text());
        }

        for (const QJsonValue& historyValue : item.value(QStringLiteral("history")).toArray())
        {
            if (!historyValue.isObject())
                continue;
            const QJsonObject history = historyValue.toObject();
            const double price = history.value(QStringLiteral("price")).toDouble(-1.0);
            const double coupon = qMax(0.0, history.value(QStringLiteral("coupon")).toDouble());
            const qint64 checkedAt = history.value(QStringLiteral("checkedAt")).toVariant().toLongLong();
            if (price < 0.0 || checkedAt <= 0)
                continue;
            const QString source = history.value(QStringLiteral("source")).toString();
            QSqlQuery duplicate(m_database);
            duplicate.prepare(QStringLiteral(
                "SELECT 1 FROM price_history WHERE product_id=? AND checked_at=? AND price=? "
                "AND coupon=? AND source=? LIMIT 1"));
            duplicate.addBindValue(localId);
            duplicate.addBindValue(checkedAt);
            duplicate.addBindValue(price);
            duplicate.addBindValue(coupon);
            duplicate.addBindValue(source);
            if (!duplicate.exec())
                fail(duplicate.lastError().text());
            if (duplicate.next())
                continue;
            QSqlQuery insert(m_database);
            insert.prepare(QStringLiteral(
                "INSERT INTO price_history(product_id,price,coupon,confidence,source,checked_at) "
                "VALUES(?,?,?,?,?,?)"));
            insert.addBindValue(localId);
            insert.addBindValue(price);
            insert.addBindValue(coupon);
            insert.addBindValue(static_cast<int>(confidenceFromInt(
                history.value(QStringLiteral("confidence")).toInt())));
            insert.addBindValue(source);
            insert.addBindValue(checkedAt);
            if (!insert.exec())
                fail(insert.lastError().text());
            ++result.mergedHistoryPoints;
        }
    }

    for (const QJsonValue& alertValue : root.value(QStringLiteral("alerts")).toArray())
    {
        if (!alertValue.isObject())
            continue;
        const QJsonObject alert = alertValue.toObject();
        const QString canonicalUrl = alert.value(QStringLiteral("canonicalUrl")).toString();
        int productId = productIds.value(canonicalUrl, 0);
        if (productId == 0)
        {
            QSqlQuery lookup(m_database);
            lookup.prepare(QStringLiteral("SELECT id FROM products WHERE canonical_url=?"));
            lookup.addBindValue(canonicalUrl);
            if (!lookup.exec())
                fail(lookup.lastError().text());
            if (lookup.next())
                productId = lookup.value(0).toInt();
        }
        const qint64 triggeredAt = alert.value(QStringLiteral("triggeredAt")).toVariant().toLongLong();
        const QString type = alert.value(QStringLiteral("type")).toString();
        const QString message = alert.value(QStringLiteral("message")).toString();
        const double price = alert.value(QStringLiteral("price")).toDouble(-1.0);
        if (productId <= 0 || triggeredAt <= 0 || type.isEmpty())
            continue;
        QSqlQuery duplicate(m_database);
        duplicate.prepare(QStringLiteral(
            "SELECT 1 FROM price_alerts WHERE product_id=? AND alert_type=? AND message=? "
            "AND observed_price=? AND triggered_at=? LIMIT 1"));
        duplicate.addBindValue(productId);
        duplicate.addBindValue(type);
        duplicate.addBindValue(message);
        duplicate.addBindValue(price);
        duplicate.addBindValue(triggeredAt);
        if (!duplicate.exec())
            fail(duplicate.lastError().text());
        if (duplicate.next())
            continue;
        QSqlQuery insert(m_database);
        insert.prepare(QStringLiteral(
            "INSERT INTO price_alerts(product_id,alert_type,message,observed_price,triggered_at) "
            "VALUES(?,?,?,?,?)"));
        insert.addBindValue(productId);
        insert.addBindValue(type);
        insert.addBindValue(message);
        insert.addBindValue(price);
        insert.addBindValue(triggeredAt);
        if (!insert.exec())
            fail(insert.lastError().text());
        ++result.importedAlerts;
    }

    if (!m_database.commit())
    {
        const QString error = m_database.lastError().text();
        m_database.rollback();
        throw std::runtime_error(error.toStdString());
    }
    return result;
}

auto SqliteStore::removeProduct(int productId) -> void
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral("DELETE FROM products WHERE id=?"));
    query.addBindValue(productId);
    if (!query.exec())
        throw std::runtime_error(query.lastError().text().toStdString());
}

} // namespace price_monitor
