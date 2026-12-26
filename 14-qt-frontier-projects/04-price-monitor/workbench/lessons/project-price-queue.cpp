#include "project_qt.hpp"
#include "price_fetcher.h"

#include <QApplication>
#include <QHash>
#include <QTableWidget>
#include <QUrl>
#include <QWebEngineProfile>
#include <cmath>

using namespace price_monitor;

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QWebEngineProfile profile;
    PriceFetcher fetcher(&profile);
    QTableWidget table(0, 3);
    table.setWindowTitle("实际价格检查 · WebEngine 队列");
    table.setHorizontalHeaderLabels({"商品", "真实状态", "读取的价格"});
    table.setColumnWidth(0, 110);
    table.setColumnWidth(1, 200);
    table.setColumnWidth(2, 175);
    table.resize(660, 330);

    const auto record = [&](int id, const QString& status, const QString& price = {}) {
        const int row = table.rowCount();
        table.insertRow(row);
        table.setItem(row, 0, new QTableWidgetItem(QString::number(id)));
        table.setItem(row, 1, new QTableWidgetItem(status));
        table.setItem(row, 2, new QTableWidgetItem(price));
    };
    QObject::connect(&fetcher, &PriceFetcher::checkStateChanged, &table, [&](int id, PriceCheckState state) {
        switch (state) {
        case PriceCheckState::Idle: record(id, "离开队列"); break;
        case PriceCheckState::Queued: record(id, "排队中"); break;
        case PriceCheckState::Running: record(id, "检查中"); break;
        case PriceCheckState::Retrying: record(id, "等待重试"); break;
        }
    });
    QHash<int, double> prices;
    QObject::connect(&fetcher, &PriceFetcher::finished, &table, [&](int id, const PriceResult& result) {
        if (result.success)
            prices.insert(id, result.price);
        record(id, result.success ? "详情读取完成" : result.error, QString::number(result.price, 'f', 2));
    });
    const auto product = [](int id, const QByteArray& amount) {
        ProductRecord record;
        record.id = id;
        const QByteArray html = "<!doctype html><meta charset=utf-8><span class=price>" + amount + "</span>";
        record.canonicalUrl = "data:text/html;charset=utf-8," + QString::fromLatin1(QUrl::toPercentEncoding(html));
        return record;
    };
    fetcher.setPaused(true);
    const bool added = fetcher.fetch(product(1, "79.90"));
    const bool second = fetcher.fetch(product(2, "149.90"));
    fetcher.cancelProduct(2);
    lesson::widget("暂停并取消第二件：画板显示真实队列事件", table);
    fetcher.setPaused(false);
    const bool finished = lesson::waitUntil([&] { return prices.contains(1); }, 9000);
    fetcher.cancelAll();
    lesson::projectCheck("queue", added && second && finished && prices.size() == 1
        && std::abs(prices.value(1) - 79.90) < 0.001, "真实 WebEngine 读取恢复后留下的商品",
        {{"读取价格", QString::number(prices.value(1), 'f', 2).toStdString()},
         {"实际完成商品", lesson::number(prices.size())}});
    lesson::widget("恢复采集后：第一件商品的真实 DOM 报价和队列历史", table);
}
