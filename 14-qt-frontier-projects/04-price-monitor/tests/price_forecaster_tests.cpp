#include "price_forecaster.h"

#include <QCoreApplication>

#include <cmath>
#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QCoreApplication app(argc, argv);
    const QDate firstDay(2026, 1, 1);
    QVector<price_monitor::PricePoint> points;
    for (int day = 0; day < 14; ++day)
    {
        const double dailyPrice = 1000.0 - day * 10.0;
        const QDateTime checkedAt(firstDay.addDays(day), QTime(12, 0));
        points.append({dailyPrice, 0.0, checkedAt.addSecs(-3600),
                       price_monitor::PriceConfidence::High, QStringLiteral("test")});
        points.append({dailyPrice + 0.2, 0.0, checkedAt,
                       price_monitor::PriceConfidence::High, QStringLiteral("test")});
        points.append({dailyPrice, 0.0, checkedAt.addSecs(3600),
                       price_monitor::PriceConfidence::High, QStringLiteral("test")});
        if (day == 5)
            points.append({10000.0, 0.0, checkedAt.addSecs(7200),
                           price_monitor::PriceConfidence::High, QStringLiteral("outlier test")});
    }

    const auto forecast = price_monitor::forecastPrice(points);
    if (!forecast.available || forecast.observedDays != 14 ||
        forecast.expectedPrice >= 870.0 || forecast.expectedPrice <= 700.0 ||
        forecast.lowerPrice > forecast.expectedPrice ||
        forecast.upperPrice < forecast.expectedPrice ||
        forecast.forecastAt != points.last().checkedAt.addDays(7))
    {
        std::cerr << "Robust 7-day price trend forecast failed\n";
        return 1;
    }

    const auto insufficient = price_monitor::forecastPrice(points.mid(0, 18));
    if (insufficient.available)
    {
        std::cerr << "Forecast should require a week of distinct daily prices\n";
        return 1;
    }

    QVector<price_monitor::PricePoint> lowConfidencePoints = points;
    for (price_monitor::PricePoint& point : lowConfidencePoints)
        point.confidence = price_monitor::PriceConfidence::Low;
    if (price_monitor::forecastPrice(lowConfidencePoints).available)
    {
        std::cerr << "Low-confidence samples must not drive forecasts\n";
        return 1;
    }

    const auto invalidHorizon = price_monitor::forecastPrice(points, 0);
    if (invalidHorizon.available)
    {
        std::cerr << "Forecast should reject a non-positive horizon\n";
        return 1;
    }

    return 0;
}
