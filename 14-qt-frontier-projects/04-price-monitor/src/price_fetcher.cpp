#include "price_fetcher.h"

#include "price_parser.h"

#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QUrl>

namespace price_monitor
{

PriceFetcher::PriceFetcher(QObject* parent) : QObject(parent), m_manager(new QNetworkAccessManager(this))
{
}

auto PriceFetcher::fetch(const ProductRecord& product) -> void
{
    if (product.id <= 0 || m_inFlight.contains(product.id))
    {
        return;
    }

    const QUrl url(product.canonicalUrl);
    if (!url.isValid())
    {
        PriceResult result;
        result.checkedAt = QDateTime::currentDateTime();
        result.error = QStringLiteral("标准链接无效");
        emit finished(product.id, result);
        return;
    }

    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::UserAgentHeader,
                      QStringLiteral("PriceMonitor/0.1 (Qt; public-page reader)"));
    request.setRawHeader("Accept", "text/html,application/xhtml+xml");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute,
                         QNetworkRequest::NoLessSafeRedirectPolicy);
    QNetworkReply* reply = m_manager->get(request);
    reply->setProperty("productId", product.id);
    m_inFlight.insert(product.id);
    connect(reply, &QNetworkReply::finished, this, [this, reply] { onFinished(reply); });
}

auto PriceFetcher::cancelAll() -> void
{
    const auto replies = m_manager->findChildren<QNetworkReply*>();
    for (QNetworkReply* reply : replies)
    {
        reply->abort();
    }
}

auto PriceFetcher::onFinished(QNetworkReply* reply) -> void
{
    const int productId = reply->property("productId").toInt();
    m_inFlight.remove(productId);

    PriceResult result;
    result.checkedAt = QDateTime::currentDateTime();
    if (reply->error() != QNetworkReply::NoError)
    {
        result.error = reply->errorString();
    }
    else
    {
        result = parsePagePrice(reply->readAll());
    }
    reply->deleteLater();
    emit finished(productId, result);
}

} // namespace price_monitor
