#include "modelclient.h"

#include <QHostAddress>
#include <QJsonDocument>
#include <QJsonObject>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QStringList>

namespace
{
constexpr qsizetype MaxResponseBytes = 1024 * 1024;
constexpr qsizetype MaxPublicPrefix = 640;
constexpr int RequestTimeoutMs = 90'000;

bool usesResponses(const QUrl &url)
{
    return url.path().endsWith(QStringLiteral("/responses"));
}

QString serverMessage(const QJsonObject &body, const QString &apiKey)
{
    QString message = body.value(QStringLiteral("error")).toObject()
                          .value(QStringLiteral("message")).toString();
    if (message.isEmpty())
        message = body.value(QStringLiteral("error")).toString();
    if (!apiKey.isEmpty())
        message.replace(apiKey, QStringLiteral("••••"));
    return message.simplified().left(350);
}

QJsonObject responsesRequest(const QString &model, const QJsonArray &messages)
{
    QJsonArray input;
    QStringList instructions;
    for (const QJsonValue &entry : messages) {
        const QJsonObject message = entry.toObject();
        const QString role = message.value(QStringLiteral("role")).toString();
        const QString text = message.value(QStringLiteral("content")).toString();
        if (role == QStringLiteral("system")) {
            instructions.append(text);
        } else {
            const QString type = role == QStringLiteral("assistant")
                ? QStringLiteral("output_text") : QStringLiteral("input_text");
            const QJsonObject content{{QStringLiteral("type"), type}, {QStringLiteral("text"), text}};
            input.append(QJsonObject{{QStringLiteral("type"), QStringLiteral("message")},
                                     {QStringLiteral("role"), role},
                                     {QStringLiteral("content"), QJsonArray{content}}});
        }
    }

    return {{QStringLiteral("model"), model},
            {QStringLiteral("instructions"), instructions.join(QStringLiteral("\n\n"))},
            {QStringLiteral("input"), input},
            {QStringLiteral("stream"), true},
            {QStringLiteral("store"), false}};
}

QString responsesText(const QJsonObject &body)
{
    QStringList messages;
    for (const QJsonValue &entry : body.value(QStringLiteral("output")).toArray()) {
        const auto message = entry.toObject();
        if (message.value(QStringLiteral("type")).toString() != QStringLiteral("message"))
            continue;
        QString text;
        for (const QJsonValue &part : message.value(QStringLiteral("content")).toArray()) {
            const auto content = part.toObject();
            const auto type = content.value(QStringLiteral("type")).toString();
            if (type == QStringLiteral("output_text"))
                text += content.value(QStringLiteral("text")).toString();
            else if (type == QStringLiteral("refusal"))
                text += content.value(QStringLiteral("refusal")).toString();
        }
        if (!text.isEmpty())
            messages.append(text);
    }
    return messages.join(QStringLiteral("\n\n")).trimmed();
}

QString completionText(const QJsonObject &body)
{
    const auto choices = body.value(QStringLiteral("choices")).toArray();
    if (choices.isEmpty())
        return {};
    return choices.at(0).toObject().value(QStringLiteral("message")).toObject()
        .value(QStringLiteral("content")).toString().trimmed();
}

}

ModelClient::ModelClient(QObject *parent) : QObject(parent)
{
    m_deadline.setSingleShot(true);
    connect(&m_deadline, &QTimer::timeout, this, [this] {
        abort(tr("模型请求超时，请稍后重试。"));
    });
}

QUrl ModelClient::endpointFor(const QString &baseUrl)
{
    QUrl url(baseUrl.trimmed(), QUrl::StrictMode);
    if (!url.isValid() || url.host().isEmpty() || !url.userInfo().isEmpty()
        || url.hasQuery() || url.hasFragment()
        || (url.scheme() != QStringLiteral("http") && url.scheme() != QStringLiteral("https")))
        return {};

    QString path = url.path();
    while (path.endsWith(u'/'))
        path.chop(1);
    url.setPath(path);
    if (!usesResponses(url) && !path.endsWith(QStringLiteral("/chat/completions")))
        url.setPath(path + QStringLiteral("/chat/completions"));
    return url;
}

bool ModelClient::canSendKeyTo(const QUrl &url)
{
    return url.scheme() == QStringLiteral("https")
        || url.host().compare(QStringLiteral("localhost"), Qt::CaseInsensitive) == 0
        || QHostAddress(url.host()).isLoopback();
}

bool ModelClient::busy() const
{
    return !m_reply.isNull();
}

