#include "modelclient.h"

#include <QHostAddress>
#include <QJsonDocument>
#include <QJsonObject>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QStringList>
#include <algorithm>
#include <utility>

namespace
{
constexpr qsizetype MaxResponseBytes = 8 * 1024 * 1024;
constexpr qsizetype MaxPublicPrefix = 640;
constexpr qsizetype MaxReasoningChars = 32'000;
constexpr int RequestTimeoutMs = 180'000;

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

QJsonObject responsesRequest(const QString &model, const QJsonArray &messages,
                             const QString &reasoningEffort, int maxOutputTokens)
{
    QJsonArray input;
    QStringList instructions;
    for (const QJsonValue &entry : messages) {
        const QJsonObject message = entry.toObject();
        const QString role = message.value(QStringLiteral("role")).toString();
        const auto content = message.value(QStringLiteral("content"));
        if (role == QStringLiteral("system")) {
            instructions.append(content.toString());
        } else {
            const QString type = role == QStringLiteral("assistant")
                ? QStringLiteral("output_text") : QStringLiteral("input_text");
            QJsonArray parts;
            if (role == QStringLiteral("user") && content.isArray()) {
                for (const auto &value : content.toArray()) {
                    const auto part = value.toObject();
                    if (part.value(QStringLiteral("type")).toString() == QStringLiteral("image_url")) {
                        const auto image = part.value(QStringLiteral("image_url")).toObject();
                        parts.append(QJsonObject{{QStringLiteral("type"), QStringLiteral("input_image")},
                            {QStringLiteral("image_url"), image.value(QStringLiteral("url"))}});
                    } else {
                        parts.append(QJsonObject{{QStringLiteral("type"), type},
                            {QStringLiteral("text"), part.value(QStringLiteral("text")).toString()}});
                    }
                }
            } else {
                parts.append(QJsonObject{{QStringLiteral("type"), type}, {QStringLiteral("text"), content.toString()}});
            }
            input.append(QJsonObject{{QStringLiteral("type"), QStringLiteral("message")},
                                     {QStringLiteral("role"), role},
                                     {QStringLiteral("content"), parts}});
        }
    }

    QJsonObject request{{QStringLiteral("model"), model},
                        {QStringLiteral("instructions"), instructions.join(QStringLiteral("\n\n"))},
                        {QStringLiteral("input"), input},
                        {QStringLiteral("stream"), true},
                        {QStringLiteral("store"), false}};
    if (!reasoningEffort.isEmpty() && reasoningEffort != QStringLiteral("auto")) {
        QJsonObject reasoning{{QStringLiteral("effort"), reasoningEffort}};
        if (reasoningEffort != QStringLiteral("none"))
            reasoning.insert(QStringLiteral("summary"), QStringLiteral("auto"));
        request.insert(QStringLiteral("reasoning"), reasoning);
    }
    if (maxOutputTokens > 0)
        request.insert(QStringLiteral("max_output_tokens"), maxOutputTokens);
    return request;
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

QString reasoningDetailsText(const QJsonValue &value, bool trim = true)
{
    QStringList parts;
    for (const QJsonValue &entry : value.toArray()) {
        if (entry.isString()) {
            if (!entry.toString().isEmpty())
                parts.append(entry.toString());
            continue;
        }
        const auto detail = entry.toObject();
        const auto type = detail.value(QStringLiteral("type")).toString();
        QString text;
        if (type == QStringLiteral("reasoning.summary") || type.contains(QStringLiteral("summary")))
            text = detail.value(QStringLiteral("summary")).toString();
        if (text.isEmpty() && (type == QStringLiteral("reasoning.text")
                               || type.contains(QStringLiteral("text"))))
            text = detail.value(QStringLiteral("text")).toString();
        if (text.isEmpty() && detail.value(QStringLiteral("text")).isString())
            text = detail.value(QStringLiteral("text")).toString();
        if (!text.isEmpty())
            parts.append(text);
    }
    QString result = parts.join(QStringLiteral("\n\n"));
    return trim ? result.trimmed() : result;
}

QString reasoningValueText(const QJsonValue &value, bool trim = true)
{
    if (value.isString())
        return trim ? value.toString().trimmed() : value.toString();
    if (value.isArray())
        return reasoningDetailsText(value, trim);
    const auto object = value.toObject();
    QStringList parts;
    if (object.value(QStringLiteral("summary")).isArray())
        parts.append(reasoningDetailsText(object.value(QStringLiteral("summary")), trim));
    else if (object.value(QStringLiteral("summary")).isString())
        parts.append(object.value(QStringLiteral("summary")).toString());
    if (object.value(QStringLiteral("text")).isString())
        parts.append(object.value(QStringLiteral("text")).toString());
    if (object.value(QStringLiteral("content")).isString())
        parts.append(object.value(QStringLiteral("content")).toString());
    else if (object.value(QStringLiteral("content")).isArray())
        parts.append(reasoningDetailsText(object.value(QStringLiteral("content")), trim));
    parts.removeAll(QString());
    QString result = parts.join(QStringLiteral("\n\n"));
    return trim ? result.trimmed() : result;
}

QString reasoningFromMessage(const QJsonObject &message, bool trim = true)
{
    for (const auto key : {QStringLiteral("reasoning_content"), QStringLiteral("reasoning")}) {
        const QString text = reasoningValueText(message.value(key), trim);
        if (!text.isEmpty())
            return text;
    }
    return reasoningDetailsText(message.value(QStringLiteral("reasoning_details")), trim);
}

QString responsesReasoning(const QJsonObject &body)
{
    QStringList summaries;
    QStringList fallback;
    for (const QJsonValue &entry : body.value(QStringLiteral("output")).toArray()) {
        const auto item = entry.toObject();
        if (item.value(QStringLiteral("type")).toString() != QStringLiteral("reasoning"))
            continue;
        const QString summary = reasoningValueText(item.value(QStringLiteral("summary")));
        if (!summary.isEmpty())
            summaries.append(summary);
        const QString content = reasoningValueText(item.value(QStringLiteral("content")));
        if (!content.isEmpty())
            fallback.append(content);
    }
    return (summaries.isEmpty() ? fallback : summaries).join(QStringLiteral("\n\n")).trimmed();
}

QString completionReasoning(const QJsonObject &body)
{
    const auto choices = body.value(QStringLiteral("choices")).toArray();
    if (choices.isEmpty())
        return {};
    return reasoningFromMessage(choices.at(0).toObject()
                                    .value(QStringLiteral("message")).toObject());
}

QJsonObject tokenUsage(const QJsonObject &usage)
{
    const int inputTokens = usage.contains(QStringLiteral("input_tokens"))
        ? usage.value(QStringLiteral("input_tokens")).toInt()
        : usage.value(QStringLiteral("prompt_tokens")).toInt();
    const int outputTokens = usage.contains(QStringLiteral("output_tokens"))
        ? usage.value(QStringLiteral("output_tokens")).toInt()
        : usage.value(QStringLiteral("completion_tokens")).toInt();
    const int totalTokens = usage.contains(QStringLiteral("total_tokens"))
        ? usage.value(QStringLiteral("total_tokens")).toInt()
        : inputTokens + outputTokens;
    return {{QStringLiteral("input"), inputTokens},
            {QStringLiteral("output"), outputTokens},
            {QStringLiteral("total"), totalTokens}};
}

}

ModelClient::ModelClient(QObject *parent) : QObject(parent)
{
    m_deadline.setSingleShot(true);
    connect(&m_deadline, &QTimer::timeout, this, [this] {
        abort(tr("模型请求超时，请稍后重试。"));
    });
    m_probeDeadline.setSingleShot(true);
    connect(&m_probeDeadline, &QTimer::timeout, this, [this] {
        if (!m_probeReply)
            return;
        auto *reply = m_probeReply.data();
        m_probeReply.clear();
        disconnect(reply, nullptr, this, nullptr);
        reply->abort();
        reply->deleteLater();
        if (m_fetchingModels)
            emit modelsFetched({}, tr("获取模型列表超时，请检查服务地址和网络。"));
        else
            emit connectionTestFinished(tr("连接测试超时，请检查服务地址和网络。"), false);
        emit operationChanged();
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

bool ModelClient::isLocalEndpoint(const QUrl &url)
{
    return url.host().compare(QStringLiteral("localhost"), Qt::CaseInsensitive) == 0
        || QHostAddress(url.host()).isLoopback();
}

bool ModelClient::canSendKeyTo(const QUrl &url)
{
    return url.scheme() == QStringLiteral("https") || isLocalEndpoint(url);
}

bool ModelClient::busy() const
{
    return !m_reply.isNull();
}

bool ModelClient::operationBusy() const
{
    return !m_probeReply.isNull();
}

void ModelClient::testConnection(const QUrl &endpoint, const QString &model, const QString &apiKey)
{
    if (operationBusy())
        return;

    const bool responses = usesResponses(endpoint);
    QNetworkRequest request(endpoint);
    request.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));
    request.setRawHeader("Accept", "application/json");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    if (!apiKey.isEmpty())
        request.setRawHeader("Authorization", "Bearer " + apiKey.toUtf8());

    const QJsonObject payload = responses
        ? QJsonObject{{QStringLiteral("model"), model},
                      {QStringLiteral("input"), QStringLiteral("Reply with OK.")},
                      {QStringLiteral("stream"), false},
                      {QStringLiteral("store"), false},
                      {QStringLiteral("max_output_tokens"), 4}}
        : QJsonObject{{QStringLiteral("model"), model},
                      {QStringLiteral("messages"), QJsonArray{
                           QJsonObject{{QStringLiteral("role"), QStringLiteral("user")},
                                       {QStringLiteral("content"), QStringLiteral("Reply with OK.")}}}},
                      {QStringLiteral("stream"), false},
                      {QStringLiteral("max_tokens"), 4}};
    auto *reply = m_manager.post(request, QJsonDocument(payload).toJson(QJsonDocument::Compact));
    m_probeReply = reply;
    m_fetchingModels = false;
    m_probeDeadline.start(RequestTimeoutMs);
    connect(reply, &QNetworkReply::finished, this, [this, reply, apiKey] {
        if (m_probeReply != reply)
            return;
        m_probeDeadline.stop();
        m_probeReply.clear();
        const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        const auto body = QJsonDocument::fromJson(reply->readAll()).object();
        const QString detail = serverMessage(body, apiKey);
        QString result;
        bool succeeded = status >= 200 && status < 300 && reply->error() == QNetworkReply::NoError;
        if (succeeded) {
            result = tr("连接成功，模型已返回测试响应。%1")
                         .arg(detail.isEmpty() ? QString() : QStringLiteral(" ") + detail);
        } else if (status > 0) {
            result = tr("连接测试失败（HTTP %1）。%2").arg(status).arg(detail);
        } else {
            result = tr("无法连接模型服务：%1").arg(reply->errorString());
        }
        reply->deleteLater();
        emit connectionTestFinished(result, succeeded);
        emit operationChanged();
    });
    emit operationChanged();
}

void ModelClient::fetchModels(const QUrl &baseUrl, const QString &apiKey)
{
    if (operationBusy())
        return;

    QUrl modelsUrl = baseUrl;
    QString path = modelsUrl.path();
    while (path.endsWith(u'/'))
        path.chop(1);
    for (const QString &suffix : {QStringLiteral("/chat/completions"), QStringLiteral("/responses")}) {
        if (path.endsWith(suffix)) {
            path.chop(suffix.size());
            break;
        }
    }
    modelsUrl.setPath(path + QStringLiteral("/models"));

    QNetworkRequest request(modelsUrl);
    request.setRawHeader("Accept", "application/json");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    if (!apiKey.isEmpty())
        request.setRawHeader("Authorization", "Bearer " + apiKey.toUtf8());

    auto *reply = m_manager.get(request);
    m_probeReply = reply;
    m_fetchingModels = true;
    m_probeDeadline.start(RequestTimeoutMs);
    connect(reply, &QNetworkReply::finished, this, [this, reply, apiKey] {
        if (m_probeReply != reply)
            return;
        m_probeDeadline.stop();
        m_probeReply.clear();
        const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        const auto body = QJsonDocument::fromJson(reply->readAll()).object();
        const QString detail = serverMessage(body, apiKey);
        QStringList models;
        QString error;
        if (status >= 200 && status < 300 && reply->error() == QNetworkReply::NoError) {
            for (const auto &entry : body.value(QStringLiteral("data")).toArray()) {
                const QString id = entry.toObject().value(QStringLiteral("id")).toString().trimmed();
                if (!id.isEmpty() && !models.contains(id))
                    models.append(id);
            }
            if (models.isEmpty())
                error = tr("服务已连接，但没有返回可选模型。可手动填写模型 ID。%1")
                            .arg(detail.isEmpty() ? QString() : QStringLiteral(" ") + detail);
        } else if (status > 0) {
            error = tr("获取模型列表失败（HTTP %1）。%2").arg(status).arg(detail);
        } else {
            error = tr("无法连接模型服务：%1").arg(reply->errorString());
        }
        reply->deleteLater();
        emit modelsFetched(models, error);
        emit operationChanged();
    });
    emit operationChanged();
}

void ModelClient::send(const QUrl &endpoint, const QString &model, const QString &apiKey,
                       const QJsonArray &messages, const QString &reasoningEffort,
                       int maxOutputTokens, bool acceptBudgetTruncation)
{
    if (busy())
        return;

    const bool responses = usesResponses(endpoint);
    QNetworkRequest request(endpoint);
    request.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));
    request.setRawHeader("Accept", "text/event-stream, application/json");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    if (!apiKey.isEmpty())
        request.setRawHeader("Authorization", "Bearer " + apiKey.toUtf8());

