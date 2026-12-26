#include "project_qt.hpp"
#include "mainwindow.h"
#include "price_trend_summary.h"

#include <QApplication>
#include <QMouseEvent>
#include <QVariantAnimation>
#include <cmath>

using namespace price_monitor;

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    PriceHistoryWidget chart;
    chart.resize(850, 340);
    chart.setWindowTitle("价格监控 · 原项目排名与趋势");
    if (app.arguments().contains("--ranking")) {
        ProductRecord first;
        first.id = 10;
        first.title = "高价样例";
        first.currentPrice = 2999;
        first.priceConfidence = PriceConfidence::High;
        auto second = first;
        second.id = 20;
        second.title = "低价样例";
        second.currentPrice = 1999;
        chart.setPriceRanking({first, second});
        int clicked = 0;
        QObject::connect(&chart, &PriceHistoryWidget::productDetailRequested, &chart,
                         [&](int id) { clicked = id; });
        lesson::widget("真实价格排名：按价格排序后用商品 ID 定位", chart);
        const QPointF position(30, 66);
        QMouseEvent click(QEvent::MouseButtonRelease, position, chart.mapToGlobal(position.toPoint()),
                          Qt::LeftButton, Qt::NoButton, Qt::NoModifier);
        QApplication::sendEvent(&chart, &click);
        lesson::projectCheck("ranking", clicked == 20, "排名第一行对应实际最低价商品",
            {{"点击返回的商品 ID", lesson::number(clicked)}});
        lesson::widget("真实排名图面：最低价在首行", chart);
        return 0;
    }

    const QDate day(2026, 2, 1);
    const auto at = [&](int offset) { return QDateTime(day.addDays(offset), QTime(12, 0), Qt::UTC); };
    const QVector<QVector<PricePoint>> histories{
        {{100, 0, at(0), PriceConfidence::High, "fixture"}, {80, 0, at(1), PriceConfidence::High, "fixture"}},
        {{200, 0, at(0), PriceConfidence::High, "fixture"}, {190, 0, at(1), PriceConfidence::High, "fixture"},
         {800, 0, at(1), PriceConfidence::Low, "推荐价"}}
    };
    const auto summary = buildRelativePriceTrendSummary(histories);
    const double median = summary.points.isEmpty() ? 0 : summary.points.last().medianChangePercent;
    lesson::projectCheck("trend", summary.productCount == 2 && summary.points.size() == 2 && std::abs(median + 12.5) < 0.01,
        "两款商品基准价归一化，低可信样本排除", {{"次日变化中位数", std::to_string(median) + "%"}});
    chart.setTrendSummary(summary);
    const auto* animation = chart.findChild<QVariantAnimation*>();
    if (!animation || !lesson::waitUntil([&] { return animation->state() == QAbstractAnimation::Stopped; }))
        return 1;
    lesson::widget("真实趋势曲线：按可信价格计算的变化区间", chart);
}
