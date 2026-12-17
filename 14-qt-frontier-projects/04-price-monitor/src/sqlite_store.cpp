#include "sqlite_store.h"

#include <QDir>
#include <QFileInfo>
#include <QSqlError>
#include <QSqlQuery>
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
                       "platform TEXT NOT NULL, product_id TEXT, sku_id TEXT, title TEXT,"
                       "target_price REAL NOT NULL DEFAULT 0, current_price REAL NOT NULL DEFAULT -1,"
                       "coupon REAL NOT NULL DEFAULT 0, last_error TEXT NOT NULL DEFAULT '',"
                       "checked_at INTEGER NOT NULL DEFAULT 0,"
                       "enabled INTEGER NOT NULL DEFAULT 1)"),
        QStringLiteral("CREATE TABLE IF NOT EXISTS price_history ("
                       "id INTEGER PRIMARY KEY AUTOINCREMENT, product_id INTEGER NOT NULL,"
                       "price REAL NOT NULL, coupon REAL NOT NULL DEFAULT 0, checked_at INTEGER NOT NULL,"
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
    bool hasLastError = false;
    while (columns.next())
    {
        if (columns.value(1).toString() == QLatin1String("last_error"))
        {
            hasLastError = true;
            break;
        }
    }
    if (!hasLastError &&
        !columns.exec(QStringLiteral(
            "ALTER TABLE products ADD COLUMN last_error TEXT NOT NULL DEFAULT ''")))
    {
        throw std::runtime_error(columns.lastError().text().toStdString());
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
            "SELECT id,original_url,canonical_url,platform,product_id,sku_id,title,"
            "target_price,current_price,coupon,last_error,checked_at,enabled FROM products "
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
        product.productId = query.value(4).toString();
        product.skuId = query.value(5).toString();
        product.title = query.value(6).toString();
        product.targetPrice = query.value(7).toDouble();
        product.currentPrice = query.value(8).toDouble();
        product.coupon = query.value(9).toDouble();
        product.lastError = query.value(10).toString();
        product.checkedAt = QDateTime::fromMSecsSinceEpoch(query.value(11).toLongLong());
        product.enabled = query.value(12).toInt() != 0;
        products.append(product);
    }
    return products;
}

auto SqliteStore::loadPriceHistory(int productId) -> QVector<PricePoint>
{
    QVector<PricePoint> points;
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "SELECT price,checked_at FROM price_history WHERE product_id=? ORDER BY checked_at"));
    query.addBindValue(productId);
    if (!query.exec())
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
    while (query.next())
    {
        points.append({query.value(0).toDouble(),
                       QDateTime::fromMSecsSinceEpoch(query.value(1).toLongLong())});
    }
    return points;
}

auto SqliteStore::addProduct(ProductRecord product) -> int
{
    QSqlQuery query(m_database);
    query.prepare(QStringLiteral(
        "INSERT INTO products(original_url,canonical_url,platform,product_id,sku_id,title,target_price) "
        "VALUES(?,?,?,?,?,?,?)"));
    query.addBindValue(product.originalUrl);
    query.addBindValue(product.canonicalUrl);
    query.addBindValue(product.platform == Platform::Jd       ? QStringLiteral("jd")
                       : product.platform == Platform::Taobao ? QStringLiteral("taobao")
                                                               : QStringLiteral("douyin"));
    query.addBindValue(product.productId);
    query.addBindValue(product.skuId);
    query.addBindValue(product.title);
    query.addBindValue(product.targetPrice);
    if (!query.exec())
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
    return query.lastInsertId().toInt();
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
        "UPDATE products SET title=?,current_price=?,coupon=?,last_error='',checked_at=? WHERE id=?"));
    update.addBindValue(result.title);
    update.addBindValue(result.price);
    update.addBindValue(result.coupon);
    update.addBindValue(result.checkedAt.toMSecsSinceEpoch());
    update.addBindValue(productId);
    if (!update.exec())
    {
        m_database.rollback();
        throw std::runtime_error(update.lastError().text().toStdString());
    }

    QSqlQuery history(m_database);
    history.prepare(QStringLiteral(
        "INSERT INTO price_history(product_id,price,coupon,checked_at) VALUES(?,?,?,?)"));
    history.addBindValue(productId);
    history.addBindValue(result.price);
    history.addBindValue(result.coupon);
    history.addBindValue(result.checkedAt.toMSecsSinceEpoch());
    if (!history.exec())
    {
        m_database.rollback();
        throw std::runtime_error(history.lastError().text().toStdString());
    }
    if (!m_database.commit())
        throw std::runtime_error(m_database.lastError().text().toStdString());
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
