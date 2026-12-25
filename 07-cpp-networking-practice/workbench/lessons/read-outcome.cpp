// 学习目标：通过本机 UDP 的实际等待结果识别超时；零字节数据报仍是消息。
// 动手实验：把 sendEmpty 改成 true，比较 pendingDatagrams 与字节数。
// 运行前预测：0 字节数据报等同于没有数据报吗？
// 验收：默认等待 30ms 后超时；发送空报文后可读，载荷长度为 0。

#include "lesson_trace.hpp"

#include <QCoreApplication>
#include <QUdpSocket>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);
    QUdpSocket receiver,sender;
    if(!receiver.bind(QHostAddress::LocalHost,0))return 1;
    const bool sendEmpty=false;
    if(sendEmpty && sender.writeDatagram(QByteArray{},QHostAddress::LocalHost,receiver.localPort())<0)return 2;
    const bool ready=receiver.waitForReadyRead(30)||receiver.hasPendingDatagrams();
    lesson::step("实际接收状态",{{"有数据报",lesson::yes(ready)},
        {"字节数",lesson::number(ready?receiver.pendingDatagramSize():-1)}});
    if(ready){QByteArray bytes; bytes.resize(receiver.pendingDatagramSize());receiver.readDatagram(bytes.data(),bytes.size());}
}
