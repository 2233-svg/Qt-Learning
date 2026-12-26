#include "project_qt.hpp"
#include "browser_products.h"
#include "price_parser.h"
#include "sqlite_store.h"
#include "url_parser.h"

#include <QApplication>
#include <QTableWidget>
#include <QTemporaryDir>
#include <QVBoxLayout>
#include <cmath>

using namespace price_monitor;

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QTableWidget result(0, 3);
    result.setWindowTitle("价格监控 · 本次实际处理结果");
    result.setHorizontalHeaderLabels({"阶段", "实际值", "状态"});
    result.resize(690, 290);
    result.setColumnWidth(0, 150);
    result.setColumnWidth(1, 335);
    const auto row = [&](const QString& step, const QString& value, bool accepted) {
        const int index = result.rowCount();
        result.insertRow(index);
        result.setItem(index, 0, new QTableWidgetItem(step));
        result.setItem(index, 1, new QTableWidgetItem(value));
        result.setItem(index, 2, new QTableWidgetItem(accepted ? "接受" : "拒绝"));
    };

    if (app.arguments().contains("--links")) {
        const QJsonArray links{
            QJsonObject{{"urls", QJsonArray{"https://item.jd.com/12345.html?tracking=sample"}}, {"title", "样例商品"}},
            QJsonObject{{"urls", QJsonArray{"https://item.jd.com/12345.html"}}, {"title", "重复链接"}},
            QJsonObject{{"urls", QJsonArray{"https://cart.jd.com/cart_index"}}, {"title", "购物车入口"}}
        };
        const auto selected = productsFromLinks(links, QUrl("https://search.jd.com/Search"));
        const QString canonical = selected.isEmpty() ? QString{} : selected.first().canonicalUrl;
        lesson::projectCheck("links", selected.size() == 1 && canonical == "https://item.jd.com/12345.html",
            "批量选品保留唯一商品链接，清理活动参数",
            {{"保留链接数", lesson::number(selected.size())}, {"标准链接", canonical.toStdString()}});
        row("识别商品", canonical, !selected.isEmpty());
        row("重复链接和购物车", "原输入 3 条", false);
    } else if (app.arguments().contains("--quote")) {
        PricePageSnapshot page;
        page.platform = Platform::Jd;
        page.title = "样例商品详情";
        page.candidates = {{"¥3299", "price-original 原价", true, false},
                           {"¥2599", "详情商品价 price-current", false, false}};
        const auto quote = parsePagePrice(page);
        PricePageSnapshot unrelated;
        unrelated.platform = Platform::Jd;
        unrelated.visibleText = "推荐商品 到手价 ¥99.00";
        const auto rejected = parsePagePrice(unrelated);
        const bool selected = quote.success && std::abs(quote.price - 2599) < 0.01;
        lesson::projectCheck("quote", selected && !rejected.success, "采用详情报价，排除划线价和推荐商品",
            {{"实际报价", std::to_string(quote.price)}, {"推荐价被拒绝", lesson::yes(!rejected.success)}});
        row("详情商品价", QString::number(quote.price, 'f', 2), selected);
        row("推荐商品", rejected.error, rejected.success);
    } else {
        QTemporaryDir sandbox;
        if (!sandbox.isValid())
            return 1;
        SqliteStore primary(sandbox.filePath("primary.sqlite"));
        const int id = primary.addProduct(parseProductUrl("https://item.jd.com/12345.html").product);
        PriceResult quote;
        quote.success = true;
        quote.price = 2599;
        quote.confidence = PriceConfidence::High;
        quote.source = "offline fixture";
        quote.checkedAt = QDateTime(QDate(2026, 1, 10), QTime(12, 0), Qt::UTC);
        primary.updatePrice(id, quote);
        primary.addPriceAlert(id, "target", "达到目标价", quote.price, quote.checkedAt);
        const auto backup = primary.exportPortableBackup();
        SqliteStore restored(sandbox.filePath("restored.sqlite"));
        restored.mergePortableBackup(backup);
        restored.mergePortableBackup(backup);
        const auto products = restored.loadProducts();
        const auto history = products.isEmpty() ? QVector<PricePoint>{} : restored.loadPriceHistory(products.first().id);
        const auto alerts = restored.loadPriceAlerts();
        const bool preserved = products.size() == 1 && history.size() == 1 && alerts.size() == 1
            && std::abs(history.first().price - quote.price) < 0.01;
        lesson::projectCheck("backup", preserved, "重导备份不会重复插入商品、采样或提醒",
            {{"历史采样数", lesson::number(history.size())}, {"提醒数", lesson::number(alerts.size())}});
        row("恢复的商品", QString::number(products.size()), products.size() == 1);
        row("恢复的价格记录", QString::number(history.size()), history.size() == 1);
        row("恢复的目标价提醒", QString::number(alerts.size()), alerts.size() == 1);
    }
    lesson::widget("工作台仪表：显示本次原项目代码的实际结果", result);
}
