# 第 12 课：输入上限、凭据来源与 TLS

本课给文件导入和网络请求加资源上限及传输策略。TLS 安全不能用“忽略 SSL 错误”修复；凭据不能进入源码、普通配置、日志或截图。

## 1. 请求策略和输入上限

`src/infrastructure/security/http_security_policy.h`：

```cpp
#pragma once

#include <QByteArray>
#include <QNetworkRequest>
#include <QString>

#include <optional>

namespace studio::infrastructure
{

class HttpSecurityPolicy final
{
public:
    static constexpr qsizetype MaximumRequestBytes = 1024 * 1024;
    static constexpr qsizetype MaximumResponseBytes = 4 * 1024 * 1024;
    static constexpr int RequestTimeoutMs = 45000;

    [[nodiscard]] static auto validateEndpoint(const QString& endpoint) -> std::optional<QString>;
    [[nodiscard]] static auto validatePayload(const QByteArray& payload) -> std::optional<QString>;
    static auto createRequest(const QString& endpoint, const QByteArray& apiKey) -> QNetworkRequest;
};

} // namespace studio::infrastructure
```

`http_security_policy.cpp`：

```cpp
#include "infrastructure/security/http_security_policy.h"

#include <QUrl>

namespace studio::infrastructure
{

auto HttpSecurityPolicy::validateEndpoint(const QString& endpoint) -> std::optional<QString>
{
    const QUrl url(endpoint);
    if (!url.isValid() || url.scheme() != QLatin1String("https") || url.host().isEmpty())
    {
        return QStringLiteral("模型服务地址必须是有效的 HTTPS URL。");
    }
    if (!url.userName().isEmpty() || !url.password().isEmpty())
    {
        return QStringLiteral("请不要把用户名或凭据嵌入 URL。");
    }
    return std::nullopt;
}

auto HttpSecurityPolicy::validatePayload(const QByteArray& payload) -> std::optional<QString>
{
    if (payload.isEmpty())
    {
        return QStringLiteral("请求内容不能为空。");
    }
    if (payload.size() > MaximumRequestBytes)
    {
        return QStringLiteral("请求超过 1 MiB 上限。");
    }
    return std::nullopt;
}

auto HttpSecurityPolicy::createRequest(const QString& endpoint, const QByteArray& apiKey)
    -> QNetworkRequest
{
    QNetworkRequest request{QUrl(endpoint)};
    request.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));
    request.setRawHeader("Accept", "application/json");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute,
                         QNetworkRequest::ManualRedirectPolicy);
    if (!apiKey.isEmpty())
    {
        request.setRawHeader("Authorization", QByteArray("Bearer ") + apiKey);
    }
    // 不调用 setIgnoreSslErrors()；Qt 默认验证证书链和主机名。
    return request;
}

} // namespace studio::infrastructure
```

HTTP provider 在 `post()` 前调用两个 validate 函数；收到响应时先读 `MaximumResponseBytes + 1` 字节，超过上限就 abort 并返回协议错误。不要把超长 body 先完整复制进 QByteArray。

更新第 09 课的 `ChatError::Code`，增加 `Timeout`；在 `PendingRequest` 中保留 `cancelled` 和 `timedOut` 两个布尔值。将 provider 的 `complete()`、`cancel()`、`finish()` 替换为以下完整函数。这样超时、用户取消、HTTP 错误和传输错误不会混成一个状态。

```cpp
struct ChatError
{
    enum class Code
    {
        Configuration,
        Transport,
        Http,
        Protocol,
        Cancelled,
        Timeout
    };
    Code code;
    std::string message;
};
```

