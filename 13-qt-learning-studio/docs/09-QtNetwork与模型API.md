# 第 09 课：异步 Qt Network 与模型 API

本课实现 OpenAI-compatible Chat Completions 的一次性 JSON 请求。它实现第 08 课的 `ChatCompletionPort`，GUI 不知道 HTTP header、JSON 字段或服务商错误格式。流式 SSE 放在实验任务中，先保证请求/超时/取消边界清楚。

## HttpChatCompletionProvider 完整代码

`src/infrastructure/ai/http_chat_completion_provider.h`：

```cpp
#pragma once

#include "application/ports/chat_completion_port.h"

#include <QObject>
#include <QHash>
#include <QPointer>

class QNetworkAccessManager;
class QNetworkReply;
class QString;

namespace studio::infrastructure
{

class HttpChatCompletionProvider final : public QObject, public application::ChatCompletionPort
{
public:
    HttpChatCompletionProvider(QString endpoint, QString model, QString apiKey,
                               QObject* parent = nullptr);
    ~HttpChatCompletionProvider() override;

    auto complete(std::vector<domain::Message> history, application::CompletionHandler handler)
        -> application::RequestId override;
    auto cancel(application::RequestId requestId) -> void override;

private:
    struct PendingRequest
    {
        QPointer<QNetworkReply> reply;
        application::CompletionHandler handler;
        bool cancelled = false;
        bool timedOut = false;
        bool oversized = false;
    };

    auto finish(application::RequestId requestId, QNetworkReply* reply) -> void;

    QString m_endpoint;
    QString m_model;
    QString m_apiKey;
    QNetworkAccessManager* m_manager = nullptr;
    QHash<application::RequestId, PendingRequest> m_pending;
    application::RequestId m_nextRequestId = 1;
};

} // namespace studio::infrastructure
```

`http_chat_completion_provider.cpp`：