void ModelClient::send(const QUrl &endpoint, const QString &model, const QString &apiKey,
                       const QJsonArray &messages)
{
    if (busy())
        return;

    const bool responses = usesResponses(endpoint);
    QNetworkRequest request(endpoint);
    request.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));
    request.setRawHeader("Accept", responses ? "text/event-stream, application/json" : "application/json");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    if (!apiKey.isEmpty())
        request.setRawHeader("Authorization", "Bearer " + apiKey.toUtf8());

    const QJsonObject payload = responses ? responsesRequest(model, messages) : QJsonObject{
        {QStringLiteral("model"), model},
        {QStringLiteral("messages"), messages},
        {QStringLiteral("stream"), false}
    };
    m_response.clear();
    m_eventData.clear();
    m_streamResult = {};
    m_eventOffset = 0;
    m_publicChars = 0;
    auto *reply = m_manager.post(request, QJsonDocument(payload).toJson(QJsonDocument::Compact));
    m_reply = reply;
    connect(reply, &QIODevice::readyRead, this, [this, reply, responses] {
        if (reply->bytesAvailable() > MaxResponseBytes - m_response.size()) {
            abort(tr("模型返回的数据超过 1 MiB。"));
            return;
        }
        m_response += reply->readAll();
        if (responses)
            readResponseEvents();
    });
    connect(reply, &QNetworkReply::finished, this, [this, reply, apiKey] {
        finish(reply, apiKey);
    });
    m_deadline.start(RequestTimeoutMs);
    emit busyChanged();
}

void ModelClient::readResponseEvents()
{
    qsizetype next;
    while ((next = m_response.indexOf('\n', m_eventOffset)) >= 0) {
        const auto line = m_response.mid(m_eventOffset, next - m_eventOffset).trimmed();
        m_eventOffset = next + 1;
        if (line.startsWith("data:")) {
            m_eventData.append(line.sliced(5).trimmed());
            m_eventData.append('\n');
        } else if (line.isEmpty() && !m_eventData.isEmpty()) {
            const auto event = QJsonDocument::fromJson(m_eventData).object();
            m_eventData.clear();
            const auto type = event.value(QStringLiteral("type")).toString();
            if (type == QStringLiteral("response.completed") || type == QStringLiteral("response.incomplete")
                || type == QStringLiteral("response.failed")) {
                m_streamResult = event.value(QStringLiteral("response")).toObject();
            } else if (type == QStringLiteral("error")) {
                m_streamResult = {{QStringLiteral("error"), event}};
            } else if (type == QStringLiteral("response.output_text.delta")
                       && m_publicChars < MaxPublicPrefix) {
                const auto delta = event.value(QStringLiteral("delta")).toString().left(MaxPublicPrefix - m_publicChars);
                m_publicChars += delta.size();
                if (!delta.isEmpty())
                    emit publicOutput(delta);
            }
        }
    }
}

void ModelClient::cancel()
{
    abort(tr("已取消请求。"), true);
}

void ModelClient::abort(const QString &reason, bool canceled)
{
    if (!m_reply)
        return;
    auto *reply = m_reply.data();
    m_reply.clear();
    m_response.clear();
    m_deadline.stop();
    disconnect(reply, nullptr, this, nullptr);
    reply->abort();
    reply->deleteLater();
    emit failed(reason, canceled);
    emit busyChanged();
}

void ModelClient::finish(QNetworkReply *reply, const QString &apiKey)
{
    if (reply->bytesAvailable() > MaxResponseBytes - m_response.size()) {
        abort(tr("模型返回的数据超过 1 MiB。"));
        return;
    }
    m_response += reply->readAll();
    const bool responses = usesResponses(reply->request().url());
    if (responses) {
        m_response.append("\n\n");
        readResponseEvents();
    }
    const auto body = m_streamResult.isEmpty() ? QJsonDocument::fromJson(m_response).object() : m_streamResult;
    m_deadline.stop();
    m_reply.clear();
    reply->deleteLater();
    m_response.clear();
    const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
    const QString detail = serverMessage(body, apiKey);
    if (status >= 300) {
        QString error = tr("模型服务返回 HTTP %1。").arg(status);
        if (status == 401 || status == 403)
            error = tr("模型服务拒绝了访问（HTTP %1），请检查 API Key 和模型权限。").arg(status);
        else if (status >= 300 && status < 400)
            error = tr("模型地址发生重定向（HTTP %1），请填写最终的 API 地址。").arg(status);
        if (!detail.isEmpty())
            error += u'\n' + detail;
        emit failed(error);
    } else if (reply->error() != QNetworkReply::NoError) {
        emit failed(tr("无法连接模型服务：%1").arg(reply->errorString()));
    } else if (!detail.isEmpty()) {
        emit failed(detail);
    } else {
        const QString content = responses ? responsesText(body) : completionText(body);
        if (content.isEmpty()) {
            emit failed(tr("模型返回了空回复或不兼容的格式，请检查模型名称和 API 地址。"));
        } else {
            const QJsonObject usage = body.value(QStringLiteral("usage")).toObject();
            if (!usage.isEmpty()) {
                const int inputTokens = usage.contains(QStringLiteral("input_tokens"))
                    ? usage.value(QStringLiteral("input_tokens")).toInt()
                    : usage.value(QStringLiteral("prompt_tokens")).toInt();
                const int outputTokens = usage.contains(QStringLiteral("output_tokens"))
                    ? usage.value(QStringLiteral("output_tokens")).toInt()
                    : usage.value(QStringLiteral("completion_tokens")).toInt();
                const int totalTokens = usage.contains(QStringLiteral("total_tokens"))
                    ? usage.value(QStringLiteral("total_tokens")).toInt()
                    : inputTokens + outputTokens;
                emit tokenUsageReceived(inputTokens, outputTokens, totalTokens);
            }
            emit succeeded(content);
        }
    }
    emit busyChanged();
}