    QJsonObject payload = responses ? responsesRequest(model, messages, reasoningEffort, maxOutputTokens) : QJsonObject{
        {QStringLiteral("model"), model},
        {QStringLiteral("messages"), messages},
        {QStringLiteral("stream"), true}
    };
    if (!responses && maxOutputTokens > 0)
        payload.insert(QStringLiteral("max_tokens"), maxOutputTokens);
    if (!responses && !reasoningEffort.isEmpty()
        && reasoningEffort != QStringLiteral("auto"))
        payload.insert(QStringLiteral("reasoning_effort"), reasoningEffort);
    m_response.clear();
    m_eventData.clear();
    m_streamResult = {};
    m_streamUsage = {};
    m_streamText.clear();
    m_streamReasoning.clear();
    m_eventOffset = 0;
    m_eventScanOffset = 0;
    m_publicChars = 0;
    m_reasoningChars = 0;
    m_streamState = StreamState::Reading;
    m_sawEventData = false;
    m_afterEventCr = false;
    m_acceptBudgetTruncation = acceptBudgetTruncation && maxOutputTokens > 0;
    auto *reply = m_manager.post(request, QJsonDocument(payload).toJson(QJsonDocument::Compact));
    m_reply = reply;
    connect(reply, &QIODevice::readyRead, this, [this, reply, responses] {
        if (reply->bytesAvailable() > MaxResponseBytes - m_response.size()) {
            abort(tr("模型返回的数据超过 8 MiB。"));
            return;
        }
        m_response += reply->readAll();
        m_deadline.start(RequestTimeoutMs);
        readResponseEvents(responses);
    });
    connect(reply, &QNetworkReply::finished, this, [this, reply, apiKey, reasoningEffort] {
        finish(reply, apiKey, reasoningEffort);
    });
    m_deadline.start(RequestTimeoutMs);
    emit busyChanged();
}

