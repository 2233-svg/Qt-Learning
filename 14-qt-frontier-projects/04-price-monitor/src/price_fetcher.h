#pragma once

#include "price_types.h"

#include <QObject>
#include <QSet>

class QNetworkAccessManager;
class QNetworkReply;

namespace price_monitor
{

class PriceFetcher final : public QObject
{
    Q_OBJECT

public:
    explicit PriceFetcher(QObject* parent = nullptr);

    auto fetch(const ProductRecord& product) -> void;
    auto cancelAll() -> void;

signals:
    void finished(int productId, PriceResult result);

private:
    auto onFinished(QNetworkReply* reply) -> void;

    QNetworkAccessManager* m_manager = nullptr;
    QSet<int> m_inFlight;
};

} // namespace price_monitor
