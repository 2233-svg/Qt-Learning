#include "browser_products.h"

#include "url_parser.h"

#include <QJsonObject>
#include <QHash>
#include <QRegularExpression>
#include <QUrlQuery>

#include <utility>

namespace price_monitor
{
namespace
{

auto isJdListing(const QUrl& pageUrl) -> bool
{
    return pageUrl.host() == QLatin1String("search.jd.com") ||
           pageUrl.host() == QLatin1String("cart.jd.com");
}

auto isPinduoduoPage(const QUrl& pageUrl) -> bool
{
    const QString host = pageUrl.host();
    return host == QLatin1String("yangkeduo.com") || host.endsWith(QLatin1String(".yangkeduo.com")) ||
           host == QLatin1String("pinduoduo.com") || host.endsWith(QLatin1String(".pinduoduo.com"));
}

auto parseBrowserLink(const QString& rawUrl, const QUrl& pageUrl) -> UrlParseResult
{
    if (rawUrl.isEmpty())
        return {};
    const QUrl url = pageUrl.resolved(QUrl(rawUrl));
    if (isPinduoduoPage(pageUrl) && url.scheme() == QLatin1String("pinduoduo"))
        return parseProductUrl(rawUrl);
    if (url.scheme() != QLatin1String("https") && url.scheme() != QLatin1String("http"))
        return {};

    const auto product = parseProductUrl(url.toString());
    if (product.success && !product.product.productId.isEmpty())
        return product;
    if (!isJdListing(pageUrl) ||
        (url.host() != QLatin1String("ccc-x.jd.com") && url.host() != QLatin1String("click.jd.com") &&
         url.host() != QLatin1String("union-click.jd.com")))
        return {};

    // Read explicit destinations already in the page without visiting tracking links.
    const QUrlQuery query(url);
    for (const QString& key : {QStringLiteral("url"), QStringLiteral("targetUrl"),
                               QStringLiteral("redirectUrl"), QStringLiteral("to")})
    {
        const QUrl destination = url.resolved(QUrl(query.queryItemValue(key, QUrl::FullyDecoded)));
        if ((destination.scheme() != QLatin1String("https") && destination.scheme() != QLatin1String("http")) ||
            (destination.host() != QLatin1String("item.jd.com") &&
             destination.host() != QLatin1String("item.m.jd.com")))
            continue;
        const auto parsed = parseProductUrl(destination.toString());
        if (parsed.success && !parsed.product.productId.isEmpty())
            return parsed;
    }
    return {};
}

} // namespace

auto productLinksScript() -> QString
{
    return QString::fromUtf8(R"JS(
        (() => {
            const links = [];
            const linkAttributes = ['data-href', 'data-url', 'data-item-url', 'data-sku-url', 'data-link-url',
                'data-link', 'data-target-url'];
            const skuAttributes = ['data-sku', 'data-sku-id', 'data-skuid', 'sku-id',
                'data-ware-id', 'data-wareid'];
            const selectorFor = attributes => attributes.map(name => '[' + name + ']').join(',');
            const skuSelector = selectorFor(skuAttributes) + ',[id^="sku_"]';
            const page = new URL(document.baseURI);
            const isPinduoduo = /(^|\.)(yangkeduo|pinduoduo)\.com$/.test(page.hostname);
            const goodsAttributes = isPinduoduo ? ['data-goods-id', 'data-goodsid', 'goods-id', 'goods_id'] : [];
            const goodsSelector = goodsAttributes.length ? ',' + selectorFor(goodsAttributes) : '';
            const cardSelector = skuSelector + ',li,[data-item-id],[data-product-id]' + goodsSelector;
            const titleSelector = '.p-name,[itemprop=name],[class*=goodsName],[class*=goodsTitle],'
                + '[class*=goods-name],[class*=title],[class*=name]';
            const attributes = (element, names) => names.map(name => element.getAttribute(name) || '');
            const isSku = value => /^[1-9][0-9]{4,19}$/.test(value);
            const selector = 'a[href],' + selectorFor(linkAttributes) + ',' + skuSelector + goodsSelector;
            for (const element of document.querySelectorAll(selector)) {
                if (!element.getClientRects().length) continue;
                const card = element.closest(cardSelector) || element;
                const sku = [...attributes(element, skuAttributes), element.id.match(/^sku_([0-9]+)$/)?.[1] || '']
                    .find(isSku) || '';
                const goodsId = attributes(element, goodsAttributes).find(isSku) || '';
                const urls = [element.getAttribute('href'), ...attributes(element, linkAttributes)]
                    .filter(Boolean).map(url => url.trim().slice(0, 4096));
                if (!sku && !goodsId && !urls.length) continue;
                const title = [element.getAttribute('title'), element.getAttribute('data-title'),
                    element.getAttribute('aria-label'),
                    element.querySelector('img')?.getAttribute('alt'),
                    element.matches('a') ? element.innerText : '',
                    card.querySelector(titleSelector)?.textContent, goodsId ? element.innerText : '']
                    .map(value => (value || '').trim()).find(Boolean) || '';
                links.push({urls, sku, goodsId, title: title.slice(0, 240)});
                if (links.length >= 2000) break;
            }

            // Pinduoduo can render cards with JS click handlers and no links in the DOM.
            // Read the products supplied with the current page, without fetching another endpoint.
            const store = isPinduoduo ? window.rawData?.stores?.store : null;
            if (store) {
                const listing = page.pathname.toLowerCase();
                const roots = listing.startsWith('/search')
                    ? [store.searchResultProps, store.searchResult, store.searchService, store.goodsList, store.mainListProps?.goodsList]
                    : listing.startsWith('/cart')
                        ? [store.cartProps, store.cartList, store.cartService]
                        : [store.mainListProps?.goodsList];
                const pending = roots.filter(Boolean).reverse();
                const visited = new WeakSet();
                for (let scanned = 0; pending.length && scanned < 6000 && links.length < 2200; ++scanned) {
                    const node = pending.pop();
                    if (typeof node !== 'object' || !node || visited.has(node)) continue;
                    visited.add(node);
                    const goodsId = String(node.goods_id ?? node.goodsId ?? '');
                    const title = node.goods_name ?? node.goodsName ?? node.short_name;
                    if (isSku(goodsId) && typeof title === 'string' && title.trim()) {
                        const url = node.link_url ?? node.linkUrl ?? node.goods_url ?? node.goodsUrl;
                        links.push({urls: typeof url === 'string' ? [url.slice(0, 4096)] : [],
                            goodsId, title: title.trim().slice(0, 240)});
                        continue;
                    }
                    const children = Object.values(node);
                    for (let i = Math.min(children.length, 1000) - 1; i >= 0; --i) {
                        const child = children[i];
                        if (child && typeof child === 'object') pending.push(child);
                    }
                }
            }
            return JSON.stringify(links);
        })()
    )JS");
}

auto productsFromLinks(const QJsonArray& links, const QUrl& pageUrl) -> QVector<ProductRecord>
{
    QVector<ProductRecord> products;
    QHash<QString, qsizetype> productRows;
    static const QRegularExpression validCardId(QStringLiteral("^[1-9][0-9]{4,19}$"));
    const bool jdListing = isJdListing(pageUrl);
    const bool pinduoduoPage = isPinduoduoPage(pageUrl);
    for (const QJsonValue& value : links)
    {
        const QJsonObject link = value.toObject();
        UrlParseResult parsed;
        const QString goodsId = pinduoduoPage ? link.value(QStringLiteral("goodsId")).toString() : QString{};
        for (const QJsonValue& url : link.value(QStringLiteral("urls")).toArray())
        {
            const auto candidate = parseBrowserLink(url.toString(), pageUrl);
            if (candidate.success &&
                (goodsId.isEmpty() || (candidate.product.platform == Platform::Pinduoduo &&
                                       candidate.product.productId == goodsId)))
            {
                parsed = candidate;
                break;
            }
        }
        const QString sku = link.value(QStringLiteral("sku")).toString();
        if (!parsed.success && jdListing && validCardId.match(sku).hasMatch())
            parsed = parseProductUrl(QStringLiteral("https://item.jd.com/%1.html").arg(sku));
        if (!parsed.success && pinduoduoPage && validCardId.match(goodsId).hasMatch())
            parsed = parseProductUrl(QStringLiteral("https://mobile.yangkeduo.com/goods.html?goods_id=%1").arg(goodsId));
        if (!parsed.success || parsed.product.productId.isEmpty())
            continue;

        const QString title = link.value(QStringLiteral("title")).toString().simplified();
        const ProductRecord& productIdentity = parsed.product;
        QString key = productIdentity.canonicalUrl;
        if ((jdListing && productIdentity.platform == Platform::Jd) ||
            (pinduoduoPage && productIdentity.platform == Platform::Pinduoduo))
            key = QStringLiteral("%1:%2:%3").arg(static_cast<int>(productIdentity.platform))
                      .arg(productIdentity.productId, productIdentity.skuId);
        const auto existing = productRows.constFind(key);
        if (existing != productRows.cend())
        {
            ProductRecord& product = products[existing.value()];
            if (!title.isEmpty() && product.title.isEmpty())
                product.title = title;
            continue;
        }

        ProductRecord product = parsed.product;
        product.title = title;
        productRows.insert(key, products.size());
        products.append(std::move(product));
        if (products.size() >= 100)
            break;
    }
    for (ProductRecord& product : products)
    {
        if (product.title.isEmpty())
            product.title = QStringLiteral("%1商品 %2").arg(platformName(product.platform), product.productId);
    }
    return products;
}

auto productSearchUrl(Platform platform, const QString& keyword) -> QUrl
{
    const QString queryText = keyword.simplified();
    if (queryText.isEmpty())
        return {};

    QUrl url;
    QUrlQuery query;
    switch (platform)
    {
    case Platform::Jd:
        url = QUrl(QStringLiteral("https://search.jd.com/Search"));
        query.addQueryItem(QStringLiteral("keyword"), queryText);
        break;
    case Platform::Taobao:
        url = QUrl(QStringLiteral("https://s.taobao.com/search"));
        query.addQueryItem(QStringLiteral("q"), queryText);
        break;
    case Platform::Pinduoduo:
        url = QUrl(QStringLiteral("https://mobile.yangkeduo.com/search_result.html"));
        query.addQueryItem(QStringLiteral("search_key"), queryText);
        break;
    case Platform::Unknown:
    case Platform::Douyin:
        return {};
    }
    if (!query.isEmpty())
        url.setQuery(query);
    return url;
}

} // namespace price_monitor
