#pragma once

#include "price_types.h"

#include <QVector>

namespace price_monitor
{

struct PriceCandidate
{
    QString value;
    QString context;
    bool struckThrough = false;
    bool machineReadable = false;
};

struct PricePageSnapshot
{
    QByteArray html;
    QString title;
    QString visibleText;
    QVector<PriceCandidate> candidates;
};

[[nodiscard]] auto parsePagePrice(const QByteArray& body) -> PriceResult;
[[nodiscard]] auto parsePagePrice(const PricePageSnapshot& snapshot) -> PriceResult;

} // namespace price_monitor
