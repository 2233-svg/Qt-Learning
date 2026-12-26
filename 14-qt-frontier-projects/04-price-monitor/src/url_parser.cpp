#include "url_parser.h"

#include <QRegularExpression>
#include <QUrl>
#include <QUrlQuery>

namespace price_monitor
{
namespace
{

auto isHost(const QString& host, const QString& suffix) -> bool
{
    return host == suffix || host.endsWith(QStringLiteral(".") + suffix);
}

auto platformForHost(const QString& host) -> Platform
{
    if (isHost(host, QStringLiteral("jd.com")) || isHost(host, QStringLiteral("jd.cn")) ||
        host == QStringLiteral("3.cn"))
    {
        return Platform::Jd;
    }
    if (isHost(host, QStringLiteral("taobao.com")) || isHost(host, QStringLiteral("tmall.com")) ||
        isHost(host, QStringLiteral("tb.cn")))
    {
        return Platform::Taobao;
    }
    if (isHost(host, QStringLiteral("douyin.com")) ||
        isHost(host, QStringLiteral("jinritemai.com")))
    {
        return Platform::Douyin;
    }
    if (isHost(host, QStringLiteral("pinduoduo.com")) ||
        isHost(host, QStringLiteral("yangkeduo.com")))
    {
        return Platform::Pinduoduo;
    }
    return Platform::Unknown;
}

auto canonicalUrl(const QUrl& url, Platform platform) -> QString
{
    QUrl result = url;
    result.setUserInfo(QString{});
    result.setFragment(QString{});
    QUrlQuery query(result);
    const auto items = query.queryItems(QUrl::FullyDecoded);
    query.clear();
    for (const auto& item : items)
    {
        const QString key = item.first;
        const bool keep = (platform == Platform::Taobao &&
                           (key == QStringLiteral("id") || key == QStringLiteral("skuId") ||
                            key == QStringLiteral("sku"))) ||
                          (platform == Platform::Jd &&
                           (key == QStringLiteral("sku") || key == QStringLiteral("skuId"))) ||
                          (platform == Platform::Douyin &&
                           (key == QStringLiteral("product_id") || key == QStringLiteral("id") ||
                            key == QStringLiteral("sku_id") || key == QStringLiteral("skuId")));
        const bool keepPinduoduoIdentifier =
            platform == Platform::Pinduoduo &&
            (key == QStringLiteral("goods_id") || key == QStringLiteral("goodsId") ||
             key == QStringLiteral("sku_id") || key == QStringLiteral("skuId"));
        if (keep || keepPinduoduoIdentifier)
        {
            query.addQueryItem(item.first, item.second);
        }
    }
    result.setQuery(query);
    return result.toString(QUrl::FullyEncoded);
}

} // namespace

auto parseProductUrl(const QString& text) -> UrlParseResult
{
    const QString trimmed = text.trimmed();
    if (trimmed.isEmpty())
    {
        return {false, {}, QStringLiteral("请输入商品链接")};
    }

    QUrl url = QUrl::fromUserInput(trimmed);
    if (url.scheme() == QLatin1String("pinduoduo"))
    {
        static const QRegularExpression goodsPath(QStringLiteral("^/goods[0-9]*\\.html$"));
        const QString path = url.host() == QLatin1String("com.xunmeng.pinduoduo")
                                 ? url.path() : QStringLiteral("/") + url.host() + url.path();
        if (!goodsPath.match(path).hasMatch())
            return {false, {}, QStringLiteral("请使用拼多多商品详情链接")};
        const QUrlQuery query(url);
        url = QUrl(QStringLiteral("https://mobile.yangkeduo.com"));
        url.setPath(path);
        url.setQuery(query);
    }
    if (!url.isValid() || (url.scheme() != QLatin1String("http") &&
                           url.scheme() != QLatin1String("https")))
    {
        return {false, {}, QStringLiteral("链接必须使用 http 或 https")};
    }

    const QString host = url.host().toLower();
    const Platform platform = platformForHost(host);
    if (platform == Platform::Unknown)
    {
        return {false, {}, QStringLiteral("暂不支持这个链接的平台")};
    }

    ProductRecord product;
    product.canonicalUrl = canonicalUrl(url, platform);
    product.originalUrl = product.canonicalUrl;
    product.platform = platform;

    if (platform == Platform::Jd)
    {
        const auto match = QRegularExpression(QStringLiteral("^/(?:product/)?([0-9]+)\\.html$"))
                               .match(url.path());
        product.productId = match.captured(1);
        const QUrlQuery query(url);
        product.skuId = query.queryItemValue(QStringLiteral("sku"));
        if (product.skuId.isEmpty())
            product.skuId = query.queryItemValue(QStringLiteral("skuId"));
    }
    else if (platform == Platform::Taobao)
    {
        if (url.path().endsWith(QStringLiteral("/item.htm")) ||
            url.path().endsWith(QStringLiteral("/detail.htm")))
            product.productId = QUrlQuery(url).queryItemValue(QStringLiteral("id"));
        const QUrlQuery query(url);
        product.skuId = query.queryItemValue(QStringLiteral("skuId"));
        if (product.skuId.isEmpty())
            product.skuId = query.queryItemValue(QStringLiteral("sku"));
    }
    else if (platform == Platform::Douyin)
    {
        const QUrlQuery query(url);
        if (url.path().contains(QStringLiteral("/product/")))
        {
            product.productId = query.queryItemValue(QStringLiteral("product_id"));
            if (product.productId.isEmpty())
                product.productId = query.queryItemValue(QStringLiteral("id"));
        }
        if (product.productId.isEmpty())
        {
            product.productId = QRegularExpression(QStringLiteral("/ecommerce/product/([0-9]+)"))
                                    .match(url.path()).captured(1);
        }
        product.skuId = query.queryItemValue(QStringLiteral("sku_id"));
        if (product.skuId.isEmpty())
            product.skuId = query.queryItemValue(QStringLiteral("skuId"));
    }
    else if (platform == Platform::Pinduoduo)
    {
        const QUrlQuery query(url);
        if (QRegularExpression(QStringLiteral("/goods[0-9]*\\.html$")).match(url.path()).hasMatch())
        {
            product.productId = query.queryItemValue(QStringLiteral("goods_id"));
            if (product.productId.isEmpty())
                product.productId = query.queryItemValue(QStringLiteral("goodsId"));
        }
        product.skuId = query.queryItemValue(QStringLiteral("sku_id"));
        if (product.skuId.isEmpty())
            product.skuId = query.queryItemValue(QStringLiteral("skuId"));
    }

    const QString path = url.path().toLower();
    const bool listingPage = host.startsWith(QStringLiteral("cart.")) ||
                             host.startsWith(QStringLiteral("search.")) ||
                             path.contains(QStringLiteral("cart")) ||
                             path.contains(QStringLiteral("search"));
    const bool shortLink = !listingPage && path != QStringLiteral("/") && !path.isEmpty() &&
                           (host == QStringLiteral("3.cn") || host == QStringLiteral("u.jd.com") ||
                            host == QStringLiteral("m.tb.cn") || host == QStringLiteral("v.douyin.com") ||
                            host == QStringLiteral("p.pinduoduo.com"));
    const bool hasProductId = QRegularExpression(QStringLiteral("^[0-9]+$"))
                                  .match(product.productId).hasMatch();
    if (listingPage || (!hasProductId && !shortLink))
        return {false, {}, QStringLiteral("请使用具体商品的详情链接，或在购物车/搜索页使用批量选品")};

    return {true, product, {}};
}

} // namespace price_monitor
