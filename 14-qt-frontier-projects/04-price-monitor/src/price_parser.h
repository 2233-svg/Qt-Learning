#pragma once

#include "price_types.h"

namespace price_monitor
{

[[nodiscard]] auto parsePagePrice(const QByteArray& body) -> PriceResult;

} // namespace price_monitor
