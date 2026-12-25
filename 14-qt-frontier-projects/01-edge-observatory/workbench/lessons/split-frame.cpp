#include "lesson_trace.hpp"
#include "telemetry.h"

int main()
{
    orbit::FrameDecoder decoder;
    const auto bytes = orbit::encodeFrame("42");
    const int split = 2;
    QVector<QByteArray> output;
    for (const auto& chunk : {bytes.left(split), bytes.mid(split)}) {
        if (!decoder.feed(chunk, &output))
            return 1;
        lesson::step(output.isEmpty() ? "等待剩余字节" : "完整帧已交付",
            {{"本段字节", lesson::number(chunk.size())}, {"累计完整帧", lesson::number(output.size())},
             {"已解出的载荷", output.isEmpty() ? "等待中" : output.front().toStdString()}});
    }
    return output.size() == 1 ? 0 : 1;
}