```cpp
#include "infrastructure/ai/http_chat_completion_provider.h"

#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonParseError>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QUrl>

#include <utility>

namespace studio::infrastructure
{

HttpChatCompletionProvider::HttpChatCompletionProvider(QString endpoint, QString model,
                                                       QString apiKey, QObject* parent)
    : QObject(parent), m_endpoint(std::move(endpoint)), m_model(std::move(model)),
      m_apiKey(std::move(apiKey)), m_manager(new QNetworkAccessManager(this))
{
}

HttpChatCompletionProvider::~HttpChatCompletionProvider()
{
    const auto replies = m_pending.values();
    m_pending.clear();
    for (const PendingRequest& pending : replies)
    {
        if (pending.reply)
        {
            pending.reply->abort();
        }
    }
}

auto HttpChatCompletionProvider::complete(std::vector<domain::Message> history,
                                          application::CompletionHandler handler)
    -> application::RequestId
{
    const application::RequestId id = m_nextRequestId++;
    const QUrl url(m_endpoint);
    if (!url.isValid() || url.scheme() != QLatin1String("https") || m_model.isEmpty() ||
        m_apiKey.isEmpty())
    {
        handler(application::ChatError{application::ChatError::Code::Configuration,
                                       "HTTPS endpoint, model, and API key are required"});
        return id;
    }

    QJsonArray messages;
    for (const domain::Message& message : history)
    {
        QString role;
        switch (message.role())
        {
        case domain::MessageRole::User:
            role = QStringLiteral("user");
            break;
        case domain::MessageRole::Assistant:
            role = QStringLiteral("assistant");
            break;
        case domain::MessageRole::System:
            role = QStringLiteral("system");
            break;
        }
        const QByteArray body{message.body().data(), static_cast<qsizetype>(message.body().size())};
        messages.append(QJsonObject{{QStringLiteral("role"), role},
                                    {QStringLiteral("content"), QString::fromUtf8(body)}});
    }

    const QJsonObject payload{{QStringLiteral("model"), m_model},
                              {QStringLiteral("messages"), messages},
                              {QStringLiteral("stream"), false}};

    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));
    request.setRawHeader("Accept", "application/json");
    request.setRawHeader("Authorization", QByteArray("Bearer ") + m_apiKey.toUtf8());

    QNetworkReply* reply =
        m_manager->post(request, QJsonDocument(payload).toJson(QJsonDocument::Compact));
    m_pending.insert(id, PendingRequest{reply, std::move(handler), false, false, false});
    connect(reply, &QNetworkReply::finished, this,
            [this, id, reply]
            {
                finish(id, reply);
            });
    return id;
}

auto HttpChatCompletionProvider::cancel(application::RequestId requestId) -> void
{
    const auto found = m_pending.find(requestId);
    if (found != m_pending.end())
    {
        found->cancelled = true;
        if (found->reply)
        {
            found->reply->abort();
        }
    }
}

auto HttpChatCompletionProvider::finish(application::RequestId requestId, QNetworkReply* reply)
    -> void
{
    auto found = m_pending.find(requestId);
    if (found == m_pending.end())
    {
        reply->deleteLater();
        return;
    }
    const bool cancelled = found->cancelled;
    application::CompletionHandler handler = std::move(found->handler);
    m_pending.erase(found);

    const QByteArray response = reply->readAll();
    const auto networkError = reply->error();
    const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
    const QString networkMessage = reply->errorString();
    reply->deleteLater();

    if (cancelled)
    {
        handler(
            application::ChatError{application::ChatError::Code::Cancelled, "request cancelled"});
        return;
    }
    if (status != 0 && (status < 200 || status >= 300))
    {
        handler(application::ChatError{application::ChatError::Code::Http,
                                       "HTTP status " + std::to_string(status)});
        return;
    }
    if (networkError != QNetworkReply::NoError)
    {
        handler(application::ChatError{application::ChatError::Code::Transport,
                                       networkMessage.toStdString()});
        return;
    }
    QJsonParseError parseError;
    const QJsonDocument document = QJsonDocument::fromJson(response, &parseError);
    if (parseError.error != QJsonParseError::NoError || !document.isObject())
    {
        handler(application::ChatError{application::ChatError::Code::Protocol,
                                       "response is not valid JSON"});
        return;
    }
    const QJsonArray choices = document.object().value(QStringLiteral("choices")).toArray();
    if (choices.isEmpty())
    {
        handler(application::ChatError{application::ChatError::Code::Protocol,
                                       "response contains no choices"});
        return;
    }
    const QString content = choices.first()
                                .toObject()
                                .value(QStringLiteral("message"))
                                .toObject()
                                .value(QStringLiteral("content"))
                                .toString();
    if (content.isEmpty())
    {
        handler(application::ChatError{application::ChatError::Code::Protocol,
                                       "response content is empty"});
        return;
    }
    const QByteArray utf8 = content.toUtf8();
    handler(std::string(utf8.constData(), static_cast<std::size_t>(utf8.size())));
}

} // namespace studio::infrastructure
```

它使用 `QNetworkAccessManager` 异步发送；`finish()` 在 GUI 事件循环中处理结果，因此窗口仍可响应。构造函数注入 endpoint、model、key；密钥来源在第 12 课收紧。不要把 key 打到日志里。

## 集成步骤

在 app composition root 中读取环境配置并创建 provider，再把它注入 `SendMessageUseCase`。不要在 `MainWindow` 中创建每次都新的 network manager；一个 manager 可复用连接和缓存。

## 验收和扩展

- 使用本地 mock HTTP server 测成功、非 2xx、断连、错误 JSON 和空 choices。
- 按 Cancel 后 reply 被 abort，并回调 `Cancelled`/transport 结果；不要遗留 loading 状态。
- 慢响应时窗口仍能输入、拖动和重绘。
- 选修：实现 SSE 行缓冲，测试一条事件被分割到多个 `readyRead()`、UTF-8 字符跨包和结束标记。
- 测试绝不请求真实模型 API；凭据缺失时在本地返回配置错误。
