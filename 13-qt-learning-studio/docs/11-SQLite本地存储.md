# 第 11 课：SQLite 仓储、事务与迁移

本地 JSON 导出适合交换文件；长期保存会话和进度更适合 SQLite。数据库仍只是 `ConversationRepository` 的一种实现，UI 和用例通过接口访问它。

## 1. 扩展仓储端口

将第 08 课的 `src/application/ports/conversation_repository.h` 替换成完整版本：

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
using LoadResult = std::variant<domain::Conversation, RepositoryError>;

class ConversationRepository
{
public:
    virtual ~ConversationRepository() = default;
    virtual auto save(const domain::Conversation& conversation) -> SaveResult = 0;
    [[nodiscard]] virtual auto load(const std::string& conversationId) -> LoadResult = 0;
};

} // namespace studio::application
```

## 2. SQLite 仓储

`src/infrastructure/persistence/sqlite_conversation_repository.h`：

```cpp
#pragma once

#include "application/ports/conversation_repository.h"

#include <QSqlDatabase>
#include <QString>

namespace studio::infrastructure
{

class SqliteConversationRepository final : public application::ConversationRepository
{
public:
    explicit SqliteConversationRepository(const QString& databasePath);
    ~SqliteConversationRepository() override;

    auto save(const domain::Conversation& conversation) -> application::SaveResult override;
    [[nodiscard]] auto load(const std::string& conversationId) -> application::LoadResult override;

private:
    auto migrate() -> void;
    auto errorText(const QString& operation) const -> QString;

    QString m_connectionName;
    QSqlDatabase m_database;
};

} // namespace studio::infrastructure
```

`sqlite_conversation_repository.cpp`：

```cpp
#include "infrastructure/persistence/sqlite_conversation_repository.h"

#include <QDateTime>
#include <QSqlError>
#include <QSqlQuery>
#include <QUuid>
#include <QStringList>

#include <stdexcept>

namespace studio::infrastructure
{
namespace
{

auto toQString(const std::string& text) -> QString
{
    return QString::fromUtf8(text.data(), static_cast<qsizetype>(text.size()));
}

auto toUtf8(const QString& text) -> std::string
{
    const QByteArray bytes = text.toUtf8();
    return std::string(bytes.constData(), static_cast<std::size_t>(bytes.size()));
}

auto roleName(domain::MessageRole role) -> QString
{
    switch (role)
    {
    case domain::MessageRole::User:
        return QStringLiteral("user");
    case domain::MessageRole::Assistant:
        return QStringLiteral("assistant");
    case domain::MessageRole::System:
        return QStringLiteral("system");
    }
    return QStringLiteral("system");
}

auto parseRole(const QString& value, domain::MessageRole* role) -> bool
{
    if (value == QLatin1String("user"))
    {
        *role = domain::MessageRole::User;
    }
    else if (value == QLatin1String("assistant"))
    {
        *role = domain::MessageRole::Assistant;
    }
    else if (value == QLatin1String("system"))
    {
        *role = domain::MessageRole::System;
    }
    else
    {
        return false;
    }
    return true;
}

auto stateName(domain::DeliveryState state) -> QString
{
    switch (state)
    {
    case domain::DeliveryState::Draft:
        return QStringLiteral("draft");
    case domain::DeliveryState::Queued:
        return QStringLiteral("queued");
    case domain::DeliveryState::Sending:
        return QStringLiteral("sending");
    case domain::DeliveryState::Completed:
        return QStringLiteral("completed");
    case domain::DeliveryState::Failed:
        return QStringLiteral("failed");
    case domain::DeliveryState::Cancelled:
        return QStringLiteral("cancelled");
    }
    return QStringLiteral("failed");
}

auto parseState(const QString& value, domain::DeliveryState* state) -> bool
{
    if (value == QLatin1String("draft"))
    {
        *state = domain::DeliveryState::Draft;
    }
    else if (value == QLatin1String("queued"))
    {
        *state = domain::DeliveryState::Queued;
    }
    else if (value == QLatin1String("sending"))
    {
        *state = domain::DeliveryState::Sending;
    }
    else if (value == QLatin1String("completed"))
    {
        *state = domain::DeliveryState::Completed;
    }
    else if (value == QLatin1String("failed"))
    {
        *state = domain::DeliveryState::Failed;
    }
    else if (value == QLatin1String("cancelled"))
    {
        *state = domain::DeliveryState::Cancelled;
    }
    else
    {
        return false;
    }
    return true;
}

auto repositoryError(const QSqlQuery& query, const QString& operation)
    -> application::RepositoryError
{
    return {toUtf8(operation + QStringLiteral(": ") + query.lastError().text())};
}

} // namespace

SqliteConversationRepository::SqliteConversationRepository(const QString& databasePath)
    : m_connectionName(QUuid::createUuid().toString(QUuid::WithoutBraces)),
      m_database(QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), m_connectionName))
{
    m_database.setDatabaseName(databasePath);
    if (!m_database.open())
    {
        throw std::runtime_error(m_database.lastError().text().toStdString());
    }

    QSqlQuery foreignKeys(m_database);
    if (!foreignKeys.exec(QStringLiteral("PRAGMA foreign_keys = ON")))
    {
        throw std::runtime_error(foreignKeys.lastError().text().toStdString());
    }
    migrate();
}