void ModelClient::readResponseEvents(bool responses)
{
    while (m_eventScanOffset < m_response.size()) {
        if (m_afterEventCr) {
            m_afterEventCr = false;
            if (m_response.at(m_eventScanOffset) == '\n')
                m_eventOffset = ++m_eventScanOffset;
        }
        const QByteArrayView bytes(m_response);
        const auto next = std::find_if(bytes.begin() + m_eventScanOffset, bytes.end(),
                                       [](char ch) { return ch == '\n' || ch == '\r'; });
        m_eventScanOffset = next - bytes.begin();
        if (next == bytes.end())
            return;
        auto line = bytes.sliced(m_eventOffset, m_eventScanOffset - m_eventOffset);
        if (m_eventOffset == 0 && line.startsWith("\xef\xbb\xbf"))
            line = line.sliced(3);
        m_afterEventCr = *next == '\r';
        m_eventOffset = ++m_eventScanOffset;

        if (line.isEmpty()) {
            if (!m_eventData.isEmpty())
                readResponseEvent(responses);
        } else if (line.startsWith("data:") || line == "data") {
            m_sawEventData = true;
            if (line.size() > 5) {
                auto value = line.sliced(5);
                if (value.startsWith(' '))
                    value = value.sliced(1);
                m_eventData.append(value);
            }
            m_eventData.append('\n');
        }
    }
}

