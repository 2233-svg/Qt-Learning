#pragma once

#include "price_types.h"

namespace price_monitor
{

struct UrlParseResult
{
    bool success = false;
    ProductRecord product;
    QString error;
};

[[nodiscard]] auto parseProductUrl(const QString& text) -> UrlParseResult;

} // namespace price_monitor
