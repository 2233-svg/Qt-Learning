#include "lesson_trace.hpp"
#include "telemetry.h"

int main()
{
    orbit::FrameDecoder decoder;
    const auto bytes = orbit::encodeFrame("42");
    QVector<QByteArray> output;
    if (!decoder.feed(bytes.left(2), &output)) return 1;
    lesson::step("第一段", {{"完整帧数", lesson::number(output.size())}});
    if (!decoder.feed(bytes.mid(2), &output) || output.size() != 1) return 1;
    lesson::step("第二段到达", {{"完整帧数", lesson::number(output.size())},
        {"载荷", output.front().toStdString()}});
}
