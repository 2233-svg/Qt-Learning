#include "url_parser.h"
#include "browser_products.h"

#include <QCoreApplication>
#include <QUrlQuery>

#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QCoreApplication app(argc, argv);

    const auto jd = price_monitor::parseProductUrl(
        QStringLiteral("https://item.jd.com/100012345678.html?utm_source=test"));
    if (!jd.success || jd.product.platform != price_monitor::Platform::Jd ||
        jd.product.productId != QStringLiteral("100012345678"))
    {
        std::cerr << "JD URL parse failed\n";
        return 1;
    }
    if (jd.product.canonicalUrl.contains(QStringLiteral("utm_source")))
    {
        std::cerr << "Tracking parameter was not removed\n";
        return 1;
    }

    const auto sensitiveUrl = price_monitor::parseProductUrl(
        QStringLiteral("https://user:secret@item.jd.com/100012345678.html?token=secret&sku=778899#account"));
    if (!sensitiveUrl.success || sensitiveUrl.product.originalUrl != sensitiveUrl.product.canonicalUrl ||
        sensitiveUrl.product.canonicalUrl.contains(QStringLiteral("secret")) ||
        sensitiveUrl.product.canonicalUrl.contains(QStringLiteral("account")) ||
        !sensitiveUrl.product.canonicalUrl.contains(QStringLiteral("sku=778899")))
    {
        std::cerr << "Sensitive URL components were not removed before storage\n";
        return 1;
    }

    const auto jdSku = price_monitor::parseProductUrl(
        QStringLiteral("https://item.jd.com/100012345678.html?sku=778899&utm_source=test"));
    if (!jdSku.success || jdSku.product.skuId != QStringLiteral("778899") ||
        !jdSku.product.canonicalUrl.contains(QStringLiteral("sku=778899")))
    {
        std::cerr << "JD SKU was not preserved\n";
        return 1;
    }

    const auto taobao = price_monitor::parseProductUrl(
        QStringLiteral("https://item.taobao.com/item.htm?id=123456789&spm=test"));
    if (!taobao.success || taobao.product.platform != price_monitor::Platform::Taobao ||
        taobao.product.productId != QStringLiteral("123456789"))
    {
        std::cerr << "Taobao URL parse failed\n";
        return 1;
    }

    const auto douyin = price_monitor::parseProductUrl(
        QStringLiteral("https://haohuo.jinritemai.com/views/product/detail?id=987654"));
    if (!douyin.success || douyin.product.platform != price_monitor::Platform::Douyin ||
        douyin.product.productId != QStringLiteral("987654"))
    {
        std::cerr << "Douyin URL parse failed\n";
        return 1;
    }
    const auto douyinShort = price_monitor::parseProductUrl(QStringLiteral("https://v.douyin.com/AbCdEf/"));
    if (!douyinShort.success || douyinShort.product.platform != price_monitor::Platform::Douyin)
    {
        std::cerr << "Douyin short URL was not recognized\n";
        return 1;
    }
    const auto taobaoShort = price_monitor::parseProductUrl(QStringLiteral("https://m.tb.cn/h.123456"));
    if (!taobaoShort.success || taobaoShort.product.platform != price_monitor::Platform::Taobao)
    {
        std::cerr << "Taobao short URL was not recognized\n";
        return 1;
    }
    const auto douyinProduct = price_monitor::parseProductUrl(
        QStringLiteral("https://www.douyin.com/ecommerce/product/123?product_id=123&share_token=x"));
    if (!douyinProduct.success ||
        !douyinProduct.product.canonicalUrl.contains(QStringLiteral("product_id=123")) ||
        douyinProduct.product.canonicalUrl.contains(QStringLiteral("share_token")))
    {
        std::cerr << "Douyin product identifier was not preserved\n";
        return 1;
    }

    const auto pinduoduo = price_monitor::parseProductUrl(QStringLiteral(
        "https://mobile.yangkeduo.com/goods.html?goods_id=556677&sku_id=8899&goods_sign=share&refer_share_id=secret"));
    if (!pinduoduo.success || pinduoduo.product.platform != price_monitor::Platform::Pinduoduo ||
        pinduoduo.product.productId != QStringLiteral("556677") ||
        pinduoduo.product.skuId != QStringLiteral("8899") ||
        !pinduoduo.product.canonicalUrl.contains(QStringLiteral("goods_id=556677")) ||
        !pinduoduo.product.canonicalUrl.contains(QStringLiteral("sku_id=8899")) ||
        pinduoduo.product.canonicalUrl.contains(QStringLiteral("goods_sign")) ||
        pinduoduo.product.canonicalUrl.contains(QStringLiteral("refer_share_id")))
    {
        std::cerr << "Pinduoduo URL parse or sensitive query filtering failed\n";
        return 1;
    }
    const auto pinduoduoAlias = price_monitor::parseProductUrl(
        QStringLiteral("https://mobile.pinduoduo.com/goods.html?goodsId=9988&skuId=2233"));
    if (!pinduoduoAlias.success || pinduoduoAlias.product.productId != QStringLiteral("9988") ||
        pinduoduoAlias.product.skuId != QStringLiteral("2233"))
    {
        std::cerr << "Pinduoduo alternate product and SKU query names failed\n";
        return 1;
    }
    const auto pinduoduoShort = price_monitor::parseProductUrl(
        QStringLiteral("https://p.pinduoduo.com/AbCdEf"));
    if (!pinduoduoShort.success ||
        pinduoduoShort.product.platform != price_monitor::Platform::Pinduoduo)
    {
        std::cerr << "Pinduoduo short link was not recognized\n";
        return 1;
    }
    const auto pinduoduoApp = price_monitor::parseProductUrl(QStringLiteral(
        "pinduoduo://com.xunmeng.pinduoduo/goods2.html?goods_id=556677&sku_id=8899&token=tracker"));
    if (!pinduoduoApp.success || pinduoduoApp.product.productId != QStringLiteral("556677") ||
        pinduoduoApp.product.skuId != QStringLiteral("8899") ||
        pinduoduoApp.product.canonicalUrl !=
            QStringLiteral("https://mobile.yangkeduo.com/goods2.html?goods_id=556677&sku_id=8899") ||
        price_monitor::parseProductUrl(
            QStringLiteral("pinduoduo://com.xunmeng.pinduoduo/search_result.html?goods_id=556677")).success)
    {
        std::cerr << "Pinduoduo app detail URL normalization failed\n";
        return 1;
    }

    const auto unsupported = price_monitor::parseProductUrl(QStringLiteral("https://example.com/item"));
    if (unsupported.success)
    {
        std::cerr << "Unsupported URL was accepted\n";
        return 1;
    }
    const QStringList listingUrls = {
        QStringLiteral("https://cart.jd.com/"),
        QStringLiteral("https://www.jd.com/"),
        QStringLiteral("https://search.jd.com/Search?keyword=GPU"),
        QStringLiteral("https://cart.taobao.com/cart.htm?id=123"),
        QStringLiteral("https://www.taobao.com/?id=123"),
        QStringLiteral("https://www.douyin.com/?id=123"),
        QStringLiteral("https://mobile.yangkeduo.com/cart.html?goods_id=123"),
        QStringLiteral("https://mobile.yangkeduo.com/search_result.html?goods_id=123"),
        QStringLiteral("https://item.jd.com/cart.html"),
    };
    for (const QString& url : listingUrls)
    {
        if (price_monitor::parseProductUrl(url).success)
        {
            std::cerr << "A cart, homepage or search URL was accepted as a product\n";
            return 1;
        }
    }
    const auto mobileJd = price_monitor::parseProductUrl(
        QStringLiteral("https://item.m.jd.com/product/100012345678.html"));
    const auto douyinPath = price_monitor::parseProductUrl(
        QStringLiteral("https://www.douyin.com/ecommerce/product/123456"));
    if (!mobileJd.success || mobileJd.product.productId != QStringLiteral("100012345678") ||
        !douyinPath.success || douyinPath.product.productId != QStringLiteral("123456"))
    {
        std::cerr << "Mobile or path-based product URL was rejected\n";
        return 1;
    }
    const auto jdSearch = price_monitor::productSearchUrl(
        price_monitor::Platform::Jd, QStringLiteral("RTX 5060"));
    const auto taobaoSearch = price_monitor::productSearchUrl(
        price_monitor::Platform::Taobao, QStringLiteral("RTX 5060"));
    const auto douyinSearch = price_monitor::productSearchUrl(
        price_monitor::Platform::Douyin, QStringLiteral("RTX 5060"));
    const auto pinduoduoSearch = price_monitor::productSearchUrl(
        price_monitor::Platform::Pinduoduo, QStringLiteral("RTX 5060"));
    if (!jdSearch.isValid() || QUrlQuery(jdSearch).queryItemValue(QStringLiteral("keyword")) !=
                                    QStringLiteral("RTX 5060") ||
        !taobaoSearch.isValid() || QUrlQuery(taobaoSearch).queryItemValue(QStringLiteral("q")) !=
                                       QStringLiteral("RTX 5060") ||
        douyinSearch.isValid() ||
        !pinduoduoSearch.isValid() ||
        QUrlQuery(pinduoduoSearch).queryItemValue(QStringLiteral("search_key")) !=
            QStringLiteral("RTX 5060") ||
        price_monitor::productSearchUrl(price_monitor::Platform::Jd, {}).isValid() ||
        price_monitor::productSearchUrl(price_monitor::Platform::Unknown,
                                        QStringLiteral("RTX 5060")).isValid())
    {
        std::cerr << "Platform product search URLs were not constructed correctly\n";
        return 1;
    }
    return 0;
}
