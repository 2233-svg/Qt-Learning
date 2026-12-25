#include "lesson_trace.hpp"
#include "telemetry.h"

int main()
{
    orbit::FrameDecoder decoder;
    const auto bytes = orbit::encodeFrame("42");
    const int split = 2;
    QVector<QByteArray> output;
    qsizetype received = 0;
    for (const auto& chunk : {bytes.left(split), bytes.mid(split)}) {
        if (!decoder.feed(chunk, &output))
            return 1;
        received += chunk.size();
        lesson::step(output.isEmpty() ? "等待剩余字节" : "完整帧已交付",
            {{"本段字节", lesson::number(chunk.size())}, {"累计完整帧", lesson::number(output.size())},
             {"已解出的载荷", output.isEmpty() ? "等待中" : output.front().toStdString()},
             {"已收到字节", lesson::number(received)}, {"帧长度", lesson::number(bytes.size())},
             {"本段 HEX", chunk.toHex(' ').toUpper().toStdString()}});
    }
    return output.size() == 1 ? 0 : 1;
}
