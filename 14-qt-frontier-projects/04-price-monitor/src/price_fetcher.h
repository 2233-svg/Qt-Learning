#pragma once

#include "price_types.h"

#include <QHash>
#include <QObject>
#include <QPointer>
#include <QQueue>
#include <QSet>

class QWebEnginePage;
class QWebEngineProfile;

namespace price_monitor
{

class PriceFetcher final : public QObject
{
    Q_OBJECT

public:
    explicit PriceFetcher(QWebEngineProfile* profile, QObject* parent = nullptr);

    auto fetch(const ProductRecord& product) -> bool;
    auto setPaused(bool paused) -> void;
    auto cancelProduct(int productId) -> void;
    auto cancelAll() -> void;

signals:
    void checkStateChanged(int productId, PriceCheckState state);
    void finished(int productId, PriceResult result);
    void retrying(int productId, int attempt, QString error);

private:
    auto startNext() -> void;
    auto fetchNow(const ProductRecord& product) -> void;
    auto samplePage(int productId, QWebEnginePage* page, int sampleNumber,
                    PriceResult previousResult, PriceResult bestResult,
                    int stableSamples) -> void;
    auto finish(int productId, QWebEnginePage* page, PriceResult result) -> void;

    QWebEngineProfile* m_profile = nullptr;
    QQueue<ProductRecord> m_queue;
    QHash<int, QPointer<QWebEnginePage>> m_pages;
    QSet<int> m_inFlight;
    QSet<int> m_queued;
    QHash<int, ProductRecord> m_products;
    QHash<int, int> m_attempts;
    bool m_paused = false;
};

} // namespace price_monitor
