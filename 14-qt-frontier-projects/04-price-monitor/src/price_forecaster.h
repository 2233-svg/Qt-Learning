#pragma once

#include "price_types.h"

namespace price_monitor
{

[[nodiscard]] auto forecastPrice(const QVector<PricePoint>& points, int horizonDays = 7)
    -> PriceForecast;

} // namespace price_monitor
