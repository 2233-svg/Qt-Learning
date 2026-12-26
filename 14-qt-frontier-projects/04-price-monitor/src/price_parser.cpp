#include "price_parser.h"

#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonValue>
#include <QRegularExpression>
#include <QStringList>
#include <QTextDocumentFragment>

#include <algorithm>
#include <cmath>

namespace price_monitor
{
namespace
{

auto firstMatch(const QString& text, const QRegularExpression& expression) -> QString
{
    const auto match = expression.match(text);
    return match.hasMatch() ? match.captured(1) : QString{};
}

auto attributeValue(const QString& tag, const QString& attribute) -> QString
{
    const QRegularExpression expression(
        QStringLiteral("\\b%1\\s*=\\s*['\\\"]([^'\\\"]*)['\\\"]")
            .arg(QRegularExpression::escape(attribute)),
        QRegularExpression::CaseInsensitiveOption);
    return firstMatch(tag, expression);
}

auto parseAmount(QString value) -> double
{
    value = QTextDocumentFragment::fromHtml(value).toPlainText();
    value.remove(QLatin1Char(','));
    const QRegularExpression amountExpression(QStringLiteral(R"(([0-9]+(?:[.][0-9]{1,2})?))"));
    const QString amount = firstMatch(value, amountExpression);
    bool ok = false;
    const double parsed = amount.toDouble(&ok);
    return ok && std::isfinite(parsed) && parsed >= 0.01 && parsed <= 100000000.0
               ? parsed
               : -1.0;
}

auto isProductType(const QJsonValue& type) -> bool
{
    if (type.isString())
    {
        return type.toString().compare(QStringLiteral("Product"), Qt::CaseInsensitive) == 0;
    }
    if (type.isArray())
    {
        for (const QJsonValue& entry : type.toArray())
        {
            if (isProductType(entry))
                return true;
        }
    }
    return false;
}

auto offerPrice(const QJsonValue& offers) -> double
{
    if (offers.isArray())
    {
        QVector<double> prices;
        for (const QJsonValue& offer : offers.toArray())
        {
            const double price = offerPrice(offer);
            if (price > 0.0)
                prices.append(price);
        }
        return prices.isEmpty() ? -1.0 : *std::min_element(prices.begin(), prices.end());
    }
    if (!offers.isObject())
        return -1.0;

    const QJsonObject offer = offers.toObject();
    double price = parseAmount(offer.value(QStringLiteral("price")).toVariant().toString());
    if (price > 0.0)
        return price;
    price = parseAmount(offer.value(QStringLiteral("lowPrice")).toVariant().toString());
    if (price > 0.0)
        return price;
    return offerPrice(offer.value(QStringLiteral("offers")));
}

auto jsonLdProductPrice(const QJsonValue& value) -> double
{
    if (value.isArray())
    {
        for (const QJsonValue& entry : value.toArray())
        {
            const double price = jsonLdProductPrice(entry);
            if (price > 0.0)
                return price;
        }
        return -1.0;
    }
    if (!value.isObject())
        return -1.0;

    const QJsonObject object = value.toObject();
    if (isProductType(object.value(QStringLiteral("@type"))))
    {
        const double price = offerPrice(object.value(QStringLiteral("offers")));
        if (price > 0.0)
            return price;
    }

    const QStringList keys = object.keys();
    for (const QString& key : keys)
    {
        const QJsonValue child = object.value(key);
        if (child.isObject() || child.isArray())
        {
            const double price = jsonLdProductPrice(child);
            if (price > 0.0)
                return price;
        }
    }
    return -1.0;
}

auto priceFromJsonLd(const QString& html) -> double
{
    const QRegularExpression scriptExpression(
        QStringLiteral("<script[^>]*>(.*?)</script>"),
        QRegularExpression::CaseInsensitiveOption | QRegularExpression::DotMatchesEverythingOption);
    auto match = scriptExpression.globalMatch(html);
    while (match.hasNext())
    {
        const auto scriptMatch = match.next();
        const QString script = scriptMatch.captured(0);
        const int tagEnd = script.indexOf(QLatin1Char('>'));
        const QString openingTag = tagEnd >= 0 ? script.left(tagEnd + 1) : QString{};
        if (attributeValue(openingTag, QStringLiteral("type"))
                .compare(QStringLiteral("application/ld+json"), Qt::CaseInsensitive) != 0)
        {
            continue;
        }

        QJsonParseError error;
        const QJsonDocument document = QJsonDocument::fromJson(scriptMatch.captured(1).toUtf8(), &error);
        if (error.error != QJsonParseError::NoError)
            continue;
        const QJsonValue root = document.isArray() ? QJsonValue(document.array())
                                                   : QJsonValue(document.object());
        const double price = jsonLdProductPrice(root);
        if (price > 0.0)
            return price;
    }
    return -1.0;
}

auto metaContent(const QString& html, const QString& keyAttribute, const QString& keyValue)
    -> QString
{
    const QRegularExpression tagExpression(QStringLiteral(R"(<meta\b[^>]*>)"),
                                           QRegularExpression::CaseInsensitiveOption);
    auto match = tagExpression.globalMatch(html);
    while (match.hasNext())
    {
        const QString tag = match.next().captured(0);
        if (attributeValue(tag, keyAttribute).compare(keyValue, Qt::CaseInsensitive) == 0)
            return attributeValue(tag, QStringLiteral("content"));
    }
    return {};
}

auto couponAmount(const QString& visibleText, double price) -> double
{
    const QRegularExpression thresholdCoupon(
        QStringLiteral(R"(满\s*([0-9,]+(?:\.[0-9]{1,2})?)\s*元?\s*减\s*([0-9,]+(?:\.[0-9]{1,2})?)\s*元?)"));
    const auto thresholdMatch = thresholdCoupon.match(visibleText);
    if (thresholdMatch.hasMatch())
    {
        const double threshold = parseAmount(thresholdMatch.captured(1));
        const double discount = parseAmount(thresholdMatch.captured(2));
        if (threshold > 0.0 && discount > 0.0 && price >= threshold && discount < price)
            return discount;
    }

    const QString simpleCoupon = firstMatch(
        visibleText,
        QRegularExpression(QStringLiteral(
            R"((?:优惠券|店铺券|商品券|立减|券减)[^\d¥￥]{0,10}[¥￥]?\s*([0-9,]+(?:\.[0-9]{1,2})?)\s*元)")));
    const double discount = parseAmount(simpleCoupon);
    return discount > 0.0 && discount < price ? discount : 0.0;
}

auto isOldPriceContext(const QString& context) -> bool
{
    static const QStringList oldPriceTerms = {
        QStringLiteral("原价"), QStringLiteral("划线"), QStringLiteral("参考价"),
        QStringLiteral("建议零售价"), QStringLiteral("marketprice"), QStringLiteral("oldprice"),
    };
    for (const QString& term : oldPriceTerms)
    {
        if (context.contains(term, Qt::CaseInsensitive))
            return true;
    }
    return false;
}

auto candidateRank(const PriceCandidate& candidate) -> int
{
    const QString context = candidate.context.toCaseFolded();
    if (context.contains(QStringLiteral("到手")) || context.contains(QStringLiteral("券后")) ||
        context.contains(QStringLiteral("活动价")) || context.contains(QStringLiteral("秒杀")) ||
        context.contains(QStringLiteral("优惠价")))
    {
        return 4;
    }
    if (context.contains(QStringLiteral("拼单")))
        return 3;
    if (candidate.machineReadable)
        return 3;
    if (context.contains(QStringLiteral("price")) || context.contains(QStringLiteral("价格")))
        return 2;
    return 1;
}

auto setSuccess(PriceResult& result, double price, PriceConfidence confidence,
                const QString& source, const QString& visibleText) -> void
{
    result.success = true;
    result.price = price;
    result.confidence = confidence;
    result.source = source;
    const bool couponAlreadyApplied = source.contains(QStringLiteral("券后")) ||
                                      source.contains(QStringLiteral("到手"));
    result.coupon = couponAlreadyApplied ? 0.0 : couponAmount(visibleText, price);
    if (confidence == PriceConfidence::Low)
    {
        result.warning = QStringLiteral("仅从页面普通文本识别到价格，提醒和预测会降低可信度");
    }
}

} // namespace

auto parsePagePrice(const QByteArray& body) -> PriceResult
{
    PricePageSnapshot snapshot;
    snapshot.html = body;
    return parsePagePrice(snapshot);
}

auto parsePagePrice(const PricePageSnapshot& snapshot) -> PriceResult
{
    const QString html = QString::fromUtf8(snapshot.html);
    const QString visibleText = snapshot.visibleText;
    PriceResult result;
    result.checkedAt = QDateTime::currentDateTime();

    result.title = snapshot.title.trimmed();
    if (result.title.isEmpty())
        result.title = metaContent(html, QStringLiteral("property"), QStringLiteral("og:title"));
    if (result.title.isEmpty())
        result.title = metaContent(html, QStringLiteral("name"), QStringLiteral("og:title"));
    if (result.title.isEmpty())
    {
        result.title = firstMatch(
            html, QRegularExpression(QStringLiteral(R"(<title[^>]*>([^<]+)</title>)"),
                                     QRegularExpression::CaseInsensitiveOption));
    }
    result.title = QTextDocumentFragment::fromHtml(result.title).toPlainText().trimmed();

    const bool detailOnly = requiresDetailPrice(snapshot.platform);
    if (snapshot.accessIssue == QLatin1String("login"))
    {
        result.error = QStringLiteral("商品详情需要登录，请在账号网页登录后重试");
        return result;
    }
    if (snapshot.accessIssue == QLatin1String("verification"))
    {
        result.error = QStringLiteral("页面要求完成验证，请在账号网页完成后重试");
        return result;
    }
    if (snapshot.accessIssue == QLatin1String("different-page"))
    {
        result.error = QStringLiteral("链接打开后未到达对应商品详情，请在账号网页确认链接");
        return result;
    }

    QVector<PriceCandidate> candidates;
    static const QRegularExpression singleAmount(
        QStringLiteral(R"(^\s*[¥￥]?\s*[0-9]+(?:,[0-9]{3})*(?:\.[0-9]{1,2})?\s*(?:元)?\s*$)"));
    for (const PriceCandidate& candidate : snapshot.candidates)
    {
        if (candidate.struckThrough || isOldPriceContext(candidate.context))
            continue;
        if (detailOnly && !singleAmount.match(candidate.value).hasMatch())
            continue;
        const double price = parseAmount(candidate.value);
        if (price > 0.0)
            candidates.append(candidate);
    }
    std::stable_sort(candidates.begin(), candidates.end(),
                     [](const PriceCandidate& left, const PriceCandidate& right)
                     { return candidateRank(left) > candidateRank(right); });
    if (!candidates.isEmpty())
    {
        const PriceCandidate& candidate = candidates.first();
        const PriceConfidence confidence = candidate.machineReadable ? PriceConfidence::High
                                                                       : PriceConfidence::Medium;
        setSuccess(result, parseAmount(candidate.value), confidence,
                   candidate.context.isEmpty() ? QStringLiteral("页面价格元素")
                                               : candidate.context.left(80),
                   visibleText);
        return result;
    }

    if (detailOnly)
    {
        result.error = QStringLiteral("未找到可确认的商品详情价，请打开详情并确认规格或登录状态");
        return result;
    }

    const double jsonLdPrice = priceFromJsonLd(html);
    if (jsonLdPrice > 0.0)
    {
        setSuccess(result, jsonLdPrice, PriceConfidence::High,
                   QStringLiteral("JSON-LD 商品报价"), visibleText);
        return result;
    }

    const QString itempropPrice = metaContent(html, QStringLiteral("itemprop"),
                                              QStringLiteral("price"));
    const double microdataPrice = parseAmount(itempropPrice);
    if (microdataPrice > 0.0)
    {
        setSuccess(result, microdataPrice, PriceConfidence::High,
                   QStringLiteral("商品结构化价格"), visibleText);
        return result;
    }

    const QString productPrice = metaContent(html, QStringLiteral("property"),
                                             QStringLiteral("product:price:amount"));
    const double metaPrice = parseAmount(productPrice);
    if (metaPrice > 0.0)
    {
        setSuccess(result, metaPrice, PriceConfidence::Medium,
                   QStringLiteral("商品价格元数据"), visibleText);
        return result;
    }

    const QRegularExpression salePriceExpression(
        QStringLiteral(
            R"((?:券后价|到手价|活动价|秒杀价|优惠价|促销价|当前价)[^\d¥￥]{0,12}[¥￥]?\s*([0-9,]+(?:\.[0-9]{1,2})?))"),
        QRegularExpression::CaseInsensitiveOption);
    const QRegularExpressionMatch salePriceMatch = salePriceExpression.match(visibleText);
    const QString salePrice = salePriceMatch.hasMatch() ? salePriceMatch.captured(1) : QString{};
    const double labeledPrice = parseAmount(salePrice);
    if (labeledPrice > 0.0)
    {
        const QString matchedLabel = salePriceMatch.captured(0);
        const QString source = matchedLabel.contains(QStringLiteral("券后价"))
                                   ? QStringLiteral("页面券后价")
                               : matchedLabel.contains(QStringLiteral("到手价"))
                                   ? QStringLiteral("页面到手价")
                                   : QStringLiteral("页面标注的促销价");
        setSuccess(result, labeledPrice, PriceConfidence::Medium,
                   source, visibleText);
        return result;
    }

    const QString plainPrice = firstMatch(
        visibleText,
        QRegularExpression(QStringLiteral(R"([¥￥]\s*([0-9,]+(?:\.[0-9]{1,2})?))")));
    const double textPrice = parseAmount(plainPrice);
    if (textPrice > 0.0)
    {
        setSuccess(result, textPrice, PriceConfidence::Low,
                   QStringLiteral("普通页面文本"), visibleText);
        return result;
    }

    const QString pageText = visibleText + html;
    if (pageText.contains(QStringLiteral("验证码")) ||
        pageText.contains(QStringLiteral("安全验证")) ||
        pageText.contains(QStringLiteral("captcha"), Qt::CaseInsensitive))
    {
        result.error = QStringLiteral("页面要求完成验证，无法读取价格");
    }
    else
    {
        result.error = QStringLiteral("没有找到可信的商品价格字段");
    }
    return result;
}

} // namespace price_monitor
