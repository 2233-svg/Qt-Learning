#include "price_parser.h"

#include <QJsonArray>
#include <QJsonDocument>

namespace price_monitor
{

auto requiresDetailPrice(Platform platform) -> bool
{
    return platform == Platform::Taobao || platform == Platform::Pinduoduo || platform == Platform::Jd;
}

auto detailPriceScript(const ProductRecord& product) -> QString
{
    const QJsonObject options{
        {QStringLiteral("pdd"), product.platform == Platform::Pinduoduo},
        {QStringLiteral("jd"), product.platform == Platform::Jd},
        {QStringLiteral("goodsId"), product.productId},
        {QStringLiteral("skuId"), product.skuId},
    };
    return QString::fromUtf8(R"JS((options => {
        const page = {title: document.title, candidates: []};
        const state = options.pdd ? window.rawData?.store?.initDataObj : null;
        const loginRoute = /(^|\.)login\./i.test(location.hostname)
            || /^\/(?:login(?:\.html)?|member\/login)(?:\/|$)/i.test(location.pathname);
        const verificationRoute = /\/(?:_____tmd_____\/|captcha(?:\/|$)|verify(?:\/|$))/i.test(location.pathname);
        if (verificationRoute || /^(安全验证|访问验证|验证码|滑块验证|京东验证)/.test(page.title)) {
            page.accessIssue = 'verification';
            return JSON.stringify(page);
        }
        if (loginRoute || state?.needLogin === true || /^(请登录|账号登录|淘宝网\s*[-–]?\s*登录|拼多多登录)/.test(page.title)) {
            page.accessIssue = 'login';
            return JSON.stringify(page);
        }

        const selectors = options.pdd
            ? '#goodsPrice,[data-testid="goods-price"],[class*=goodsPrice i],[class*=goods-price i],'
              + '[class*=groupPrice i],[class*=group-price i],[class*=priceAmount i]'
            : options.jd
            ? '#summary-price .p-price,#summary-price .price,#J-summary-price .price,'
              + '[class*=priceWrap] [class*=priceValue],[class*=priceWrap] [class*=priceNum]'
            : '#J_PromoPrice,#J_StrPrice,[class*="Price--priceText"],[class*="Price--price"],'
              + '[class*="PriceContainer"],[class*="PriceInfo"],[data-testid="item-price"]';
        const excluded = /recommend|similar|related|searchresult|old.?price|origin(?:al)?.?price|price.?(old|origin)|reference.?price|market.?price|coupon.?amount|discount.?amount|subtitle/i;
        const exactAmount = /^\s*(?:[¥￥]\s*)?(\d+(?:,\d{3})*(?:\s*\.\s*\d{1,2})?)\s*(?:元)?\s*$/;
        const label = '券后价|到手价|活动价|当前价|商品价|拼单价|单买价|发起拼单|单独购买';
        const withLabel = new RegExp('^\\s*(' + label + ')\\s*[:：]?\\s*(.*?)\\s*$', 's');
        const afterAmount = new RegExp('^\\s*(.*?)\\s*(' + label + ')\\s*$', 's');
        const qualifiers = /原价|划线|参考价|预估|预计|订金|定金|首付|每期|最低|起\s*$/;
        for (const element of Array.from(document.querySelectorAll(selectors)).slice(0, 100)) {
            const style = getComputedStyle(element);
            if (!element.getClientRects().length || style.visibility !== 'visible'
                || element.closest('del,s,strike,[aria-hidden="true"]')) continue;
            let ignored = false;
            for (let node = element; node && node !== document.body; node = node.parentElement) {
                if (excluded.test(node.id + ' ' + node.className)
                    || getComputedStyle(node).textDecorationLine.includes('line-through')) {
                    ignored = true;
                    break;
                }
            }
            if (ignored) continue;
            const text = (element.innerText || '').replace(/\s+/g, ' ').trim();
            // A numeric child alone can hide a qualifier or the upper bound shown in its price block.
            const parentText = (element.parentElement?.innerText || '').replace(/\s+/g, ' ').trim();
            const blockText = parentText.length <= 48 ? parentText : '';
            if (qualifiers.test(text) || qualifiers.test(blockText)
                || /\d\s*(?:[-~～—至])\s*[¥￥]?\s*\d/.test(blockText)) continue;
            const prefix = text.match(withLabel);
            const suffix = text.match(afterAmount);
            const shownLabel = prefix?.[1] || suffix?.[2] || blockText.match(withLabel)?.[1] || '';
            const amount = (prefix?.[2] || suffix?.[1] || text).match(exactAmount);
            if (!amount) continue;
            const platformName = options.pdd ? '拼多多' : options.jd ? '京东' : '淘宝/天猫';
            const context = platformName + '详情' + (shownLabel || '商品价');
            page.candidates.push({value: amount[1].replace(/\s/g, ''), context});
        }

        if (options.pdd && state && !page.candidates.length) {
            const goods = state.goods || state.goodsInfo || state.goodsDetail?.goods;
            const skus = state.skus || state.sku || goods?.skus;
            if (String(goods?.goods_id ?? goods?.goodsId ?? '') === options.goodsId && options.goodsId
                && Array.isArray(skus)) {
                const available = skus.filter(sku => sku && Number(sku.quantity ?? 1) > 0);
                const selected = options.skuId
                    ? available.filter(sku => String(sku.sku_id ?? sku.skuId ?? '') === options.skuId)
                    : available;
                const prices = selected.map(sku => String(sku.group_price ?? sku.groupPrice ?? ''));
                // The detail state's SKU group price is in integer fen.
                if (prices.length && /^\d{1,10}$/.test(prices[0])
                    && prices.every(price => price === prices[0])) {
                    page.candidates.push({value: (Number(prices[0]) / 100).toFixed(2),
                        context: '拼多多商品规格拼单价', machineReadable: true});
                }
            }
        }
        if (!page.candidates.length) {
            const message = (document.body?.innerText || '').slice(0, 3000);
            if (/请完成安全验证|请进行安全验证|滑动滑块完成验证/.test(message))
                page.accessIssue = 'verification';
            else if (/登录后查看(?:商品|价格)|请先登录(?:后再查看|以查看)/.test(message))
                page.accessIssue = 'login';
        }
        return JSON.stringify(page);
    })( )JS") + QString::fromUtf8(QJsonDocument(options).toJson(QJsonDocument::Compact))
           + QLatin1Char(')');
}

auto priceSnapshotFromJson(const QJsonObject& object, Platform platform) -> PricePageSnapshot
{
    PricePageSnapshot snapshot;
    snapshot.platform = platform;
    snapshot.title = object.value(QStringLiteral("title")).toString();
    snapshot.html = object.value(QStringLiteral("html")).toString().toUtf8();
    snapshot.visibleText = object.value(QStringLiteral("text")).toString();
    snapshot.accessIssue = object.value(QStringLiteral("accessIssue")).toString();
    for (const QJsonValue& entry : object.value(QStringLiteral("candidates")).toArray())
    {
        const QJsonObject candidate = entry.toObject();
        snapshot.candidates.append({candidate.value(QStringLiteral("value")).toString(),
                                    candidate.value(QStringLiteral("context")).toString(),
                                    candidate.value(QStringLiteral("struckThrough")).toBool(),
                                    candidate.value(QStringLiteral("machineReadable")).toBool()});
    }
    return snapshot;
}

} // namespace price_monitor
