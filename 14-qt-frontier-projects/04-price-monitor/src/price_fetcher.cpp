#include "price_fetcher.h"

#include "price_parser.h"
#include "url_parser.h"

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

auto PriceFetcher::fetch(const ProductRecord& product) -> bool
{
    if (product.id <= 0 || m_inFlight.contains(product.id) || m_queued.contains(product.id))
        return false;

    m_products.insert(product.id, product);
    if (!m_attempts.contains(product.id))
        m_attempts.insert(product.id, 0);
    m_queue.enqueue(product);
    m_queued.insert(product.id);
    emit checkStateChanged(product.id, PriceCheckState::Queued);
    startNext();
    return true;
}

auto PriceFetcher::setPaused(bool paused) -> void
{
    if (m_paused == paused)
        return;

    m_paused = paused;
    if (!m_paused)
    {
        startNext();
        return;
    }

    // Release active hidden pages while the account browser is in use. Keep the
    // interrupted products queued without treating this as a failed attempt.
    const auto pages = m_pages;
    m_pages.clear();
    m_inFlight.clear();
    for (auto it = pages.cbegin(); it != pages.cend(); ++it)
    {
        if (m_products.contains(it.key()) && !m_queued.contains(it.key()))
        {
            m_queue.prepend(m_products.value(it.key()));
            m_queued.insert(it.key());
            emit checkStateChanged(it.key(), PriceCheckState::Queued);
        }
        if (it.value())
        {
            it.value()->triggerAction(QWebEnginePage::Stop);
            // The caller immediately enters the account dialog's nested event
            // loop; deleteLater() would retain this page until that dialog closes.
            delete it.value().data();
        }
    }
}

auto PriceFetcher::cancelProduct(int productId) -> void
{
    const bool hadCheck = m_products.remove(productId);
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
    if (hadCheck)
        emit checkStateChanged(productId, PriceCheckState::Idle);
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
        emit checkStateChanged(product.id, PriceCheckState::Idle);
        emit finished(product.id, result);
        QTimer::singleShot(500, this, [this] { startNext(); });
        return;
    }

    auto* page = new QWebEnginePage(m_profile, this);
    m_pages.insert(product.id, page);
    m_inFlight.insert(product.id);
    emit checkStateChanged(product.id, PriceCheckState::Running);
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

    ProductRecord product = m_products.value(productId);
    const bool detailOnly = requiresDetailPrice(product.platform);
    const QUrl sampledUrl = page->url();
    const auto detail = parseProductUrl(sampledUrl.toString());
    const bool expectedDetail = detail.success && detail.product.platform == product.platform &&
                                !detail.product.productId.isEmpty() &&
                                (product.productId.isEmpty() || detail.product.productId == product.productId) &&
                                (product.skuId.isEmpty() || detail.product.skuId == product.skuId);
    if (expectedDetail && product.productId.isEmpty())
        product.productId = detail.product.productId;
    const QString snapshotScript = detailOnly ? detailPriceScript(product) : QStringLiteral(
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
                        [this, page, productId, sampleNumber, platform = product.platform,
                         detailOnly, expectedDetail, sampledUrl,
                         previousResult = std::move(previousResult),
                         bestResult = std::move(bestResult), stableSamples](const QVariant& value)
    {
        if (m_pages.value(productId) != page)
            return;

        const QJsonDocument document = QJsonDocument::fromJson(value.toString().toUtf8());
        const QJsonObject object = document.object();
        PricePageSnapshot snapshot = priceSnapshotFromJson(object, platform);
        if (detailOnly && snapshot.accessIssue.isEmpty() && (!expectedDetail || page->url() != sampledUrl))
            snapshot.accessIssue = QStringLiteral("different-page");

        PriceResult result = parsePagePrice(snapshot);
        if (detailOnly && !snapshot.accessIssue.isEmpty())
        {
            // An earlier preview price from this load cannot override a subsequent login or redirect.
            if (snapshot.accessIssue != QLatin1String("different-page") || page->url() == sampledUrl)
            {
                finish(productId, page, std::move(result));
                return;
            }
        }
        PriceResult updatedBest = snapshot.accessIssue.isEmpty() ? bestResult : PriceResult{};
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
    const auto productIds = m_products.keys();
    m_pages.clear();
    m_inFlight.clear();
    m_queue.clear();
    m_queued.clear();
    m_products.clear();
    m_attempts.clear();
    for (int productId : productIds)
        emit checkStateChanged(productId, PriceCheckState::Idle);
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
        emit checkStateChanged(productId, PriceCheckState::Retrying);
        emit retrying(productId, attempts, result.error);
        const int delayMs = attempts == 1 ? 2500 : 7000;
        QTimer::singleShot(delayMs, this, [this] { startNext(); });
        return;
    }
    m_attempts.remove(productId);
    m_products.remove(productId);
    emit checkStateChanged(productId, PriceCheckState::Idle);
    emit finished(productId, result);
    QTimer::singleShot(1200, this, [this] { startNext(); });
}

} // namespace price_monitor
