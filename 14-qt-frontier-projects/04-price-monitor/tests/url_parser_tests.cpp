#include "url_parser.h"

#include <QCoreApplication>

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

    const auto unsupported = price_monitor::parseProductUrl(QStringLiteral("https://example.com/item"));
    if (unsupported.success)
    {
        std::cerr << "Unsupported URL was accepted\n";
        return 1;
    }
    return 0;
}
