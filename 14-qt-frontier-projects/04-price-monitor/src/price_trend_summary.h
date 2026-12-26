#pragma once

#include "price_types.h"

namespace price_monitor
{

struct RelativePriceTrendPoint
{
    QDate date;
    double medianChangePercent = 0.0;
    double lowerQuartilePercent = 0.0;
    double upperQuartilePercent = 0.0;
    int productCount = 0;
};

struct RelativePriceTrendSummary
{
    QVector<RelativePriceTrendPoint> points;
    int productCount = 0;
};

auto buildRelativePriceTrendSummary(const QVector<QVector<PricePoint>>& histories,
                                    int windowDays = 30) -> RelativePriceTrendSummary;

} // namespace price_monitor
