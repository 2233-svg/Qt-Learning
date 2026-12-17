#include "price_parser.h"

#include <QRegularExpression>

namespace price_monitor
{
namespace
{

auto firstMatch(const QString& text, const QRegularExpression& expression) -> QString
{
    const auto match = expression.match(text);
    return match.hasMatch() ? match.captured(1) : QString{};
}

auto priceFromText(const QString& value) -> double
{
    QString normalized = value;
    normalized.remove(QLatin1Char(','));
    bool ok = false;
    const double result = normalized.toDouble(&ok);
    return ok && result >= 0.01 && result <= 100000000.0 ? result : -1.0;
}

} // namespace

auto parsePagePrice(const QByteArray& body) -> PriceResult
{
    const QString html = QString::fromUtf8(body);
    PriceResult result;
    result.checkedAt = QDateTime::currentDateTime();

    result.title = firstMatch(
        html, QRegularExpression(QStringLiteral(
            R"(<meta[^>]+(?:property|name)=["']og:title["'][^>]+content=["']([^"']+))"),
                                  QRegularExpression::CaseInsensitiveOption));
    if (result.title.isEmpty())
    {
        result.title = firstMatch(html, QRegularExpression(
                                           QStringLiteral(R"(<title[^>]*>([^<]+)</title>)"),
                                           QRegularExpression::CaseInsensitiveOption));
    }

    const QStringList patterns = {
        QStringLiteral(R"(<meta[^>]+itemprop=["']price["'][^>]+content=["']([0-9]+(?:\.[0-9]+)?))"),
        QStringLiteral(R"(<meta[^>]+(?:property|name)=["']product:price:amount["'][^>]+content=["']([0-9]+(?:\.[0-9]+)?))"),
        QStringLiteral(R"("price"\s*:\s*"?([0-9]+(?:\.[0-9]+)?))"),
        QStringLiteral(R"((?:¥|￥)\s*([0-9]+(?:\.[0-9]+)?))"),
    };

    for (const QString& pattern : patterns)
    {
        const QString value = firstMatch(html, QRegularExpression(pattern,
                                                                   QRegularExpression::CaseInsensitiveOption));
        const double price = priceFromText(value);
        if (price >= 0.0)
        {
            result.success = true;
            result.price = price;
            return result;
        }
    }

    if (html.contains(QStringLiteral("验证码")) || html.contains(QStringLiteral("安全验证")) ||
        html.contains(QStringLiteral("captcha"), Qt::CaseInsensitive))
    {
        result.error = QStringLiteral("页面要求完成验证，无法读取价格");
    }
    else
    {
        result.error = QStringLiteral("页面中没有找到公开价格字段");
    }
    return result;
}

} // namespace price_monitor
