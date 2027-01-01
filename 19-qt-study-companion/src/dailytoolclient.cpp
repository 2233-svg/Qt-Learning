#include "dailytoolclient.h"

#include <QJsonArray>
#include <QJsonDocument>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QUrlQuery>

#include <cmath>
#include <utility>

namespace
{
constexpr qsizetype MaxReplyBytes = 1024 * 1024;

QString cleanField(QString value, qsizetype limit)
{
    for (QChar &character : value) {
        if (character.isNull() || character.isSpace()
            || character.category() == QChar::Other_Control
            || character.category() == QChar::Other_Format)
            character = u' ';
    }
    return value.simplified().left(limit);
}

QString finiteNumber(double value, int precision = 1)
{
    if (!std::isfinite(value))
        return QStringLiteral("—");
    if (value == 0)
        value = 0;
    return QString::number(value, 'f', precision);
}
}

DailyToolClient::DailyToolClient(QObject *parent)
    : DailyToolClient({QUrl(QStringLiteral("https://geocoding-api.open-meteo.com/v1/search")),
                       QUrl(QStringLiteral("https://api.open-meteo.com/v1/forecast")),
                       QUrl(QStringLiteral("https://zh.wikipedia.org/w/api.php"))}, parent)
{
}

DailyToolClient::DailyToolClient(const Endpoints &endpoints, QObject *parent)
    : QObject(parent),
      m_network(new QNetworkAccessManager(this)),
      m_endpoints(endpoints)
{
}

DailyToolClient::~DailyToolClient()
{
    cancel();
}

QUrl DailyToolClient::withQuery(const QUrl &base, const QList<QPair<QString, QString>> &parameters)
{
    QUrl url(base);
    QUrlQuery query(url);
    for (const auto &parameter : parameters)
        query.addQueryItem(parameter.first, parameter.second);
    url.setQuery(query);
    return url;
}

bool DailyToolClient::begin(const QString &activity)
{
    if (m_busy)
        return false;
    ++m_generation;
    m_busy = true;
    m_activity = activity;
    emit busyChanged();
    return true;
}

void DailyToolClient::requestJson(const QUrl &url, const Completed &completed)
{
    if (!m_busy || !url.isValid() || url.scheme().isEmpty())
        return finishFailure(tr("服务地址无效，暂时无法查询。"));

    QNetworkRequest request(url);
    request.setTransferTimeout(10000);
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    request.setRawHeader("Accept", "application/json");
    request.setRawHeader("User-Agent", "StudyCompanion/0.1 (https://github.com/2233-svg/Qt-Learning)");

    auto *reply = m_network->get(request);
    auto bytes = std::make_shared<QByteArray>();
    auto tooLarge = std::make_shared<bool>(false);
    const auto generation = m_generation;
    m_reply = reply;
    connect(reply, &QNetworkReply::readyRead, this, [reply, bytes, tooLarge] {
        *bytes += reply->readAll();
        if (bytes->size() > MaxReplyBytes) {
            *tooLarge = true;
            reply->abort();
        }
    });
    connect(reply, &QNetworkReply::finished, this,
            [this, reply, bytes, tooLarge, generation, completed] {
        reply->deleteLater();
        if (m_reply != reply || generation != m_generation || !m_busy)
            return;
        m_reply.clear();
        if (!*tooLarge && reply->error() == QNetworkReply::NoError)
            *bytes += reply->readAll();
        const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        if (*tooLarge || bytes->size() > MaxReplyBytes)
            return finishFailure(tr("服务返回的结果过大，已停止读取。"));
        if (reply->error() != QNetworkReply::NoError || status != 200)
            return finishFailure(tr("服务暂时无法返回数据。请检查网络后重试。"));
        QJsonParseError error;
        const auto document = QJsonDocument::fromJson(*bytes, &error);
        if (error.error != QJsonParseError::NoError || !document.isObject())
            return finishFailure(tr("服务返回的结果无法读取，请稍后重试。"));
        completed(document.object());
    });
}

void DailyToolClient::finishSuccess(const QString &answer)
{
    if (!m_busy)
        return;
    m_busy = false;
    m_activity.clear();
    m_reply.clear();
    ++m_generation;
    emit busyChanged();
    emit succeeded(answer);
}

void DailyToolClient::finishFailure(const QString &reason)
{
    if (!m_busy)
        return;
    const auto reply = m_reply;
    m_reply.clear();
    if (reply) {
        disconnect(reply, nullptr, this, nullptr);
        reply->abort();
        reply->deleteLater();
    }
    m_busy = false;
    m_activity.clear();
    ++m_generation;
    emit busyChanged();
    emit failed(reason);
}

void DailyToolClient::cancel()
{
    if (!m_busy)
        return;
    const auto reply = m_reply;
    m_reply.clear();
    if (reply) {
        disconnect(reply, nullptr, this, nullptr);
        reply->abort();
        reply->deleteLater();
    }
    m_busy = false;
    m_activity.clear();
    ++m_generation;
    emit busyChanged();
    emit canceled();
}