void ModelClient::readResponseEvent(bool responses)
{
    const auto data = std::exchange(m_eventData, {}).trimmed();
    if (data.isEmpty())
        return;
    if (data == "[DONE]") {
        if (!responses && m_streamState == StreamState::Reading)
            m_streamState = StreamState::Completed;
        return;
    }

    const auto document = QJsonDocument::fromJson(data);
    if (!document.isObject()) {
        m_streamState = StreamState::Failed;
        return;
    }
    const auto event = document.object();
    const auto error = event.value(QStringLiteral("error"));
    const auto type = event.value(QStringLiteral("type")).toString();
    if ((!error.isUndefined() && !error.isNull()) || type == QStringLiteral("error")) {
        m_streamState = StreamState::Failed;
        m_streamResult = {{QStringLiteral("error"), type == QStringLiteral("error") ? QJsonValue(event) : error}};
        return;
    }
    if (m_streamState == StreamState::Failed || m_streamState == StreamState::Incomplete)
        return;

    if (!responses) {
        const auto usage = event.value(QStringLiteral("usage")).toObject();
        if (!usage.isEmpty())
            m_streamUsage = usage;
        const auto choices = event.value(QStringLiteral("choices")).toArray();
        if (choices.isEmpty())
            return;
        const auto choice = choices.at(0).toObject();
        const auto reason = choice.value(QStringLiteral("finish_reason")).toString();
        if (!reason.isEmpty())
            m_streamState = reason == QStringLiteral("stop") ? StreamState::Completed : StreamState::Incomplete;
        const auto delta = choice.value(QStringLiteral("delta")).toObject().isEmpty()
            ? choice.value(QStringLiteral("message")).toObject()
            : choice.value(QStringLiteral("delta")).toObject();
        appendOutput(delta.value(QStringLiteral("content")).toString(), reasoningFromMessage(delta, false));
        return;
    }

    const auto delta = event.value(QStringLiteral("delta")).toString();
    if (type == QStringLiteral("response.completed") || type == QStringLiteral("response.incomplete")
        || type == QStringLiteral("response.failed")) {
        m_streamResult = event.value(QStringLiteral("response")).toObject();
        if (type == QStringLiteral("response.completed"))
            m_streamState = StreamState::Completed;
        else
            m_streamState = type == QStringLiteral("response.incomplete") ? StreamState::Incomplete : StreamState::Failed;
    } else if (type == QStringLiteral("response.reasoning_summary_text.delta")) {
        appendOutput({}, delta);
    } else if (type == QStringLiteral("response.output_text.delta") || type == QStringLiteral("response.refusal.delta")) {
        appendOutput(delta, {});
    }
}