SqliteConversationRepository::~SqliteConversationRepository()
{
    const QString connection = m_connectionName;
    m_database.close();
    m_database = QSqlDatabase();
    QSqlDatabase::removeDatabase(connection);
}

auto SqliteConversationRepository::migrate() -> void
{
    QSqlQuery versionQuery(m_database);
    if (!versionQuery.exec(QStringLiteral("PRAGMA user_version")) || !versionQuery.next())
    {
        throw std::runtime_error("cannot read schema version");
    }

    const int version = versionQuery.value(0).toInt();
    if (version > 1)
    {
        throw std::runtime_error("database schema is newer than this application");
    }
    if (version == 1)
    {
        return;
    }

    if (!m_database.transaction())
    {
        throw std::runtime_error(m_database.lastError().text().toStdString());
    }
    QSqlQuery query(m_database);
    const QStringList statements = {
        QStringLiteral("CREATE TABLE conversations ("
                       "id TEXT PRIMARY KEY, title TEXT NOT NULL, "
                       "created_at_utc_ms INTEGER NOT NULL)"),
        QStringLiteral("CREATE TABLE messages ("
                       "id TEXT PRIMARY KEY, conversation_id TEXT NOT NULL, "
                       "role TEXT NOT NULL, body TEXT NOT NULL, "
                       "created_at_utc_ms INTEGER NOT NULL, state TEXT NOT NULL, "
                       "FOREIGN KEY(conversation_id) REFERENCES conversations(id) "
                       "ON DELETE CASCADE)"),
        QStringLiteral("CREATE INDEX messages_by_conversation "
                       "ON messages(conversation_id, created_at_utc_ms, id)"),
        QStringLiteral("PRAGMA user_version = 1")};
    for (const QString& statement : statements)
    {
        if (!query.exec(statement))
        {
            m_database.rollback();
            throw std::runtime_error(query.lastError().text().toStdString());
        }
    }
    if (!m_database.commit())
    {
        m_database.rollback();
        throw std::runtime_error(m_database.lastError().text().toStdString());
    }
}

auto SqliteConversationRepository::errorText(const QString& operation) const -> QString
{
    return operation + QStringLiteral(": ") + m_database.lastError().text();
}

auto SqliteConversationRepository::save(const domain::Conversation& conversation)
    -> application::SaveResult
{
    if (!m_database.transaction())
    {
        return application::RepositoryError{toUtf8(errorText(QStringLiteral("begin transaction")))};
    }

    QSqlQuery saveConversation(m_database);
    saveConversation.prepare(
        QStringLiteral("INSERT INTO conversations(id,title,created_at_utc_ms) VALUES(?,?,?) "
                       "ON CONFLICT(id) DO UPDATE SET title=excluded.title"));
    saveConversation.addBindValue(toQString(conversation.id()));
    saveConversation.addBindValue(toQString(conversation.title()));
    saveConversation.addBindValue(conversation.createdAtUtcMs());
    if (!saveConversation.exec())
    {
        m_database.rollback();
        return repositoryError(saveConversation, QStringLiteral("save conversation"));
    }

    QSqlQuery removeMessages(m_database);
    removeMessages.prepare(QStringLiteral("DELETE FROM messages WHERE conversation_id=?"));
    removeMessages.addBindValue(toQString(conversation.id()));
    if (!removeMessages.exec())
    {
        m_database.rollback();
        return repositoryError(removeMessages, QStringLiteral("replace messages"));
    }

    QSqlQuery insertMessage(m_database);
    insertMessage.prepare(
        QStringLiteral("INSERT INTO messages(id,conversation_id,role,body,created_at_utc_ms,state) "
                       "VALUES(?,?,?,?,?,?)"));
    for (const domain::Message& message : conversation.messages())
    {
        insertMessage.bindValue(0, toQString(message.id()));
        insertMessage.bindValue(1, toQString(conversation.id()));
        insertMessage.bindValue(2, roleName(message.role()));
        insertMessage.bindValue(3, toQString(message.body()));
        insertMessage.bindValue(4, message.createdAtUtcMs());
        insertMessage.bindValue(5, stateName(message.state()));
        if (!insertMessage.exec())
        {
            m_database.rollback();
            return repositoryError(insertMessage, QStringLiteral("save message"));
        }
    }

    if (!m_database.commit())
    {
        const QString error = m_database.lastError().text();
        m_database.rollback();
        return application::RepositoryError{toUtf8(error)};
    }
    return std::monostate{};
}