```cpp
auto HttpChatCompletionProvider::complete(std::vector<domain::Message> history,
                                          application::CompletionHandler handler)
    -> application::RequestId
{
    const application::RequestId id = m_nextRequestId++;
    if (const auto error = HttpSecurityPolicy::validateEndpoint(m_endpoint))
    {
        handler(application::ChatError{application::ChatError::Code::Configuration,
                                       error->toStdString()});
        return id;
    }
    if (m_model.isEmpty() || m_apiKey.isEmpty())
    {
        handler(application::ChatError{application::ChatError::Code::Configuration,
                                       "model or credential is missing"});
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
        const QByteArray utf8(message.body().data(), static_cast<qsizetype>(message.body().size()));
        messages.append(QJsonObject{{QStringLiteral("role"), role},
                                    {QStringLiteral("content"), QString::fromUtf8(utf8)}});
    }
    const QByteArray payload = QJsonDocument(QJsonObject{{QStringLiteral("model"), m_model},
                                                         {QStringLiteral("messages"), messages},
                                                         {QStringLiteral("stream"), false}})
                                   .toJson(QJsonDocument::Compact);

    if (const auto error = HttpSecurityPolicy::validatePayload(payload))
    {
        handler(application::ChatError{application::ChatError::Code::Configuration,
                                       error->toStdString()});
        return id;
    }

    QNetworkRequest request = HttpSecurityPolicy::createRequest(m_endpoint, m_apiKey.toUtf8());
    QNetworkReply* reply = m_manager->post(request, payload);
    reply->setReadBufferSize(HttpSecurityPolicy::MaximumResponseBytes + 1);
    m_pending.insert(id, PendingRequest{reply, std::move(handler), false, false, false});
    connect(reply, &QNetworkReply::finished, this,
            [this, id, reply]
            {
                finish(id, reply);
            });
    connect(reply, &QIODevice::readyRead, this,
            [this, id, reply]
            {
                auto found = m_pending.find(id);
                if (found != m_pending.end() &&
                    reply->bytesAvailable() > HttpSecurityPolicy::MaximumResponseBytes)
                {
                    found->oversized = true;
                    reply->abort();
                }
            });

    auto* const timer = new QTimer(reply);
    timer->setSingleShot(true);
    connect(timer, &QTimer::timeout, this,
            [this, id]
            {
                auto found = m_pending.find(id);
                if (found == m_pending.end() || !found->reply)
                {
                    return;
                }
                found->timedOut = true;
                found->reply->abort();
            });
    timer->start(HttpSecurityPolicy::RequestTimeoutMs);
    return id;
}

auto HttpChatCompletionProvider::cancel(application::RequestId requestId) -> void
{
    auto found = m_pending.find(requestId);
    if (found == m_pending.end() || !found->reply)
    {
        return;
    }
    found->cancelled = true;
    found->reply->abort();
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
    const bool timedOut = found->timedOut;
    const bool alreadyOversized = found->oversized;
    application::CompletionHandler handler = std::move(found->handler);
    m_pending.erase(found);

    const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
    const auto networkError = reply->error();
    const QString networkMessage = reply->errorString();
    const QByteArray response = reply->read(HttpSecurityPolicy::MaximumResponseBytes + 1);
    const bool oversized = alreadyOversized ||
                           response.size() > HttpSecurityPolicy::MaximumResponseBytes ||
                           reply->bytesAvailable() > 0;
    reply->deleteLater();

    if (cancelled)
    {
        handler(
            application::ChatError{application::ChatError::Code::Cancelled, "request cancelled"});
        return;
    }
    if (timedOut)
    {
        handler(application::ChatError{application::ChatError::Code::Timeout, "request timed out"});
        return;
    }
    if (oversized)
    {
        handler(application::ChatError{application::ChatError::Code::Protocol,
                                       "response exceeds 4 MiB limit"});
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
```

在 `.cpp` include 区增加 `#include <QIODevice>`、`#include <QTimer>` 和 `#include "infrastructure/security/http_security_policy.h"`。`readyRead` 在缓冲区越过上限时立即 abort，避免等到整个响应下载完成才检查大小。

## 2. 凭据只从明确来源读取

`src/infrastructure/security/environment_credential_source.h`：

```cpp
#pragma once

#include <QByteArray>
#include <QString>

#include <optional>

namespace studio::infrastructure
{

class EnvironmentCredentialSource final
{
public:
    [[nodiscard]] static auto readApiKey(const QString& variableName) -> std::optional<QByteArray>;
};

} // namespace studio::infrastructure
```

`environment_credential_source.cpp`：

```cpp
#include "infrastructure/security/environment_credential_source.h"

#include <QByteArray>

namespace studio::infrastructure
{

auto EnvironmentCredentialSource::readApiKey(const QString& variableName)
    -> std::optional<QByteArray>
{
    const QByteArray value = qgetenv(variableName.toUtf8().constData());
    if (value.isEmpty())
    {
        return std::nullopt;
    }
    if (value.size() > 4096)
    {
        return std::nullopt;
    }
    return value;
}

} // namespace studio::infrastructure
```

这是一种显式的开发环境注入方式，不把 key 持久化到普通 JSON。发布版可替换成 Windows Credential Manager、macOS Keychain 或 Linux Secret Service 适配器；不应自行设计可逆加密后把 key 和解密密钥放在同一目录。

## 3. TLS、redirect、timeout 和日志

- 只允许 `https` endpoint；Qt 默认验证证书链和主机名。
- `ManualRedirectPolicy` 拒绝自动跳转；如需 redirect，逐跳验证 scheme、host 和凭据是否可转发。
- 给每个 reply 建 `QTimer`，超时后 `abort()`；不要在 GUI 线程同步等待。
- 不记录 Authorization header、请求 body、回复正文或完整带 query 的敏感 URL。
- 日志使用 request ID、状态码、耗时和脱敏错误类别。

## 验收

- HTTP、含 userinfo 的 URL、超大请求都在发包前被拒绝。
- 无效证书失败，代码中没有 `ignoreSslErrors()`。
- 超大响应被截断并 abort，内存不会无上限增长。
- 空环境变量返回配置错误；key 不会写进 QSettings 或数据库。
