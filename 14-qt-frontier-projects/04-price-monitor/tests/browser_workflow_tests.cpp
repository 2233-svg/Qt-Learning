#include "mainwindow.h"
#include "price_fetcher.h"
#include "sqlite_store.h"

#include <QApplication>
#include <QDialog>
#include <QDialogButtonBox>
#include <QDir>
#include <QEventLoop>
#include <QImage>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QMessageBox>
#include <QMouseEvent>
#include <QPainter>
#include <QPushButton>
#include <QSettings>
#include <QSortFilterProxyModel>
#include <QStandardPaths>
#include <QStatusBar>
#include <QTableView>
#include <QTabWidget>
#include <QTemporaryDir>
#include <QTimer>
#include <QUuid>
#include <QWebEngineProfile>
#include <QWebEnginePage>
#include <QWebEngineUrlRequestInfo>
#include <QWebEngineUrlRequestInterceptor>
#include <QWebEngineView>

#include <functional>
#include <iostream>

class BlockNetwork final : public QWebEngineUrlRequestInterceptor
{
public:
    using QWebEngineUrlRequestInterceptor::QWebEngineUrlRequestInterceptor;

    void interceptRequest(QWebEngineUrlRequestInfo& info) override
    {
        if (info.requestUrl().scheme().startsWith(QStringLiteral("http")))
            info.block(true);
    }
};

