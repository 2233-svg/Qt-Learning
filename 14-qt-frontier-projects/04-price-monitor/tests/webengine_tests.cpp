#include "price_fetcher.h"
#include "browser_products.h"
#include "price_parser.h"

#include <QApplication>
#include <QEventLoop>
#include <QJsonDocument>
#include <QTimer>
#include <QUrl>
#include <QWebEnginePage>
#include <QWebEngineProfile>

#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QApplication app(argc, argv);
    QWebEngineProfile profile(QStringLiteral("price-monitor-webengine-test"));
    QWebEnginePage page(&profile);
    QEventLoop eventLoop;
    bool passed = false;

    QObject::connect(&page, &QWebEnginePage::loadFinished, &eventLoop,
                     [&page, &eventLoop, &passed](bool loaded)
                     {
                         if (!loaded)
                         {
                             eventLoop.quit();
                             return;
                         }
                         page.runJavaScript(
                             QStringLiteral("document.querySelector('.price').textContent"),
                             [&eventLoop, &passed](const QVariant& result)
                             {
                                 passed = result.toString() == QStringLiteral("79.90");
                                 eventLoop.quit();
                             });
                     });

    QTimer::singleShot(15000, &eventLoop, &QEventLoop::quit);
    const QUrl jdSearch(QStringLiteral("https://search.jd.com/Search?keyword=RTX%205060"));
    page.setHtml(QStringLiteral(
        "<!doctype html><html><head><title>Price Monitor test</title></head>"
        "<body><span class='price'>79.90</span>"
        "<a href='https://cart.jd.com/'>Cart</a>"
        "<a href='https://www.jd.com/'>Home</a>"
        "<a href='https://item.jd.com/10001.html?tracking=x'><img alt='GPU A'></a>"
        "<a href='https://item.jd.com/10001.html?tracking=y'>GPU A duplicate</a>"
        "<li><a href='https://item.taobao.com/item.htm?id=20002'> </a>"
        "<span class='product-title'>GPU B</span></li>"
        "<div data-sku='100044444444'><span class='goodsTitle'>GPU C</span></div>"
        "<div data-href='//item.m.jd.com/product/100044444444.html'>Duplicate card</div>"
        "<div data-url='//item.jd.com/100055555555.html'><span class='p-name'>GPU D</span></div>"
        "<a href='https://ccc-x.jd.com/dsp/nc?url=https%3A%2F%2Fitem.jd.com%2F100066666666.html%3Futm_source%3Dad'>GPU E</a>"
        "<div data-sku='xy12345'><span class='goodsTitle'>Invalid SKU</span></div>"
        "<div style='display:none' data-sku='9999999'>Hidden card</div>"
        "<a href='https://example.com/click?url=https%3A%2F%2Fitem.jd.com%2F9999998.html'>Other site</a>"
        "<a href='https://ccc-x.jd.com/dsp/nc?url=https%3A%2F%2Fcart.jd.com%2F'>Cart redirect</a>"
        "<a style='display:none' href='https://item.jd.com/30003.html'>Hidden</a>"
        "</body></html>"), jdSearch);
    eventLoop.exec();

    if (!passed)
    {
        std::cerr << "Qt WebEngine did not load the page and read its rendered DOM\n";
        return 1;
    }
    QEventLoop linksLoop;
    bool linksPassed = false;
    page.runJavaScript(price_monitor::productLinksScript(),
                       [&](const QVariant& value)
                       {
                           const QJsonArray links = QJsonDocument::fromJson(value.toString().toUtf8()).array();
                           const auto products = price_monitor::productsFromLinks(links, jdSearch);
                           const auto otherPage = price_monitor::productsFromLinks(
                               links, QUrl(QStringLiteral("https://example.com/")));
                           linksPassed = products.size() == 5 && otherPage.size() == 4 &&
                                         products.at(0).title == QStringLiteral("GPU A") &&
                                         products.at(0).productId == QStringLiteral("10001") &&
                                         products.at(1).title == QStringLiteral("GPU B") &&
                                         products.at(1).productId == QStringLiteral("20002") &&
                                         products.at(2).title == QStringLiteral("GPU C") &&
                                         products.at(2).canonicalUrl == QStringLiteral("https://item.jd.com/100044444444.html") &&
                                         products.at(3).title == QStringLiteral("GPU D") &&
                                         products.at(3).productId == QStringLiteral("100055555555") &&
                                         products.at(4).title == QStringLiteral("GPU E") &&
                                         products.at(4).canonicalUrl == QStringLiteral("https://item.jd.com/100066666666.html");
                           if (!linksPassed)
                           {
                               std::cerr << value.toString().toStdString() << '\n'
                                         << "JD products: " << products.size()
                                         << ", other page: " << otherPage.size() << '\n';
                               for (const auto& product : products)
                                   std::cerr << product.canonicalUrl.toStdString() << ' '
                                             << product.title.toStdString() << '\n';
                           }
                           linksLoop.quit();
                       });
    QTimer::singleShot(10000, &linksLoop, &QEventLoop::quit);
    linksLoop.exec();
    if (!linksPassed)
    {
        std::cerr << "Browser import did not recognize or deduplicate JD product cards and links\n";
        return 1;
    }

    QEventLoop pddLoop;
    QWebEnginePage pddPage(&profile);
    const QUrl pddHome(QStringLiteral("https://mobile.yangkeduo.com/"));
    bool pddPassed = false;
    QObject::connect(&pddPage, &QWebEnginePage::loadFinished, &pddLoop, [&](bool loaded)
    {
        if (!loaded)
        {
            pddLoop.quit();
            return;
        }
        pddPage.runJavaScript(price_monitor::productLinksScript(), [&](const QVariant& value)
        {
            const auto products = price_monitor::productsFromLinks(
                QJsonDocument::fromJson(value.toString().toUtf8()).array(), pddHome);
            pddPassed = products.size() == 2 &&
                        products.at(0).title == QStringLiteral("A card without a link") &&
                        products.at(0).canonicalUrl ==
                            QStringLiteral("https://mobile.yangkeduo.com/goods.html?goods_id=10012345") &&
                        products.at(1).title == QStringLiteral("A product in page data") &&
                        products.at(1).canonicalUrl ==
                            QStringLiteral("https://mobile.yangkeduo.com/goods.html?goods_id=10012346&sku_id=6");
            pddLoop.quit();
        });
    });
    pddPage.setHtml(QStringLiteral(R"HTML(
        <!doctype html><html><body>
        <div data-goods-id="10012345"><span class="goods-name">A card without a link</span></div>
        <a href="/cart.html?goods_id=10012347">Cart</a>
        <script>
        window.rawData = {stores: {store: {mainListProps: {goodsList: [
            {data:{goods_id:10012345, goods_name:"Duplicate card", link_url:"goods.html?goods_id=10012345"}},
            {data:{goods_id:10012346, goods_name:"A product in page data",
                   link_url:"goods.html?goods_id=10012346&sku_id=6&_oak_gallery_token=private"}},
            {data:{goods_id:10012347}}
        ]}}}};
        </script></body></html>
    )HTML"), pddHome);
    QTimer::singleShot(10000, &pddLoop, &QEventLoop::quit);
    pddLoop.exec();
    if (!pddPassed)
    {
        std::cerr << "Pinduoduo products were not recovered from cards and page data\n";
        return 1;
    }

    const auto readDetail = [&profile](const QString& html, price_monitor::Platform platform,
                                       const QString& sku = QString{}) -> price_monitor::PriceResult
    {
        QEventLoop loop;
        QWebEnginePage detail(&profile);
        price_monitor::ProductRecord item;
        item.platform = platform;
        item.productId = QStringLiteral("123456");
        item.skuId = sku;
        price_monitor::PriceResult result;
        QObject::connect(&detail, &QWebEnginePage::loadFinished, &loop, [&](bool loaded)
        {
            if (!loaded)
            {
                loop.quit();
                return;
            }
            detail.runJavaScript(price_monitor::detailPriceScript(item), [&](const QVariant& value)
            {
                const QJsonDocument json = QJsonDocument::fromJson(value.toString().toUtf8());
                result = price_monitor::parsePagePrice(
                    price_monitor::priceSnapshotFromJson(json.object(), platform));
                loop.quit();
            });
        });
        detail.setHtml(html);
        QTimer::singleShot(8000, &loop, &QEventLoop::quit);
        loop.exec();
        return result;
    };

    const auto taobaoPrice = readDetail(QStringLiteral(R"HTML(
        <body><aside class="recommend"><span class="Price--priceText">¥39</span></aside>
        <div class="PriceContainer">
          <del class="Price--priceText">¥4999</del>
          <div><span>券后价</span><span class="Price--priceText">￥3,299.50</span></div>
        </div></body>
    )HTML"), price_monitor::Platform::Taobao);
    const auto jdPrice = readDetail(QStringLiteral(R"HTML(
        <body><p>优惠券 ¥100</p><aside class="recommend"><span class="price">¥19</span></aside>
        <div id="summary-price"><span class="p-price"><span class="price">¥3,199</span></span></div></body>
    )HTML"), price_monitor::Platform::Jd);
    const auto pddVisiblePrice = readDetail(QStringLiteral(R"HTML(
        <body><div><span>拼单价</span><span class="goods-price">¥129.90</span></div>
        <div><span>单买价</span><span class="goods-price">¥159.90</span></div></body>
    )HTML"), price_monitor::Platform::Pinduoduo);
    const QString pddSkuData = QStringLiteral(R"HTML(
        <script>
        window.rawData = {store:{initDataObj:{goods:{goods_id:123456},skus:[
            {sku_id:1,quantity:3,group_price:12990}, {sku_id:2,quantity:2,group_price:15990}
        ]}}};
        </script><body><p>满 200 减 10</p></body>
    )HTML");
    const auto pddSkuPrice = readDetail(pddSkuData, price_monitor::Platform::Pinduoduo, QStringLiteral("2"));
    const auto pddAmbiguous = readDetail(pddSkuData, price_monitor::Platform::Pinduoduo);
    const auto pddLogin = readDetail(QStringLiteral(R"HTML(
        <script>window.rawData = {store:{initDataObj:{needLogin:true}}};</script>
        <body><span class="goods-price">¥99</span></body>
    )HTML"), price_monitor::Platform::Pinduoduo);
    if (!taobaoPrice.success || std::abs(taobaoPrice.price - 3299.50) > 0.001 ||
        !taobaoPrice.source.contains(QStringLiteral("券后价")) ||
        !jdPrice.success || std::abs(jdPrice.price - 3199.00) > 0.001 ||
        !pddVisiblePrice.success || std::abs(pddVisiblePrice.price - 129.90) > 0.001 ||
        !pddSkuPrice.success || std::abs(pddSkuPrice.price - 159.90) > 0.001 ||
        pddAmbiguous.success || pddLogin.success || !pddLogin.error.contains(QStringLiteral("需要登录")))
    {
        std::cerr << "Detail-only price snapshot failed for Taobao, JD or Pinduoduo\n";
        for (const auto& [label, result] :
             {std::pair{"Taobao", taobaoPrice}, std::pair{"JD", jdPrice},
              std::pair{"PDD visible", pddVisiblePrice}, std::pair{"PDD SKU", pddSkuPrice},
              std::pair{"PDD ambiguous", pddAmbiguous}, std::pair{"PDD login", pddLogin}})
            std::cerr << label << ": " << result.price << " " << result.source.toStdString()
                      << " " << result.error.toStdString() << '\n';
        return 1;
    }

    const QByteArray dynamicHtml = R"HTML(<!doctype html><html><head><title>Dynamic price</title></head>
<body><span class="price">79.90</span><script>
setTimeout(() => {
  document.querySelector('.price').textContent = '69.90';
  document.body.insertAdjacentHTML('beforeend', '<span>优惠券 ¥10元</span>');
}, 2500);
</script></body></html>)HTML";

    price_monitor::PriceFetcher fetcher(&profile);
    price_monitor::ProductRecord product;
    product.id = 1;
    product.canonicalUrl = QStringLiteral("data:text/html;charset=utf-8,%1")
                               .arg(QString::fromLatin1(QUrl::toPercentEncoding(dynamicHtml)));
    QEventLoop priceLoop;
    price_monitor::PriceResult dynamicResult;
    QObject::connect(&fetcher, &price_monitor::PriceFetcher::finished, &priceLoop,
                     [&priceLoop, &dynamicResult](int, price_monitor::PriceResult result)
                     {
                         dynamicResult = std::move(result);
                         priceLoop.quit();
                     });
    QTimer::singleShot(20000, &priceLoop, &QEventLoop::quit);
    fetcher.fetch(product);
    priceLoop.exec();
    if (!dynamicResult.success || std::abs(dynamicResult.price - 69.90) > 0.001 ||
        std::abs(dynamicResult.coupon - 10.0) > 0.001)
    {
        std::cerr << "Price polling did not capture the updated account-visible price. success="
                  << dynamicResult.success << " price=" << dynamicResult.price
                  << " coupon=" << dynamicResult.coupon
                  << " source=" << dynamicResult.source.toStdString()
                  << " error=" << dynamicResult.error.toStdString() << '\n';
        return 1;
    }
    return 0;
}
