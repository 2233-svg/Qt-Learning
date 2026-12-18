#include "price_fetcher.h"

#include "price_parser.h"

#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QTimer>
#include <QWebEnginePage>
#include <QWebEngineProfile>
#include <QUrl>

#include <utility>

namespace price_monitor
{

PriceFetcher::PriceFetcher(QWebEngineProfile* profile, QObject* parent)
    : QObject(parent), m_profile(profile)
{
}

auto PriceFetcher::fetch(const ProductRecord& product) -> void
{
    if (product.id <= 0 || m_inFlight.contains(product.id) || m_queued.contains(product.id))
        return;

    m_products.insert(product.id, product);
    if (!m_attempts.contains(product.id))
        m_attempts.insert(product.id, 0);
    m_queue.enqueue(product);
    m_queued.insert(product.id);
    startNext();
}

auto PriceFetcher::setPaused(bool paused) -> void
{
    m_paused = paused;
    if (!m_paused)
        startNext();
}

auto PriceFetcher::cancelProduct(int productId) -> void
{
    m_products.remove(productId);
    m_attempts.remove(productId);
    m_queued.remove(productId);
    QQueue<ProductRecord> remaining;
    while (!m_queue.isEmpty())
    {
        const ProductRecord queued = m_queue.dequeue();
        if (queued.id != productId)
            remaining.enqueue(queued);
    }
    m_queue = std::move(remaining);

    const QPointer<QWebEnginePage> page = m_pages.take(productId);
    m_inFlight.remove(productId);
    if (page)
    {
        page->triggerAction(QWebEnginePage::Stop);
        page->deleteLater();
        QTimer::singleShot(0, this, [this] { startNext(); });
    }
}

auto PriceFetcher::startNext() -> void
{
    if (m_paused || !m_pages.isEmpty() || m_queue.isEmpty())
        return;

    const ProductRecord product = m_queue.dequeue();
    m_queued.remove(product.id);
    fetchNow(product);
}

auto PriceFetcher::fetchNow(const ProductRecord& product) -> void
{
    const QUrl url(product.canonicalUrl);
    if (!url.isValid())
    {
        m_attempts.remove(product.id);
        m_products.remove(product.id);
        PriceResult result;
        result.checkedAt = QDateTime::currentDateTime();
        result.error = QStringLiteral("标准链接无效");
        emit finished(product.id, result);
        QTimer::singleShot(500, this, [this] { startNext(); });
        return;
    }

    auto* page = new QWebEnginePage(m_profile, this);
    m_pages.insert(product.id, page);
    m_inFlight.insert(product.id);
    connect(page, &QWebEnginePage::loadFinished, this,
            [this, page, productId = product.id](bool loaded)
            {
                if (!loaded)
                {
                    PriceResult result;
                    result.checkedAt = QDateTime::currentDateTime();
                    result.error = QStringLiteral("页面加载失败，或平台要求重新登录");
                    finish(productId, page, std::move(result));
                    return;
                }

                QTimer::singleShot(1200, page, [this, page, productId]
                {
                    samplePage(productId, page, 0, {}, {}, 0);
                });
            });
    QTimer::singleShot(45000, page,
                       [this, page, productId = product.id]
                       {
                           if (m_pages.value(productId) != page)
                               return;
                           page->triggerAction(QWebEnginePage::Stop);
                           PriceResult result;
                           result.checkedAt = QDateTime::currentDateTime();
                           result.error = QStringLiteral("页面加载超时，已跳过此链接");
                           finish(productId, page, std::move(result));
                       });
    page->load(url);
}

auto PriceFetcher::samplePage(int productId, QWebEnginePage* page, int sampleNumber,
                              PriceResult previousResult, PriceResult bestResult,
                              int stableSamples) -> void
{
    if (m_pages.value(productId) != page)
        return;

    const QString snapshotScript = QStringLiteral(
        "(()=>{const visible=e=>e.getClientRects().length>0;"
        "const metadata=Array.from(document.querySelectorAll("
        "'script[type=\"application/ld+json\"],meta[itemprop=price],"
        "meta[property=\"product:price:amount\"],meta[property=\"og:title\"],title'))"
        ".slice(0,40).map(e=>e.outerHTML||'').join('');"
        "const candidates=Array.from(document.querySelectorAll("
        "'[itemprop=price],[data-price],[class*=price],[id*=price]'))"
        ".filter(visible).slice(0,80).map(e=>{const s=getComputedStyle(e);"
        "return {value:(e.getAttribute('content')||e.getAttribute('data-price')||"
        "e.innerText||e.textContent||'').slice(0,320),context:((e.tagName||'')+' '+"
        "(typeof e.className==='string'?e.className:'')+' '+(e.id||'')+' '+"
        "(e.getAttribute('aria-label')||'')),struckThrough:"
        "s.textDecorationLine.includes('line-through')||!!e.closest('del,s,strike'),"
        "machineReadable:e.hasAttribute('itemprop')||e.hasAttribute('data-price')}});"
        "return JSON.stringify({title:document.title||'',html:metadata,"
        "text:document.body?document.body.innerText.slice(0,60000):'',candidates})})()");

    page->runJavaScript(snapshotScript,
                        [this, page, productId, sampleNumber,
                         previousResult = std::move(previousResult),
                         bestResult = std::move(bestResult), stableSamples](const QVariant& value)
    {
        if (m_pages.value(productId) != page)
            return;

        const QJsonDocument document = QJsonDocument::fromJson(value.toString().toUtf8());
        const QJsonObject object = document.object();
        PricePageSnapshot snapshot;
        snapshot.title = object.value(QStringLiteral("title")).toString();
        snapshot.html = object.value(QStringLiteral("html")).toString().toUtf8();
        snapshot.visibleText = object.value(QStringLiteral("text")).toString();
        const QJsonArray candidates = object.value(QStringLiteral("candidates")).toArray();
        for (const QJsonValue& entry : candidates)
        {
            const QJsonObject candidate = entry.toObject();
            snapshot.candidates.append(
                {candidate.value(QStringLiteral("value")).toString(),
                 candidate.value(QStringLiteral("context")).toString(),
                 candidate.value(QStringLiteral("struckThrough")).toBool(),
                 candidate.value(QStringLiteral("machineReadable")).toBool()});
        }

        PriceResult result = parsePagePrice(snapshot);
        PriceResult updatedBest = bestResult;
        if (result.success &&
            (result.confidence >= PriceConfidence::Medium || !updatedBest.success))
        {
            updatedBest = result;
        }

        const bool hasStableReading =
            result.success && previousResult.success &&
            result.confidence >= PriceConfidence::Medium &&
            previousResult.confidence >= PriceConfidence::Medium &&
            qAbs(result.price - previousResult.price) < 0.005 &&
            qAbs(result.coupon - previousResult.coupon) < 0.005;
        const int nextStableSamples = hasStableReading ? stableSamples + 1 : 0;
        const bool stableAccountPrice = sampleNumber >= 3 && nextStableSamples >= 2 &&
                                        updatedBest.confidence >= PriceConfidence::Medium;
        constexpr int maximumSamples = 7;
        if (stableAccountPrice || sampleNumber >= maximumSamples)
        {
            PriceResult finalResult = updatedBest.success ? updatedBest : result;
            finish(productId, page, std::move(finalResult));
            return;
        }

        QTimer::singleShot(900, page,
                           [this, page, productId, sampleNumber, result = std::move(result),
                            updatedBest = std::move(updatedBest), nextStableSamples]() mutable
                           {
                               samplePage(productId, page, sampleNumber + 1,
                                          std::move(result), std::move(updatedBest),
                                          nextStableSamples);
                           });
    });
}

auto PriceFetcher::cancelAll() -> void
{
    const auto pages = m_pages.values();
    m_pages.clear();
    m_inFlight.clear();
    m_queue.clear();
    m_queued.clear();
    m_products.clear();
    m_attempts.clear();
    for (const QPointer<QWebEnginePage>& page : pages)
    {
        if (page)
        {
            page->triggerAction(QWebEnginePage::Stop);
            page->deleteLater();
        }
    }
}

auto PriceFetcher::finish(int productId, QWebEnginePage* page, PriceResult result) -> void
{
    if (m_pages.value(productId) != page)
        return;

    m_pages.remove(productId);
    m_inFlight.remove(productId);
    page->deleteLater();
    constexpr int maximumRetries = 2;
    int& attempts = m_attempts[productId];
    if (!result.success && attempts < maximumRetries && m_products.contains(productId))
    {
        ++attempts;
        const ProductRecord product = m_products.value(productId);
        m_queue.enqueue(product);
        m_queued.insert(productId);
        emit retrying(productId, attempts, result.error);
        const int delayMs = attempts == 1 ? 2500 : 7000;
        QTimer::singleShot(delayMs, this, [this] { startNext(); });
        return;
    }
    m_attempts.remove(productId);
    m_products.remove(productId);
    emit finished(productId, result);
    QTimer::singleShot(1200, this, [this] { startNext(); });
}

} // namespace price_monitor
