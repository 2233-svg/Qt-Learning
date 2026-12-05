#include "telemetry.h"
#include <cmath>
#include <cstdlib>
#include <iostream>
namespace {
void check(bool condition, const char* message) {
    if (!condition) { std::cerr << "FAIL: " << message << '\n'; std::exit(1); }
}
}
int main()
{
    orbit::FrameDecoder decoder; QVector<QByteArray> packets; QString error;
    const QByteArray first = orbit::encodeFrame("21.5");
    check(first.size() == 8, "frame has a 4-byte header");
    check(decoder.feed(first.left(2), &packets, &error), "accept partial header");
    check(packets.isEmpty(), "partial header produces no packet");
    check(decoder.feed(first.mid(2), &packets, &error), "finish split frame");
    check(packets.size() == 1 && packets.first() == "21.5", "decode split frame");
    const QByteArray pair = orbit::encodeFrame("1") + orbit::encodeFrame("2");
    check(decoder.feed(pair, &packets, &error), "accept coalesced frames");
    check(packets.size() == 3, "decode both coalesced frames");
    double value = 0.0;
    check(orbit::parseReading("22.75", &value) && std::abs(value - 22.75) < 1e-9,
          "parse numeric reading");
    check(!orbit::parseReading("nan", &value), "reject non-finite reading");
    QVector<double> baseline(12, 20.0);
    check(orbit::isAnomaly(baseline, 27.0), "detect spike after stable baseline");
    check(!orbit::isAnomaly(baseline, 20.1), "accept normal reading");
    QByteArray bad;
    bad.append(char(0)); bad.append(char(0)); bad.append(char(0x10)); bad.append(char(1));
    check(!decoder.feed(bad, &packets, &error), "reject frame above configured limit");
    std::cout << "All telemetry checks passed\n";
}
