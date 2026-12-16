# 第 08 课：SOLID、端口和应用用例

前几课已有领域对象和 JSON 仓储，但窗口仍然直接决定如何创建回复。本课给模型服务和会话保存定义应用层端口，再写 `SendMessageUseCase`。界面只报告用户动作；用例负责业务步骤；网络/文件实现可被 fake 替换。

## 1. 模型服务端口

`src/application/ports/chat_completion_port.h`：

```cpp
#pragma once

#include "domain/chat/message.h"

#include <cstdint>
#include <functional>
#include <string>
#include <variant>
#include <vector>

namespace studio::application
{

using RequestId = std::uint64_t;

struct ChatError
{
    enum class Code
    {
        Configuration,
        Transport,
        Http,
        Protocol,
        Cancelled
    };
    Code code;
    std::string message;
};

using ChatResult = std::variant<std::string, ChatError>;
using CompletionHandler = std::function<void(ChatResult)>;

class ChatCompletionPort
{
public:
    virtual ~ChatCompletionPort() = default;
    virtual auto complete(std::vector<domain::Message> history, CompletionHandler handler)
        -> RequestId = 0;
    virtual auto cancel(RequestId requestId) -> void = 0;
};

} // namespace studio::application
```

## 2. 仓储端口

`src/application/ports/conversation_repository.h`：

```cpp
#pragma once

#include "domain/chat/conversation.h"

#include <string>
#include <variant>

namespace studio::application
{

struct RepositoryError
{
    std::string message;
};

using SaveResult = std::variant<std::monostate, RepositoryError>;

class ConversationRepository
{
public:
    virtual ~ConversationRepository() = default;
    virtual auto save(const domain::Conversation& conversation) -> SaveResult = 0;
};

} // namespace studio::application
```

接口描述用例真正需要的动作，而不是泄漏 `QSqlDatabase`、文件路径或 HTTP JSON 格式。抽象只放在变化边界上；绘制工具本身不需要接口。

## 3. SendMessageUseCase

`src/application/use_cases/send_message_use_case.h`：

```cpp
#pragma once

#include "application/ports/chat_completion_port.h"
#include "application/ports/conversation_repository.h"

#include <memory>

namespace studio::application
{

struct UseCaseError
{
    std::string message;
};

using SendResult = std::variant<std::monostate, UseCaseError>;
using SendHandler = std::function<void(SendResult)>;

class SendMessageUseCase final
{
public:
    SendMessageUseCase(ChatCompletionPort& chat, ConversationRepository& repository);
    auto execute(std::shared_ptr<domain::Conversation> conversation, std::string text,
                 SendHandler handler) -> RequestId;

private:
    ChatCompletionPort& m_chat;
    ConversationRepository& m_repository;
};

} // namespace studio::application
```

`send_message_use_case.cpp`：

```cpp
#include "application/use_cases/send_message_use_case.h"

#include <atomic>
#include <chrono>
#include <utility>

namespace studio::application
{
namespace
{

std::atomic<std::uint64_t> nextId{1};

auto nowUtcMs() -> std::int64_t
{
    using namespace std::chrono;
    return duration_cast<milliseconds>(system_clock::now().time_since_epoch()).count();
}

auto makeId(const char* prefix) -> std::string
{
    return std::string(prefix) + "-" + std::to_string(nextId.fetch_add(1));
}

auto isBlank(const std::string& text) -> bool
{
    return text.find_first_not_of(" \t\r\n") == std::string::npos;
}

} // namespace

SendMessageUseCase::SendMessageUseCase(ChatCompletionPort& chat, ConversationRepository& repository)
    : m_chat(chat), m_repository(repository)
{
}

auto SendMessageUseCase::execute(std::shared_ptr<domain::Conversation> conversation,
                                 std::string text, SendHandler handler) -> RequestId
{
    if (!conversation || isBlank(text))
    {
        handler(UseCaseError{"conversation and non-empty text are required"});
        return 0;
    }

    conversation->append(domain::Message(makeId("user"), domain::MessageRole::User, std::move(text),
                                         nowUtcMs(), domain::DeliveryState::Completed));

    const SaveResult savedUser = m_repository.save(*conversation);
    if (const auto* error = std::get_if<RepositoryError>(&savedUser))
    {
        handler(UseCaseError{error->message});
        return 0;
    }

    return m_chat.complete(conversation->messages(),
                           [conversation, repository = &m_repository,
                            handler = std::move(handler)](ChatResult result) mutable
                           {
                               if (const auto* error = std::get_if<ChatError>(&result))
                               {
                                   handler(UseCaseError{error->message});
                                   return;
                               }

                               conversation->append(domain::Message(
                                   makeId("assistant"), domain::MessageRole::Assistant,
                                   std::get<std::string>(std::move(result)), nowUtcMs(),
                                   domain::DeliveryState::Completed));
                               const SaveResult saved = repository->save(*conversation);
                               if (const auto* error = std::get_if<RepositoryError>(&saved))
                               {
                                   handler(UseCaseError{error->message});
                               }
                               else
                               {
                                   handler(std::monostate{});
                               }
                           });
}

} // namespace studio::application
```

异步回调捕获 `shared_ptr<Conversation>`，保证请求期间会话仍存活；仓储由组合根拥有，必须比用例和在途请求活得更久。真实项目还会用 `IdGenerator` 接口替代本课的原子计数器。

## 4. 离线 fake provider

`src/infrastructure/ai/fake_chat_completion_provider.h`：

```cpp
#pragma once

#include "application/ports/chat_completion_port.h"

namespace studio::infrastructure
{

class FakeChatCompletionProvider final : public application::ChatCompletionPort
{
public:
    explicit FakeChatCompletionProvider(std::string reply);
    auto complete(std::vector<domain::Message> history, application::CompletionHandler handler)
        -> application::RequestId override;
    auto cancel(application::RequestId requestId) -> void override;

private:
    std::string m_reply;
    application::RequestId m_nextRequestId = 1;
};

} // namespace studio::infrastructure
```

`fake_chat_completion_provider.cpp`：

```cpp
#include "infrastructure/ai/fake_chat_completion_provider.h"

#include <utility>

namespace studio::infrastructure
{

FakeChatCompletionProvider::FakeChatCompletionProvider(std::string reply)
    : m_reply(std::move(reply))
{
}

auto FakeChatCompletionProvider::complete(std::vector<domain::Message> history,
                                          application::CompletionHandler handler)
    -> application::RequestId
{
    const auto id = m_nextRequestId++;
    if (history.empty())
    {
        handler(application::ChatError{application::ChatError::Code::Protocol, "history is empty"});
    }
    else
    {
        handler(m_reply);
    }
    return id;
}

auto FakeChatCompletionProvider::cancel(application::RequestId requestId) -> void
{
    (void)requestId;
}

} // namespace studio::infrastructure
```

## 5. 为什么这是应用分层

- 单一职责：`MessageBubble` 绘制，领域对象守规则，用例编排步骤，provider 发请求。
- 开闭：加新 provider 时新增适配器，不改消息气泡。
- 里氏替换：fake 和网络实现返回同一种 `ChatResult`。
- 接口隔离：模型请求与会话保存是两个端口。
- 依赖倒置：用例依赖抽象，具体存储/网络在 composition root 装配。

## 验收

- 用 fake provider 运行 use case，不创建 QApplication、不访问网络。
- 空白输入在用例边界拒绝，不能只依赖按钮禁用。
- 保存失败时回调包含错误，不能静默吞掉。
- 用 fake provider 替换真实 provider，展示层源文件不变。
