#include "price_forecaster.h"

#include <QMap>

#include <algorithm>
#include <cmath>

namespace price_monitor
{
namespace
{

auto median(QVector<double> values) -> double
{
    if (values.isEmpty())
        return 0.0;

    std::sort(values.begin(), values.end());
    const int middle = values.size() / 2;
    if (values.size() % 2 != 0)
        return values.at(middle);
    return (values.at(middle - 1) + values.at(middle)) / 2.0;
}

struct DailyPrice
{
    qint64 day = 0;
    double price = 0.0;
};

} // namespace

auto forecastPrice(const QVector<PricePoint>& points, int horizonDays) -> PriceForecast
{
    PriceForecast forecast;
    if (horizonDays <= 0)
        return forecast;

    QMap<qint64, QVector<double>> pricesByDay;
    QDateTime latestSample;
    for (const PricePoint& point : points)
    {
        if (point.confidence < PriceConfidence::Medium || !point.checkedAt.isValid() ||
            !std::isfinite(point.price) || point.price <= 0.0)
            continue;
        const qint64 day = point.checkedAt.date().toJulianDay();
        pricesByDay[day].append(point.price);
        if (!latestSample.isValid() || point.checkedAt > latestSample)
            latestSample = point.checkedAt;
    }

    if (pricesByDay.isEmpty())
        return forecast;

    const qint64 latestDay = pricesByDay.lastKey();
    QVector<DailyPrice> dailyPrices;
    for (auto it = pricesByDay.cbegin(); it != pricesByDay.cend(); ++it)
    {
        if (it.key() < latestDay - 29)
            continue;
        dailyPrices.append({it.key(), median(it.value())});
    }

    if (dailyPrices.size() < 7 || dailyPrices.last().day - dailyPrices.first().day < 6)
        return forecast;

    QVector<double> slopes;
    for (int left = 0; left < dailyPrices.size(); ++left)
    {
        for (int right = left + 1; right < dailyPrices.size(); ++right)
        {
            const double elapsedDays = static_cast<double>(dailyPrices.at(right).day -
                                                           dailyPrices.at(left).day);
            slopes.append((dailyPrices.at(right).price - dailyPrices.at(left).price) /
                          elapsedDays);
        }
    }
    const double dailySlope = median(std::move(slopes));
    const qint64 firstDay = dailyPrices.first().day;

    QVector<double> interceptCandidates;
    for (const DailyPrice& day : dailyPrices)
    {
        const double elapsedDays = static_cast<double>(day.day - firstDay);
        interceptCandidates.append(day.price - dailySlope * elapsedDays);
    }
    const double intercept = median(interceptCandidates);

    QVector<double> residuals;
    for (const DailyPrice& day : dailyPrices)
    {
        const double elapsedDays = static_cast<double>(day.day - firstDay);
        residuals.append(day.price - (intercept + dailySlope * elapsedDays));
    }
    const double residualMedian = median(residuals);
    QVector<double> absoluteResiduals;
    for (double residual : residuals)
        absoluteResiduals.append(std::abs(residual - residualMedian));

    const double lastObservedPrice = dailyPrices.last().price;
    const double dampedChange = dailySlope * horizonDays * 0.5;
    forecast.expectedPrice = qMax(0.0, lastObservedPrice + dampedChange);
    const double residualSpread = 1.4826 * median(std::move(absoluteResiduals));
    const double horizonScale = std::sqrt(1.0 + static_cast<double>(horizonDays) /
                                                  dailyPrices.size());
    const double referenceRange = residualSpread * horizonScale;
    forecast.lowerPrice = qMax(0.0, forecast.expectedPrice - referenceRange);
    forecast.upperPrice = forecast.expectedPrice + referenceRange;
    forecast.forecastAt = latestSample.addDays(horizonDays);
    forecast.observedDays = dailyPrices.size();
    forecast.available = true;
    return forecast;
}

} // namespace price_monitor
