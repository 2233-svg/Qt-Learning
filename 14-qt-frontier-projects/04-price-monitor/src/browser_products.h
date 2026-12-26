#pragma once

#include "price_types.h"

#include <QJsonArray>
#include <QUrl>

namespace price_monitor
{

auto productLinksScript() -> QString;
auto productsFromLinks(const QJsonArray& links, const QUrl& pageUrl) -> QVector<ProductRecord>;
auto productSearchUrl(Platform platform, const QString& keyword) -> QUrl;

} // namespace price_monitor