bool DailyToolClient::querySearch(const QString &keywords)
{
    const auto input = keywords.simplified();
    if (input.isEmpty() || input.size() > 180 || !begin(tr("正在搜索维基百科")))
        return false;
    const auto endpoint = withQuery(m_endpoints.wikipediaSearch, {
        {QStringLiteral("action"), QStringLiteral("query")},
        {QStringLiteral("list"), QStringLiteral("search")},
        {QStringLiteral("srsearch"), input},
        {QStringLiteral("srlimit"), QStringLiteral("5")},
        {QStringLiteral("format"), QStringLiteral("json")},
        {QStringLiteral("formatversion"), QStringLiteral("2")}
    });
    requestJson(endpoint, [this](const QJsonObject &response) {
        finishSuccess(searchAnswer(response));
    });
    return true;
}

bool DailyToolClient::queryWeather(const QString &place)
{
    const auto input = place.simplified();
    if (input.isEmpty() || input.size() > 180 || !begin(tr("正在查询天气")))
        return false;
    const auto endpoint = withQuery(m_endpoints.geocodingSearch, {
        {QStringLiteral("name"), input},
        {QStringLiteral("count"), QStringLiteral("1")},
        {QStringLiteral("language"), QStringLiteral("zh")},
        {QStringLiteral("format"), QStringLiteral("json")}
    });
    requestJson(endpoint, [this](const QJsonObject &response) {
        const auto locations = response.value(QStringLiteral("results")).toArray();
        if (locations.isEmpty())
            return finishFailure(tr("没找到这个城市。请试试城市全名或拼音。"));
        const auto location = locations.first().toObject();
        const auto latitude = location.value(QStringLiteral("latitude"));
        const auto longitude = location.value(QStringLiteral("longitude"));
        if (!latitude.isDouble() || !longitude.isDouble()
            || !std::isfinite(latitude.toDouble()) || !std::isfinite(longitude.toDouble()))
            return finishFailure(tr("未能确认城市坐标，请换一个城市名称。"));

        const auto forecastEndpoint = withQuery(m_endpoints.weatherForecast, {
            {QStringLiteral("latitude"), finiteNumber(latitude.toDouble(), 5)},
            {QStringLiteral("longitude"), finiteNumber(longitude.toDouble(), 5)},
            {QStringLiteral("current"),
             QStringLiteral("temperature_2m,apparent_temperature,relative_humidity_2m,precipitation,wind_speed_10m")},
            {QStringLiteral("timezone"), QStringLiteral("auto")}
        });
        requestJson(forecastEndpoint, [this, location](const QJsonObject &forecast) {
            const auto current = forecast.value(QStringLiteral("current")).toObject();
            if (!current.value(QStringLiteral("temperature_2m")).isDouble()
                || !std::isfinite(current.value(QStringLiteral("temperature_2m")).toDouble()))
                return finishFailure(tr("该城市当前的天气数据不可用。"));
            finishSuccess(weatherAnswer(location, forecast));
        });
    });
    return true;
}

QString DailyToolClient::weatherAnswer(const QJsonObject &location, const QJsonObject &forecast)
{
    const auto name = cleanField(location.value(QStringLiteral("name")).toString(), 80);
    const auto country = cleanField(location.value(QStringLiteral("country")).toString(), 80);
    const auto current = forecast.value(QStringLiteral("current")).toObject();
    const auto time = cleanField(current.value(QStringLiteral("time")).toString(), 64);
    auto place = name.isEmpty() ? tr("未知地点") : name;
    if (!country.isEmpty())
        place += QStringLiteral(" · ") + country;
    const auto temperature = finiteNumber(current.value(QStringLiteral("temperature_2m")).toDouble());
    const auto apparent = finiteNumber(current.value(QStringLiteral("apparent_temperature")).toDouble());
    const auto humidity = finiteNumber(current.value(QStringLiteral("relative_humidity_2m")).toDouble(), 0);
    const auto precipitation = finiteNumber(current.value(QStringLiteral("precipitation")).toDouble());
    const auto wind = finiteNumber(current.value(QStringLiteral("wind_speed_10m")).toDouble());
    return tr("%1%2\n气温 %3 °C，体感 %4 °C，湿度 %5%，降水 %6 mm，风速 %7 km/h。\n数据来源 Open-Meteo")
        .arg(place, time.isEmpty() ? QString() : QStringLiteral(" · ") + time, temperature, apparent,
             humidity, precipitation, wind);
}

QString DailyToolClient::searchAnswer(const QJsonObject &response)
{
    QStringList results;
    const auto rows = response.value(QStringLiteral("query")).toObject()
                          .value(QStringLiteral("search")).toArray();
    for (const auto &result : rows) {
        const auto page = result.toObject();
        const auto id = page.value(QStringLiteral("pageid")).toInteger();
        const auto title = cleanField(page.value(QStringLiteral("title")).toString(), 120);
        if (id > 0 && !title.isEmpty())
            results.append(tr("• %1\nhttps://zh.wikipedia.org/?curid=%2").arg(title).arg(id));
    }
    return results.isEmpty() ? tr("维基百科没有找到匹配条目。")
                             : results.join(QStringLiteral("\n\n"));
}