void ModelClient::appendOutput(const QString &content, const QString &reasoning)
{
    const QString thought = reasoning.left(MaxReasoningChars - m_reasoningChars);
    const QString preview = content.left(MaxPublicPrefix - m_publicChars);
    m_streamText += content;
    m_streamReasoning += thought;
    m_reasoningChars += thought.size();
    m_publicChars += preview.size();
    if (!thought.isEmpty())
        emit reasoningOutput(thought);
    if (!preview.isEmpty())
        emit publicOutput(preview);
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
    m_eventData.clear();
    m_deadline.stop();
    disconnect(reply, nullptr, this, nullptr);
    reply->abort();
    reply->deleteLater();
    emit failed(reason, canceled);
    emit busyChanged();
}

void ModelClient::finish(QNetworkReply *reply, const QString &apiKey,
                         const QString &reasoningEffort)
{
    if (reply->bytesAvailable() > MaxResponseBytes - m_response.size()) {
        abort(tr("模型返回的数据超过 8 MiB。"));
        return;
    }
    m_response += reply->readAll();
    const bool responses = usesResponses(reply->request().url());
    readResponseEvents(responses);
    if (m_reply != reply)
        return;
    const bool streaming = m_sawEventData || reply->header(QNetworkRequest::ContentTypeHeader).toString()
        .section(u';', 0, 0).trimmed().compare(QStringLiteral("text/event-stream"), Qt::CaseInsensitive) == 0;
    const auto body = streaming ? m_streamResult : QJsonDocument::fromJson(m_response).object();
    const QString responseStatus = body.value(QStringLiteral("status")).toString();
    const auto firstChoice = body.value(QStringLiteral("choices")).toArray();
    const QString finishReason = firstChoice.isEmpty() ? QString()
        : firstChoice.at(0).toObject().value(QStringLiteral("finish_reason")).toString();
    const bool limitReached = responses
        ? responseStatus == QStringLiteral("incomplete")
            && body.value(QStringLiteral("incomplete_details")).toObject()
                   .value(QStringLiteral("reason")).toString() == QStringLiteral("max_output_tokens")
        : finishReason == QStringLiteral("length");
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
        else if (status == 400 && !reasoningEffort.isEmpty()
                 && reasoningEffort != QStringLiteral("auto"))
            error = tr("模型服务拒绝了请求或当前推理强度（HTTP %1），可在设置中改回“自动”。").arg(status);
        if (!detail.isEmpty())
            error += u'\n' + detail;
        emit failed(error);
    } else if (reply->error() != QNetworkReply::NoError) {
        emit failed(tr("无法连接模型服务：%1").arg(reply->errorString()));
    } else if (!detail.isEmpty()) {
        emit failed(detail);
    } else if (m_streamState == StreamState::Failed || responseStatus == QStringLiteral("failed")) {
        emit failed(tr("模型服务返回错误或无效的流式数据，请重试。"));
    } else if ((!limitReached || !m_acceptBudgetTruncation)
               && (m_streamState == StreamState::Incomplete || (responses && !responseStatus.isEmpty()
                   && responseStatus != QStringLiteral("completed"))
                   || (!finishReason.isEmpty() && finishReason != QStringLiteral("stop")))) {
        emit failed(tr("模型未完整生成回复。请重试，或调整模型的输出限制。"));
    } else if (streaming && m_streamState != StreamState::Completed
               && !(m_acceptBudgetTruncation && limitReached)) {
        emit failed(tr("模型连接在回复完成前结束，请重试。"));
    } else {
        QString content = responses ? responsesText(body) : completionText(body);
        if (content.isEmpty())
            content = m_streamText.trimmed();
        QString reasoning = m_streamReasoning.trimmed();
        if (reasoning.isEmpty())
            reasoning = responses ? responsesReasoning(body) : completionReasoning(body);
        if (m_reasoningChars == 0 && !reasoning.isEmpty()) {
            reasoning = reasoning.left(MaxReasoningChars);
            m_reasoningChars = reasoning.size();
            emit reasoningOutput(reasoning);
        } else if (reasoning.size() > m_reasoningChars) {
            const QString piece = reasoning.sliced(m_reasoningChars, MaxReasoningChars - m_reasoningChars);
            m_reasoningChars += piece.size();
            if (!piece.isEmpty())
                emit reasoningOutput(piece);
        }
        if (content.isEmpty()) {
            emit failed(reasoning.isEmpty()
                ? tr("模型返回了空回复或不兼容的格式，请检查模型名称和 API 地址。")
                : tr("模型只返回了思考过程，没有返回正文。请重试，或降低推理强度后再试。"));
        } else {
            const QJsonObject usage = m_streamUsage.isEmpty()
                ? body.value(QStringLiteral("usage")).toObject() : m_streamUsage;
            if (!usage.isEmpty()) {
                const auto tokens = tokenUsage(usage);
                emit tokenUsageReceived(tokens.value(QStringLiteral("input")).toInt(),
                                        tokens.value(QStringLiteral("output")).toInt(),
                                        tokens.value(QStringLiteral("total")).toInt());
            }
            emit succeeded(content);
        }
    }
    emit busyChanged();
}