auto SqliteConversationRepository::load(const std::string& conversationId)
    -> application::LoadResult
{
    QSqlQuery conversationQuery(m_database);
    conversationQuery.prepare(
        QStringLiteral("SELECT id,title,created_at_utc_ms FROM conversations WHERE id=?"));
    conversationQuery.addBindValue(toQString(conversationId));
    if (!conversationQuery.exec())
    {
        return repositoryError(conversationQuery, QStringLiteral("load conversation"));
    }
    if (!conversationQuery.next())
    {
        return application::RepositoryError{"conversation not found"};
    }

    domain::Conversation conversation(toUtf8(conversationQuery.value(0).toString()),
                                      toUtf8(conversationQuery.value(1).toString()),
                                      conversationQuery.value(2).toLongLong());

    QSqlQuery messages{m_database};
    messages.prepare(QStringLiteral("SELECT id,role,body,created_at_utc_ms,state FROM messages "
                                    "WHERE conversation_id=? ORDER BY created_at_utc_ms,id"));
    messages.addBindValue(toQString(conversationId));
    if (!messages.exec())
    {
        return repositoryError(messages, QStringLiteral("load messages"));
    }

    while (messages.next())
    {
        domain::MessageRole role;
        domain::DeliveryState state;
        if (!parseRole(messages.value(1).toString(), &role) ||
            !parseState(messages.value(4).toString(), &state))
        {
            return application::RepositoryError{"database contains an unknown message state"};
        }
        conversation.append(domain::Message(toUtf8(messages.value(0).toString()), role,
                                            toUtf8(messages.value(2).toString()),
                                            messages.value(3).toLongLong(), state));
    }
    return conversation;
}

} // namespace studio::infrastructure
```

每个 SQL 值都通过绑定参数传入，避免 SQL 注入和引号转义错误。重复执行同一个 prepared query 时，用 `bindValue(0..5)` 明确覆盖这六个参数，不持续追加绑定项。保存消息时删除再插入仍处在一个 transaction 中，失败时 rollback，外部不会观察到半套消息。表结构版本由 `PRAGMA user_version` 管理。

## 3. 学习进度仓储

会话与任务进度有不同的读取和更新方式，因此进度使用单独仓储。`study_progress` 表在 SQLite repository 初始化时创建；在 `migrate()` 的建表列表中再加入：

```cpp
QStringLiteral("CREATE TABLE study_progress ("
               "task_id TEXT PRIMARY KEY, title TEXT NOT NULL, "
               "state TEXT NOT NULL, updated_at_utc_ms INTEGER NOT NULL)")
```

`src/infrastructure/persistence/sqlite_study_progress_repository.h`：

```cpp
#pragma once

#include "application/ports/conversation_repository.h"
#include "domain/study/study_task.h"

#include <QSqlDatabase>
#include <QString>

#include <cstdint>
#include <string>
#include <variant>
#include <vector>

namespace studio::infrastructure
{

struct StudyProgressRecord
{
    std::string taskId;
    std::string title;
    domain::StudyTaskState state;
    std::int64_t updatedAtUtcMs;
};

using ProgressLoadResult =
    std::variant<std::vector<StudyProgressRecord>, application::RepositoryError>;

class SqliteStudyProgressRepository final
{
public:
    explicit SqliteStudyProgressRepository(const QString& databasePath);
    ~SqliteStudyProgressRepository();

    auto save(const StudyProgressRecord& record) -> application::SaveResult;
    [[nodiscard]] auto loadAll() -> ProgressLoadResult;

private:
    QString m_connectionName;
    QSqlDatabase m_database;
};

} // namespace studio::infrastructure
```

`sqlite_study_progress_repository.cpp`：

```cpp
#include "infrastructure/persistence/sqlite_study_progress_repository.h"

#include <QSqlError>
#include <QSqlQuery>
#include <QUuid>

#include <stdexcept>

