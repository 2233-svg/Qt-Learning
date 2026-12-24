#include "lesson_trace.hpp"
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
    lesson::step("发送数据报", {{"字节数", lesson::number(payload.size())}});
    if (!receiver.hasPendingDatagrams() && !receiver.waitForReadyRead(2000)) return 3;
    const QByteArray data = receiver.receiveDatagram().data();
    lesson::step("接收数据报", {{"内容", data.toStdString()}, {"字节数", lesson::number(data.size())}});
    return data == payload ? 0 : 4;
}
