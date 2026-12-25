// 学习目标：观察原解码器拒绝超长声明并清空无效缓冲。
// 动手实验：把 bad 改为 encodeFrame("8")，比较第一步状态。
// 运行前预测：出错缓冲保留到下一帧会产生什么影响？
// 验收：非法头被拒绝，之后合法帧得到 8。

#include "lesson_trace.hpp"

#include "telemetry.h"
int main(){
    orbit::FrameDecoder decoder;QVector<QByteArray> done;QString error;
    const QByteArray bad=QByteArray::fromHex("ffffffff");
    const bool accepted=decoder.feed(bad,&done,&error);
    lesson::step("非法长度",{{"接受",lesson::yes(accepted)},{"原因",error.toStdString()}});
    error.clear();if(!decoder.feed(orbit::encodeFrame("8"),&done,&error))return 1;
    lesson::step("后续合法消息",{{"交付数",lesson::number(done.size())},{"载荷",done.last().toStdString()}});
}