namespace studio::infrastructure
{
namespace
{

auto toQString(const std::string& text) -> QString
{
    return QString::fromUtf8(text.data(), static_cast<qsizetype>(text.size()));
}

auto toUtf8(const QString& text) -> std::string
{
    const QByteArray bytes = text.toUtf8();
    return std::string(bytes.constData(), static_cast<std::size_t>(bytes.size()));
}

auto stateName(domain::StudyTaskState state) -> QString
{
    switch (state)
    {
    case domain::StudyTaskState::NotStarted:
        return QStringLiteral("not_started");
    case domain::StudyTaskState::InProgress:
        return QStringLiteral("in_progress");
    case domain::StudyTaskState::Completed:
        return QStringLiteral("completed");
    case domain::StudyTaskState::Skipped:
        return QStringLiteral("skipped");
    }
    return QStringLiteral("not_started");
}

auto parseState(const QString& value, domain::StudyTaskState* state) -> bool
{
    if (value == QLatin1String("not_started"))
    {
        *state = domain::StudyTaskState::NotStarted;
    }
    else if (value == QLatin1String("in_progress"))
    {
        *state = domain::StudyTaskState::InProgress;
    }
    else if (value == QLatin1String("completed"))
    {
        *state = domain::StudyTaskState::Completed;
    }
    else if (value == QLatin1String("skipped"))
    {
        *state = domain::StudyTaskState::Skipped;
    }
    else
    {
        return false;
    }
    return true;
}

} // namespace

SqliteStudyProgressRepository::SqliteStudyProgressRepository(const QString& databasePath)
    : m_connectionName(QUuid::createUuid().toString(QUuid::WithoutBraces)),
      m_database(QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), m_connectionName))
{
    m_database.setDatabaseName(databasePath);
    if (!m_database.open())
    {
        throw std::runtime_error(m_database.lastError().text().toStdString());
    }
    QSqlQuery query(m_database);
    if (!query.exec(
            QStringLiteral("CREATE TABLE IF NOT EXISTS study_progress ("
                           "task_id TEXT PRIMARY KEY, title TEXT NOT NULL, state TEXT NOT NULL, "
                           "updated_at_utc_ms INTEGER NOT NULL)")))
    {
        throw std::runtime_error(query.lastError().text().toStdString());
    }
}

SqliteStudyProgressRepository::~SqliteStudyProgressRepository()
{
    const QString connection = m_connectionName;
    m_database.close();
    m_database = QSqlDatabase();
    QSqlDatabase::removeDatabase(connection);
}

auto SqliteStudyProgressRepository::save(const StudyProgressRecord& record)
    -> application::SaveResult
{
    QSqlQuery query(m_database);
    query.prepare(
        QStringLiteral("INSERT INTO study_progress(task_id,title,state,updated_at_utc_ms) "
                       "VALUES(?,?,?,?) ON CONFLICT(task_id) DO UPDATE SET "
                       "title=excluded.title,state=excluded.state,"
                       "updated_at_utc_ms=excluded.updated_at_utc_ms"));
    query.addBindValue(toQString(record.taskId));
    query.addBindValue(toQString(record.title));
    query.addBindValue(stateName(record.state));
    query.addBindValue(record.updatedAtUtcMs);
    if (!query.exec())
    {
        return application::RepositoryError{toUtf8(query.lastError().text())};
    }
    return std::monostate{};
}

auto SqliteStudyProgressRepository::loadAll() -> ProgressLoadResult
{
    QSqlQuery query(m_database);
    if (!query.exec(QStringLiteral("SELECT task_id,title,state,updated_at_utc_ms "
                                   "FROM study_progress ORDER BY updated_at_utc_ms DESC,task_id")))
    {
        return application::RepositoryError{toUtf8(query.lastError().text())};
    }

    std::vector<StudyProgressRecord> records;
    while (query.next())
    {
        domain::StudyTaskState state;
        if (!parseState(query.value(2).toString(), &state))
        {
            return application::RepositoryError{"database contains an unknown task state"};
        }
        records.push_back({toUtf8(query.value(0).toString()), toUtf8(query.value(1).toString()),
                           state, query.value(3).toLongLong()});
    }
    return records;
}

} // namespace studio::infrastructure
```

## 4. 数据库位置和验收

应用启动时用 `QStandardPaths::writableLocation(QStandardPaths::AppDataLocation)` 取得用户数据目录，创建后再构造仓储；不能写到当前工作目录或课程资料目录。

- 同一会话保存后重启，标题、消息顺序、角色和状态不变。
- 删除一个会话时外键级联删除消息。
- 在临时数据库中跑 `migrate()` 两次，第二次不重复建表。
- 插入失败时 transaction rollback，旧消息仍完整。
- 数据库里不保存 API key；消息正文是用户数据，安全章节会说明日志和备份边界。
- 进度状态按最后更新时间排序，未知数据库状态返回错误，不猜测成默认值。
