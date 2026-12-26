#include "price_parser.h"

#include <QCoreApplication>

#include <cmath>
#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QCoreApplication app(argc, argv);
    const QByteArray body = R"(<html><head><title>Sample item</title>
        <meta itemprop="price" content="1299.50"></head><body></body></html>)";
    const auto parsed = price_monitor::parsePagePrice(body);
    if (!parsed.success || std::abs(parsed.price - 1299.50) > 0.001 ||
        parsed.title != QStringLiteral("Sample item") ||
        parsed.confidence != price_monitor::PriceConfidence::High)
    {
        std::cerr << "Public page price parse failed\n";
        return 1;
    }

    price_monitor::PricePageSnapshot renderedPage;
    renderedPage.title = QStringLiteral("Graphics card");
    renderedPage.html = R"(<script type="application/ld+json">{"@type":"Product","name":"Graphics card","offers":{"@type":"Offer","price":"5299.00","priceCurrency":"CNY"}}</script>)";
    renderedPage.visibleText = QStringLiteral("原价 ¥6999\n活动价 ¥5299\n优惠券 100元");
    renderedPage.candidates = {
        {QStringLiteral("¥6999"), QStringLiteral("price-original"), true, false},
        {QStringLiteral("¥5299"), QStringLiteral("price-current 活动价"), false, false},
    };
    const auto rendered = price_monitor::parsePagePrice(renderedPage);
    if (!rendered.success || std::abs(rendered.price - 5299.0) > 0.001 ||
        std::abs(rendered.coupon - 100.0) > 0.001 ||
        rendered.confidence != price_monitor::PriceConfidence::Medium ||
        rendered.title != QStringLiteral("Graphics card"))
    {
        std::cerr << "Rendered sale-price selection failed\n";
        return 1;
    }

    price_monitor::PricePageSnapshot accountPrice;
    accountPrice.visibleText = QStringLiteral("到手价 ¥4999\n优惠券 100元");
    const auto parsedAccountPrice = price_monitor::parsePagePrice(accountPrice);
    if (!parsedAccountPrice.success || std::abs(parsedAccountPrice.price - 4999.0) > 0.001 ||
        parsedAccountPrice.coupon != 0.0 ||
        !parsedAccountPrice.source.contains(QStringLiteral("到手价")))
    {
        std::cerr << "Page-reported final price was reduced by the coupon twice\n";
        return 1;
    }

    const auto structured = price_monitor::parsePagePrice(renderedPage.html);
    if (!structured.success || std::abs(structured.price - 5299.0) > 0.001 ||
        structured.confidence != price_monitor::PriceConfidence::High)
    {
        std::cerr << "Product JSON-LD price parse failed. success=" << structured.success
                  << " price=" << structured.price
                  << " source=" << structured.source.toStdString()
                  << " error=" << structured.error.toStdString() << '\n';
        return 1;
    }

    price_monitor::PricePageSnapshot unlabelledPage;
    unlabelledPage.visibleText = QStringLiteral("商品说明 ¥1999");
    const auto unlabelled = price_monitor::parsePagePrice(unlabelledPage);
    if (!unlabelled.success || unlabelled.confidence != price_monitor::PriceConfidence::Low)
    {
        std::cerr << "Unlabelled visible price should be low-confidence\n";
        return 1;
    }
    for (const auto platform : {price_monitor::Platform::Taobao, price_monitor::Platform::Pinduoduo,
                                price_monitor::Platform::Jd})
    {
        unlabelledPage.platform = platform;
        unlabelledPage.visibleText = QStringLiteral("推荐商品 到手价 ¥99.00");
        unlabelledPage.candidates = {{QStringLiteral("¥199–299"), QStringLiteral("详情商品价")}};
        if (price_monitor::parsePagePrice(unlabelledPage).success)
        {
            std::cerr << "A detail-only platform accepted a price range or a recommendation\n";
            return 1;
        }
    }

    price_monitor::PricePageSnapshot oldPriceOnly;
    oldPriceOnly.candidates = {
        {QStringLiteral("¥7999"), QStringLiteral("原价 price-original"), true, false},
    };
    oldPriceOnly.visibleText = QStringLiteral("商品暂时无报价");
    if (price_monitor::parsePagePrice(oldPriceOnly).success)
    {
        std::cerr << "Struck-through list price should not be accepted\n";
        return 1;
    }

    const auto blocked = price_monitor::parsePagePrice(QByteArray("<html>安全验证 captcha</html>"));
    if (blocked.success || !blocked.error.contains(QStringLiteral("验证")))
    {
        std::cerr << "Verification page was not reported\n";
        return 1;
    }
    return 0;
}
