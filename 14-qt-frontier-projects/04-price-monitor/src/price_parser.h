#pragma once

#include "price_types.h"

#include <QJsonObject>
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
    Platform platform = Platform::Unknown;
    QString accessIssue;
};

auto requiresDetailPrice(Platform platform) -> bool;
auto detailPriceScript(const ProductRecord& product) -> QString;
auto priceSnapshotFromJson(const QJsonObject& object, Platform platform) -> PricePageSnapshot;
[[nodiscard]] auto parsePagePrice(const QByteArray& body) -> PriceResult;
[[nodiscard]] auto parsePagePrice(const PricePageSnapshot& snapshot) -> PriceResult;

} // namespace price_monitor
