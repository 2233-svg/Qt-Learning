#include "price_trend_summary.h"

#include <QMap>

#include <algorithm>
#include <cmath>
#include <limits>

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

auto quantile(const QVector<double>& sortedValues, double fraction) -> double
{
    if (sortedValues.size() == 1)
        return sortedValues.first();
    const double position = fraction * (sortedValues.size() - 1);
    const int left = static_cast<int>(position);
    const int right = qMin(left + 1, sortedValues.size() - 1);
    const double remainder = position - left;
    return sortedValues.at(left) * (1.0 - remainder) + sortedValues.at(right) * remainder;
}

} // namespace

auto buildRelativePriceTrendSummary(const QVector<QVector<PricePoint>>& histories,
                                    int windowDays) -> RelativePriceTrendSummary
{
    RelativePriceTrendSummary summary;
    if (windowDays < 2)
        return summary;

    QVector<QMap<qint64, double>> dailyPrices;
    dailyPrices.reserve(histories.size());
    qint64 latestDay = std::numeric_limits<qint64>::lowest();
    for (const QVector<PricePoint>& history : histories)
    {
        QMap<qint64, QVector<double>> samplesByDay;
        for (const PricePoint& point : history)
        {
            if (point.confidence < PriceConfidence::Medium || !point.checkedAt.isValid() ||
                !std::isfinite(point.price) || point.price <= 0.0)
                continue;
            const qint64 day = point.checkedAt.date().toJulianDay();
            samplesByDay[day].append(point.price);
            latestDay = qMax(latestDay, day);
        }

        QMap<qint64, double> productDays;
        for (auto it = samplesByDay.cbegin(); it != samplesByDay.cend(); ++it)
            productDays.insert(it.key(), median(it.value()));
        dailyPrices.append(std::move(productDays));
    }

    if (latestDay == std::numeric_limits<qint64>::lowest())
        return summary;

    const qint64 firstDay = latestDay - windowDays + 1;
    QMap<qint64, QVector<double>> changesByDay;
    for (QMap<qint64, double>& productDays : dailyPrices)
    {
        for (auto it = productDays.begin(); it != productDays.end();)
        {
            if (it.key() < firstDay)
                it = productDays.erase(it);
            else
                ++it;
        }
        if (productDays.size() < 2)
            continue;

        const double baseline = productDays.first();
        if (!std::isfinite(baseline) || baseline <= 0.0)
            continue;
        ++summary.productCount;
        for (auto it = productDays.cbegin(); it != productDays.cend(); ++it)
            changesByDay[it.key()].append((it.value() / baseline - 1.0) * 100.0);
    }

    for (auto it = changesByDay.cbegin(); it != changesByDay.cend(); ++it)
    {
        QVector<double> changes = it.value();
        std::sort(changes.begin(), changes.end());
        summary.points.append({QDate::fromJulianDay(it.key()), median(changes),
                               quantile(changes, 0.25), quantile(changes, 0.75),
                               static_cast<int>(changes.size())});
    }
    return summary;
}

} // namespace price_monitor
