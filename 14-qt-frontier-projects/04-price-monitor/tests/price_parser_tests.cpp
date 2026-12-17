#include "price_parser.h"

#include <QCoreApplication>

#include <cmath>
#include <iostream>

auto main(int argc, char* argv[]) -> int
{
    QCoreApplication app(argc, argv);
    const QByteArray body = R"(<html><head><title>Sample item</title>
        <meta itemprop="price" content="1299.50"></head><body></body></html>)";
    const auto parsed = price_monitor::parsePagePrice(body);
    if (!parsed.success || std::abs(parsed.price - 1299.50) > 0.001 ||
        parsed.title != QStringLiteral("Sample item"))
    {
        std::cerr << "Public page price parse failed\n";
        return 1;
    }

    const auto blocked = price_monitor::parsePagePrice(QByteArray("<html>安全验证 captcha</html>"));
    if (blocked.success || !blocked.error.contains(QStringLiteral("验证")))
    {
        std::cerr << "Verification page was not reported\n";
        return 1;
    }
    return 0;
}