auto main(int argc, char* argv[]) -> int
{
    QApplication app(argc, argv);
    app.setQuitOnLastWindowClosed(false);
    app.setOrganizationName(QStringLiteral("PriceMonitorTests"));
    app.setApplicationName(QStringLiteral("BrowserWorkflow-%1").arg(
        QUuid::createUuid().toString(QUuid::WithoutBraces)));
    QStandardPaths::setTestModeEnabled(true);
    QTemporaryDir temporary;
    if (!temporary.isValid())
        return 1;
    QSettings::setDefaultFormat(QSettings::IniFormat);
    QSettings::setPath(QSettings::IniFormat, QSettings::UserScope, temporary.path());
    const QString profileDirectory = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    int result = 1;
    {
        price_monitor::SqliteStore store(temporary.filePath(QStringLiteral("products.sqlite3")));
        BlockNetwork network;
        price_monitor::MainWindow window(&store);
        QVector<price_monitor::ProductRecord> rankingProducts;
        for (int index = 0; index < 100; ++index)
        {
            price_monitor::ProductRecord product;
            product.id = index + 1;
            product.title = QStringLiteral("测试商品 %1").arg(index + 1);
            product.shopName = QStringLiteral("测试店铺");
            product.platform = price_monitor::Platform::Jd;
            product.currentPrice = 1000.0 + (99 - index);
            product.priceConfidence = price_monitor::PriceConfidence::High;
            rankingProducts.append(product);
        }
        price_monitor::PriceHistoryWidget rankingChart;
        rankingChart.setPriceRanking(std::move(rankingProducts));
        if (rankingChart.minimumHeight() < 2582)
        {
            std::cerr << "Price ranking chart did not provide scrollable rows for 100 products\n";
            return 1;
        }
        rankingChart.resize(1100, rankingChart.minimumHeight());
        rankingChart.show();
        QApplication::processEvents();
        QImage chartImage(rankingChart.size(), QImage::Format_ARGB32_Premultiplied);
        chartImage.fill(Qt::transparent);
        QPainter chartPainter(&chartImage);
        rankingChart.render(&chartPainter);
        chartPainter.end();
        const QColor firstBar = chartImage.pixelColor(300, 66);
        const QColor firstBarEnd = chartImage.pixelColor(900, 66);
        const bool firstPixelIsBar = firstBar.red() < 100 && firstBar.green() > 150 &&
                                     firstBar.blue() > 170;
        const bool endPixelIsBar = firstBarEnd.red() < 100 && firstBarEnd.green() > 150 &&
                                   firstBarEnd.blue() > 170;
        if (!firstPixelIsBar || endPixelIsBar)
        {
            std::cerr << "Price ranking chart did not render bars from low to high: size="
                      << rankingChart.width() << 'x' << rankingChart.height()
                      << " first=" << firstBar.red() << ',' << firstBar.green() << ',' << firstBar.blue()
                      << " end=" << firstBarEnd.red() << ',' << firstBarEnd.green() << ','
                      << firstBarEnd.blue() << '\n';
            return 1;
        }
        int clickedProduct = 0;
        QObject::connect(&rankingChart, &price_monitor::PriceHistoryWidget::productDetailRequested,
                         &rankingChart, [&](int id) { clickedProduct = id; });
        const QPointF firstBarTitle(30.0, 66.0);
        QMouseEvent clickFirstBar(QEvent::MouseButtonRelease, firstBarTitle,
                                  rankingChart.mapToGlobal(firstBarTitle.toPoint()),
                                  Qt::LeftButton, Qt::NoButton, Qt::NoModifier);
        QApplication::sendEvent(&rankingChart, &clickFirstBar);
        if (clickedProduct != 100)
        {
            std::cerr << "Clicking a ranked product did not open the corresponding item after sorting\n";
            return 1;
        }
        rankingChart.hide();

        const QDateTime firstSample(QDate(2026, 1, 1), QTime(12, 0));
        price_monitor::PriceSeries baselineSeries;
        baselineSeries.label = QStringLiteral("平稳商品");
        baselineSeries.points = {
            {150.0, 0.0, firstSample, price_monitor::PriceConfidence::High, {}},
            {150.0, 0.0, firstSample.addDays(1), price_monitor::PriceConfidence::High, {}},
        };
        price_monitor::PriceSeries peakSeries;
        peakSeries.label = QStringLiteral("波动商品");
        peakSeries.points = {
            {100.0, 0.0, firstSample, price_monitor::PriceConfidence::High, {}},
            {200.0, 0.0, firstSample.addSecs(12 * 60 * 60),
             price_monitor::PriceConfidence::High, {}},
            {100.0, 0.0, firstSample.addDays(1), price_monitor::PriceConfidence::High, {}},
        };
        price_monitor::PriceHistoryWidget lineChart;
        lineChart.setSeries({baselineSeries, peakSeries});
        lineChart.resize(1100, 400);
        lineChart.show();
        QEventLoop chartAnimation;
        QTimer::singleShot(500, &chartAnimation, &QEventLoop::quit);
        chartAnimation.exec();
        QImage lineChartImage(lineChart.size(), QImage::Format_ARGB32_Premultiplied);
        lineChartImage.fill(Qt::transparent);
        QPainter linePainter(&lineChartImage);
        lineChart.render(&linePainter);
        linePainter.end();
        const QColor underOpenLine = lineChartImage.pixelColor(372, 300);
        if (underOpenLine.green() > 100 || underOpenLine.blue() > 110)
        {
            std::cerr << "A multi-series historical line was filled below its open path\n";
            return 1;
        }
        lineChart.hide();
        window.findChild<QWebEngineProfile*>()->setUrlRequestInterceptor(&network);
        for (auto* edit : window.findChildren<QLineEdit*>())
        {
            if (edit->placeholderText().startsWith(QStringLiteral("产品系列")))
                edit->setText(QStringLiteral("测试系列"));
        }
        window.show();

        int step = 0;
        bool done = false;
        bool pageReady = false;
        QDialog* browser = nullptr;
        QWebEngineView* view = nullptr;
        auto* table = window.findChild<QTableView*>();
        auto* proxy = window.findChild<QSortFilterProxyModel*>();
        auto* monitorListSearch = window.findChild<QLineEdit*>(QStringLiteral("monitorListSearch"));
        auto* fetcher = window.findChild<price_monitor::PriceFetcher*>();
        const auto statusFor = [proxy](const QString& title)
        {
            for (int row = 0; row < proxy->rowCount(); ++row)
            {
                if (proxy->index(row, 1).data().toString() == title)
                    return proxy->index(row, proxy->columnCount() - 1).data().toString();
            }
            return QString{};
        };
        const auto check = [&](bool condition, const char* message)
        {
            if (!condition)
            {
                std::cerr << "Step " << step << ": " << message << '\n';
                done = true;
                app.exit(1);
            }
            return condition;
        };
        const auto click = [&](QWidget* parent, const QString& text)
        {
            for (auto* button : parent->findChildren<QPushButton*>())
            {
                if (button->isVisible() && button->text() == text)
                {
                    button->click();
                    return;
                }
            }
            check(false, "Expected button was missing");
        };
        const auto selection = [&]() -> QDialog*
        {
            auto* dialog = qobject_cast<QDialog*>(QApplication::activeModalWidget());
            return dialog && dialog->objectName() == QStringLiteral("productSelectionDialog")
                       ? dialog : nullptr;
        };
        const auto submitSelection = [&](QDialog* dialog, const QList<int>& rows)
        {
            auto* list = dialog->findChild<QListWidget*>();
            if (!check(list && list->count() == 3, "Navigation URLs were included as products"))
                return;
            for (int row : rows)
                list->item(row)->setCheckState(Qt::Checked);
            auto* count = dialog->findChild<QLabel*>(QStringLiteral("productSelectionCount"));
            if (!check(count && count->text().contains(QStringLiteral("已勾选 %1 件").arg(rows.size())),
                       "Selection count did not update"))
                return;
            dialog->findChild<QDialogButtonBox*>()->button(QDialogButtonBox::Ok)->click();
        };
        std::function<void()> advance;
        QObject workflow;
        advance = [&]
        {
            if (done)
                return;
            // Schedule a fresh event before clicking buttons that enter modal loops.
            QTimer::singleShot(50, &workflow, advance);
            auto* message = qobject_cast<QMessageBox*>(QApplication::activeModalWidget());
            switch (step)
            {
            case 0:
                ++step;
                click(&window, QStringLiteral("账号网页/购物车"));
                break;
            case 1:
                browser = window.findChild<QDialog*>(QStringLiteral("accountBrowserDialog"));
                if (!browser)
                    return;
                view = browser->findChild<QTabWidget*>(QStringLiteral("platformTabs"))
                           ->currentWidget()->findChild<QWebEngineView*>();
                QObject::connect(view, &QWebEngineView::loadFinished, &workflow,
                                 [&](bool success) { pageReady = success; });
                ++step;
                view->setHtml(QStringLiteral(
                    "<html><head><title>购物车</title></head><body>"
                    "<a href='https://cart.jd.com/'>购物车</a>"
                    "<a href='https://www.jd.com/'>首页</a>"
                    "</body></html>"), QUrl(QStringLiteral("https://cart.jd.com/")));
                break;
            case 2:
                if (!pageReady)
                    return;
                ++step;
                click(browser, QStringLiteral("加入监控"));
                break;
            case 3:
                if (!message)
                    return;
                if (!check(message->windowTitle() == QStringLiteral("当前页面不是可监控商品") &&
                           store.loadProducts().isEmpty(), "Cart page was saved as a product"))
                    return;
                ++step;
                message->button(QMessageBox::Ok)->click();
                break;
            case 4:
                ++step;
                view->page()->runJavaScript(QStringLiteral(
                    "setTimeout(() => document.body.insertAdjacentHTML('beforeend',"
                    "'<div data-sku=\"10001\"><span class=\"p-name\">显卡 A</span></div>"
                    "<a href=\"https://item.jd.com/10002.html\">显卡 B</a>"
                    "<a href=\"https://item.jd.com/10003.html\">显卡 C</a>'), 1100)"));
                click(browser, QStringLiteral("批量选品"));
                break;
            case 5:
                if (auto* dialog = selection())
                {
                    ++step;
                    submitSelection(dialog, {0});
                }
                else
                {
                    for (const auto* feedback : browser->findChildren<QLabel*>(QStringLiteral("browserImportFeedback")))
                    {
                        if (!feedback->isVisible() || feedback->text().startsWith(QStringLiteral("正在")))
                            continue;
                        std::cerr << feedback->text().toStdString() << '\n';
                        check(false, "Batch selection did not recognize delayed JD cards");
                        break;
                    }
                }
                break;
            case 6:
                if (!message)
                    return;
                if (!check(store.loadProducts().size() == 1 &&
                           store.loadProducts().first().title == QStringLiteral("显卡 A") &&
                           message->text().contains(QStringLiteral("新增 1 个")),
                           "First batch was not saved with feedback while the browser stayed open"))
                    return;
                ++step;
                message->button(QMessageBox::Ok)->click();
                break;
            case 7:
                ++step;
                click(browser, QStringLiteral("购物车导入"));
                break;
            case 8:
                if (auto* dialog = selection())
                {
                    ++step;
                    submitSelection(dialog, {0, 1, 2});
                }
                break;
            case 9:
                if (!message)
                    return;
                if (!check(store.loadProducts().size() == 3 &&
                           message->text().contains(QStringLiteral("新增 2 个")) &&
                           message->text().contains(QStringLiteral("已在监控中 1 个")),
                           "Second batch replaced the first batch or reported incorrect counts"))
                    return;
                ++step;
                message->button(QMessageBox::Ok)->click();
                break;
            case 10:
                ++step;
                click(browser, QStringLiteral("购物车导入"));
                break;
            case 11:
                if (auto* dialog = selection())
                {
                    ++step;
                    submitSelection(dialog, {1});
                }
                break;
            case 12:
                if (!message)
                    return;
                if (!check(store.loadProducts().size() == 3 &&
                           message->text().contains(QStringLiteral("新增 0 个")) &&
                           message->text().contains(QStringLiteral("已在监控中 1 个")),
                           "Duplicate import was saved twice or lacked feedback"))
                    return;
                ++step;
                message->button(QMessageBox::Ok)->click();
                break;
            case 13:
                ++step;
                click(browser, QStringLiteral("返回监控列表"));
                fetcher->cancelAll();
                break;
            case 14:
            {
                if (!check(!store.loadProducts().first().checkedAt.isValid(),
                           "An unchecked product displayed a timestamp from the empty database value"))
                    return;
                monitorListSearch->setText(QStringLiteral("显卡 C"));
                click(&window, QStringLiteral("全选当前列表"));
                monitorListSearch->setText(QStringLiteral("显卡 A"));
                click(&window, QStringLiteral("全选当前列表"));
                click(&window, QStringLiteral("立即检查勾选商品"));
                monitorListSearch->clear();
                if (!check(statusFor(QStringLiteral("显卡 A")) == QStringLiteral("检查中") &&
                           statusFor(QStringLiteral("显卡 B")) == QStringLiteral("等待检查") &&
                           statusFor(QStringLiteral("显卡 C")) == QStringLiteral("等待检查"),
                           "Check button did not start only the checked product in the filtered list"))
                    return;
                monitorListSearch->setText(QStringLiteral("显卡 C"));
                table->setCurrentIndex(proxy->index(0, 0));
                click(&window, QStringLiteral("暂停/启用选中商品"));
                monitorListSearch->clear();
                click(&window, QStringLiteral("全选当前列表"));
                click(&window, QStringLiteral("立即检查勾选商品"));
                if (!check(statusFor(QStringLiteral("显卡 B")) == QStringLiteral("排队中") &&
                           statusFor(QStringLiteral("显卡 C")) == QStringLiteral("已暂停"),
                           "The next checked product was not queued or a paused product was started"))
                    return;
                click(&window, QStringLiteral("立即检查勾选商品"));
                const auto* status = window.statusBar()->findChild<QLabel*>();
                if (!check(status && status->text().contains(QStringLiteral("已加入 0 个")) &&
                           status->text().contains(QStringLiteral("2 个已在检查队列")) &&
                           status->text().contains(QStringLiteral("跳过 1 个已暂停商品")),
                           "Repeated clicks did not report duplicate and paused products"))
                    return;
                fetcher->cancelAll();
                if (!check(statusFor(QStringLiteral("显卡 A")) == QStringLiteral("等待检查") &&
                           statusFor(QStringLiteral("显卡 B")) == QStringLiteral("等待检查"),
                           "Cancelled checks left stale queue states"))
                    return;
                click(&window, QStringLiteral("清空勾选"));

                for (const auto& product : store.loadProducts())
                {
                    price_monitor::PriceResult price;
                    price.success = true;
                    price.title = product.title;
                    price.price = 79.90;
                    price.checkedAt = QDateTime::currentDateTime();
                    store.updatePrice(product.id, price);
                }
                proxy->sort(1, Qt::DescendingOrder);
                monitorListSearch->setText(QStringLiteral("显卡 C"));
                click(&window, QStringLiteral("全选当前列表"));
                monitorListSearch->setText(QStringLiteral("显卡 A"));
                click(&window, QStringLiteral("清空勾选"));
                if (!check(proxy->rowCount() == 1, "Monitor list filter did not isolate the intended product"))
                    return;
                click(&window, QStringLiteral("全选当前列表"));
                monitorListSearch->clear();
                table->setCurrentIndex(proxy->index(0, 0));
                ++step;
                click(&window, QStringLiteral("删除选中商品"));
                break;
            }
            case 15:
                if (!message)
                    return;
                if (!check(message->text().contains(QStringLiteral("以下 1 个商品")) &&
                           message->text().contains(QStringLiteral("显卡 A")) &&
                           message->defaultButton() == message->button(QMessageBox::Cancel),
                           "Delete confirmation did not identify the checked single product"))
                    return;
                ++step;
                message->button(QMessageBox::Cancel)->click();
                break;
            case 16:
                if (!check(store.loadProducts().size() == 3, "Cancel deleted products"))
                    return;
                ++step;
                click(&window, QStringLiteral("删除选中商品"));
                break;
            case 17:
                if (!message)
                    return;
                ++step;
                message->button(QMessageBox::Yes)->click();
                break;
            case 18:
                if (!check(store.loadProducts().size() == 2 && proxy->rowCount() == 2,
                           "Single deletion changed the wrong number of products"))
                    return;
                for (const auto& product : store.loadProducts())
                {
                    if (!check(product.productId != QStringLiteral("10001") &&
                               store.loadPriceHistory(product.id).size() == 1,
                               "Single deletion changed an unchecked product or its history"))
                        return;
                }
                click(&window, QStringLiteral("全选当前列表"));
                ++step;
                click(&window, QStringLiteral("删除选中商品"));
                break;
            case 19:
                if (!message)
                    return;
                if (!check(message->text().contains(QStringLiteral("以下 2 个商品")),
                           "Multiple checked products were not listed for confirmation"))
                    return;
                ++step;
                message->button(QMessageBox::Yes)->click();
                break;
            case 20:
                if (!check(store.loadProducts().isEmpty() && proxy->rowCount() == 0,
                           "Confirmed deletion did not remove the checked products"))
                    return;
                done = true;
                app.exit(0);
                break;
            }
        };
        QTimer::singleShot(45000, &workflow, [&]
        {
            if (auto* modal = QApplication::activeModalWidget())
                std::cerr << "Active dialog: " << modal->windowTitle().toStdString() << '\n';
            check(false, "Workflow timed out");
        });
        QTimer::singleShot(0, &workflow, advance);
        result = app.exec();
    }
    QDir(profileDirectory).removeRecursively();
    return result;
}
