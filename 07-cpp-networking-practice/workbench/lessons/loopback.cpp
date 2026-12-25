#include "network_trace.hpp"
#include <QHostAddress>
#include <QNetworkDatagram>
#include <QUdpSocket>

int main()
{
    QUdpSocket receiver;
    if (!receiver.bind(QHostAddress::LocalHost, 0)) return 1;
    QUdpSocket sender;
    const QByteArray payload("ping");
    if (sender.writeDatagram(payload, QHostAddress::LocalHost, receiver.localPort()) < 0) return 2;
    const auto from = std::string("发送端 :") + std::to_string(sender.localPort());
    const auto to = std::string("接收端 :") + std::to_string(receiver.localPort());
    lesson::wireEvent("UDP", from, to, "发送", "发送数据报", payload.toStdString(),
                      {{"字节数", lesson::number(payload.size())}});
    if (!receiver.hasPendingDatagrams() && !receiver.waitForReadyRead(2000)) return 3;
    const QByteArray data = receiver.receiveDatagram().data();
    lesson::wireEvent("UDP", from, to, "接收", "接收数据报", data.toStdString(),
                      {{"内容", data.toStdString()}, {"字节数", lesson::number(data.size())}});
    return data == payload ? 0 : 4;
}
