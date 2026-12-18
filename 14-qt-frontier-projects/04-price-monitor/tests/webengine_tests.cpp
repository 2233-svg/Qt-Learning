#include "price_fetcher.h"

#include <QApplication>
#include <QEventLoop>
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
    page.setHtml(QStringLiteral(
        "<!doctype html><html><head><title>Price Monitor test</title></head>"
        "<body><span class='price'>79.90</span></body></html>"));
    eventLoop.exec();

    if (!passed)
    {
        std::cerr << "Qt WebEngine did not load the page and read its rendered DOM\n";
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
