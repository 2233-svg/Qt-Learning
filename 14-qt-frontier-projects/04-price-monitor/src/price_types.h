#pragma once

#include <QDateTime>
#include <QString>

namespace price_monitor
{

enum class Platform
{
    Unknown,
    Jd,
    Taobao,
    Douyin,
};

auto platformName(Platform platform) -> QString;

struct ProductRecord
{
    int id = 0;
    QString originalUrl;
    QString canonicalUrl;
    Platform platform = Platform::Unknown;
    QString productId;
    QString skuId;
    QString title;
    double targetPrice = 0.0;
    double currentPrice = -1.0;
    double coupon = 0.0;
    QString lastError;
    QDateTime checkedAt;
    bool enabled = true;
};

struct PriceResult
{
    bool success = false;
    QString title;
    double price = -1.0;
    double coupon = 0.0;
    QString error;
    QDateTime checkedAt;
};

struct PricePoint
{
    double price = 0.0;
    QDateTime checkedAt;
};

} // namespace price_monitor
