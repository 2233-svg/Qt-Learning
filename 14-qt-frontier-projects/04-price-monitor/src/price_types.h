#pragma once

#include <QDateTime>
#include <QString>
#include <QVector>

namespace price_monitor
{

enum class Platform
{
    Unknown,
    Jd,
    Taobao,
    Douyin,
    Pinduoduo,
};

enum class PriceConfidence : int
{
    Unknown = 0,
    Low = 1,
    Medium = 2,
    High = 3,
};

enum class PriceCheckState
{
    Idle,
    Queued,
    Running,
    Retrying,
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
    QString comparisonGroup;
    QString comparisonModel;
    QString shopName;
    QString title;
    double targetPrice = 0.0;
    double currentPrice = -1.0;
    double coupon = 0.0;
    bool alertOn30DayLow = false;
    double alertDropPercent = 0.0;
    PriceConfidence priceConfidence = PriceConfidence::Unknown;
    QString priceSource;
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
    PriceConfidence confidence = PriceConfidence::Medium;
    QString source;
    QString warning;
    QString error;
    QDateTime checkedAt;
};

struct PricePoint
{
    double price = 0.0;
    double coupon = 0.0;
    QDateTime checkedAt;
    PriceConfidence confidence = PriceConfidence::Medium;
    QString source;
};

struct PriceAlert
{
    int id = 0;
    int productId = 0;
    QString productTitle;
    QString comparisonModel;
    QString shopName;
    QString alertType;
    QString message;
    double observedPrice = -1.0;
    QDateTime triggeredAt;
};

struct BackupMergeResult
{
    int addedProducts = 0;
    int mergedHistoryPoints = 0;
    int importedAlerts = 0;
};

struct PriceForecast
{
    bool available = false;
    double expectedPrice = -1.0;
    double lowerPrice = -1.0;
    double upperPrice = -1.0;
    QDateTime forecastAt;
    int observedDays = 0;
};

struct PriceSeries
{
    QString label;
    double targetPrice = 0.0;
    bool selected = false;
    QVector<PricePoint> points;
    PriceForecast forecast;
};

} // namespace price_monitor
