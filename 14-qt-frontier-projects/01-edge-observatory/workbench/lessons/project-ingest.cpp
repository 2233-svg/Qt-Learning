#include "project_qt.hpp"
#include "mainwindow.h"
#include "telemetry.h"

#include <QApplication>
#include <QTableView>
#include <QVBoxLayout>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QWidget dashboard;
    dashboard.setWindowTitle("遥测接入 · 原项目趋势与表格");
    dashboard.resize(690, 430);
    orbit::TelemetryModel model;
    auto* layout = new QVBoxLayout(&dashboard);
    layout->addWidget(new orbit::TrendWidget(&model, &dashboard), 2);
    auto* table = new QTableView(&dashboard);
    table->setModel(&model);
    layout->addWidget(table, 1);
    lesson::widget("接收之前：空表格和等待数据的趋势图", dashboard);

    orbit::FrameDecoder decoder;
    QVector<QByteArray> packets;
    QByteArray input;
    for (const auto* value : {"21.1", "21.3", "20.8", "21.0", "21.2", "21.2", "21.3", "21.1", "30.0"})
        input += orbit::encodeFrame(value);
    const int splitAt = 2;
    const bool prefixAccepted = decoder.feed(input.left(splitAt), &packets);
    const auto before = packets.size();
    const bool payloadAccepted = decoder.feed(input.mid(splitAt), &packets);
    lesson::projectCheck("frames", prefixAccepted && payloadAccepted && before == 0 && packets.size() == 9,
        "长度前缀拆开后仍恢复完整帧", {{"完整帧", lesson::number(packets.size())}, {"首包帧数", lesson::number(before)}});

    QVector<double> recent;
    for (const auto& packet : packets) {
        double value = 0;
        if (orbit::parseReading(packet, &value)) {
            model.append({1700000000000 + recent.size() * 350, value, orbit::isAnomaly(recent, value)});
            recent.append(value);
        }
    }
    const bool anomaly = !model.readings().isEmpty() && model.readings().last().anomaly;
    lesson::projectCheck("model", model.rowCount() == 9 && anomaly, "解码结果进入同一模型并标记异常",
        {{"表格行数", lesson::number(model.rowCount())}, {"末行异常", lesson::yes(anomaly)}});
    lesson::widget("九条真实模型记录和最后一个异常尖峰", dashboard);
}
