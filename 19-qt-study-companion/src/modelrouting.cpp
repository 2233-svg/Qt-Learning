#include "modelrouting.h"

#include <QRegularExpression>
#include <QtMath>

QList<TaskCategory> taskCategories()
{
    return {TaskCategory::Chat, TaskCategory::Knowledge, TaskCategory::Code,
            TaskCategory::Writing, TaskCategory::Vision};
}

TaskCategory classifyTask(const QString &input, bool hasLocalSources, bool hasImages)
{
    if (hasImages)
        return TaskCategory::Vision;
    const auto text = input.trimmed();
    static const QRegularExpression code(QStringLiteral(
        R"((```|`[^`\n]+`|\b(?:c\+\+|cpp|c#|python|javascript|typescript|java|rust|golang|qt|qml|sql|html|css|cmake|git)\b|代码|编程|算法|函数|类名|编译|链接错误|运行报错|堆栈|异常|调试|重构|单元测试|接口设计|正则|代码审查))"),
        QRegularExpression::CaseInsensitiveOption);
    if (code.match(text).hasMatch())
        return TaskCategory::Code;
    static const QRegularExpression writing(
        QStringLiteral(R"((翻译|润色|改写|扩写|缩写|文案|邮件|作文|演讲稿|周报|总结成|整理成|提纲|标题|起名|写一段|写一篇))"));
    if (writing.match(text).hasMatch())
        return TaskCategory::Writing;
    static const QRegularExpression knowledge(
        QStringLiteral(R"((解释|原理|概念|区别|为什么|为何|如何理解|怎么理解|证明|推导|分析|资料|文献|知识点|定义|成因|影响|比较|对比|来源|事实核查))"));
    if (hasLocalSources || knowledge.match(text).hasMatch())
        return TaskCategory::Knowledge;
    return TaskCategory::Chat;
}

QString taskCategoryKey(TaskCategory category)
{
    switch (category) {
    case TaskCategory::Knowledge: return QStringLiteral("knowledge");
    case TaskCategory::Code: return QStringLiteral("code");
    case TaskCategory::Writing: return QStringLiteral("writing");
    case TaskCategory::Vision: return QStringLiteral("vision");
    case TaskCategory::Chat: break;
    }
    return QStringLiteral("chat");
}

QString taskCategoryLabel(TaskCategory category)
{
    switch (category) {
    case TaskCategory::Knowledge: return QStringLiteral("知识问答");
    case TaskCategory::Code: return QStringLiteral("代码");
    case TaskCategory::Writing: return QStringLiteral("写作与翻译");
    case TaskCategory::Vision: return QStringLiteral("图片理解");
    case TaskCategory::Chat: break;
    }
    return QStringLiteral("日常闲聊");
}

bool taskCategoryForKey(const QString &key, TaskCategory *category)
{
    for (const auto candidate : taskCategories()) {
        if (taskCategoryKey(candidate) == key) {
            if (category)
                *category = candidate;
            return true;
        }
    }
    return false;
}

void DailyTokenBudget::rollover(const QDate &date)
{
    if (m_date == date)
        return;
    m_date = date;
    m_used = 0;
}

void DailyTokenBudget::setLimit(qint64 tokens)
{
    m_limit = qBound<qint64>(qint64(0), tokens, qint64(1'000'000'000));
}

void DailyTokenBudget::record(qint64 tokens, const QDate &date)
{
    rollover(date);
    if (tokens > 0)
        m_used = qMin<qint64>(1'000'000'000, m_used + tokens);
}

qint64 DailyTokenBudget::remaining() const
{
    return m_limit > 0 ? qMax<qint64>(0, m_limit - m_used) : -1;
}

bool DailyTokenBudget::warning() const
{
    return m_limit > 0 && m_used >= (m_limit * 4 + 4) / 5;
}

bool DailyTokenBudget::exceeded() const
{
    return m_limit > 0 && m_used >= m_limit;
}

int DailyTokenBudget::outputAllowance(int estimatedInputTokens) const
{
    if (m_limit <= 0)
        return -1;
    const auto available = remaining() - qMax(0, estimatedInputTokens);
    return static_cast<int>(qBound<qint64>(qint64(0), available, qint64(1'000'000)));
}
