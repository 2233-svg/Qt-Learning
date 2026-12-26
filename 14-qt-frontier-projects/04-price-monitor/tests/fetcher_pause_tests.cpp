#include "price_fetcher.h"

#include <QApplication>
#include <QEventLoop>
#include <QHash>
#include <QTimer>
#include <QUrl>
#include <QWebEnginePage>
#include <QWebEngineProfile>

#include <cmath>
#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QApplication app(argc, argv);
    QWebEngineProfile profile;
    price_monitor::PriceFetcher fetcher(&profile);
    QEventLoop loop;
    QHash<int, int> completions;
    int failures = 0;
    int retries = 0;
    const auto check = [&failures](bool condition, const char* message)
    {
        if (!condition)
        {
            std::cerr << message << '\n';
            ++failures;
        }
    };

    const auto product = [](int id)
    {
        price_monitor::ProductRecord record;
        record.id = id;
        const QByteArray html = "<!doctype html><html><body>"
                                "<span class='price'>79.90</span></body></html>";
        record.canonicalUrl = QStringLiteral("data:text/html;charset=utf-8,%1")
                                  .arg(QString::fromLatin1(QUrl::toPercentEncoding(html)));
        return record;
    };

    QObject::connect(&fetcher, &price_monitor::PriceFetcher::finished, &loop,
                     [&](int id, const price_monitor::PriceResult& result)
                     {
                         ++completions[id];
                         check(id == 1 || id == 3, "Cancelled product unexpectedly completed");
                         check(result.success && std::abs(result.price - 79.90) < 0.001,
                               "Resumed product did not return its page price");
                         if (completions.value(1) > 0 && completions.value(3) > 0)
                             loop.quit();
                     });
    QObject::connect(&fetcher, &price_monitor::PriceFetcher::retrying, &loop,
                     [&](int, int, const QString&) { ++retries; });

    fetcher.fetch(product(1));
    fetcher.fetch(product(2));
    QTimer::singleShot(100, &fetcher,
                       [&]
                       {
                           check(!fetcher.findChildren<QWebEnginePage*>().isEmpty(),
                                 "No active page was available to interrupt");
                           fetcher.setPaused(true);
                           fetcher.fetch(product(3));
                           fetcher.cancelProduct(2);
                           // Match openAccountBrowser(): pause and immediately enter
                           // the browser dialog's nested event loop.
                           QEventLoop accountBrowserLoop;
                           QTimer::singleShot(300, &accountBrowserLoop,
                                              [&]
                                              {
                                                  check(fetcher.findChildren<QWebEnginePage*>().isEmpty(),
                                                        "Pause kept a hidden WebEngine page alive");
                                                  check(completions.isEmpty() && retries == 0,
                                                        "Pause emitted a failure or consumed a retry");
                                                  accountBrowserLoop.quit();
                                              });
                           accountBrowserLoop.exec();
                           fetcher.setPaused(false);
                           fetcher.setPaused(false);
                       });
    QTimer::singleShot(25000, &loop, &QEventLoop::quit);
    loop.exec();
    check(completions.value(1) == 1 && completions.value(3) == 1 && !completions.contains(2),
          "Pause/resume lost or duplicated a product, or restored a cancelled product");
    check(retries == 0, "Interrupted checks should resume without failed attempts");
    fetcher.cancelAll();
    return failures == 0 ? 0 : 1;
}
