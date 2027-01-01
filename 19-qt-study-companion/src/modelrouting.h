#pragma once

#include <QDate>
#include <QList>
#include <QString>

enum class TaskCategory {
    Chat,
    Knowledge,
    Code,
    Writing,
    Vision
};

QList<TaskCategory> taskCategories();
TaskCategory classifyTask(const QString &input, bool hasLocalSources, bool hasImages);
QString taskCategoryKey(TaskCategory category);
QString taskCategoryLabel(TaskCategory category);
bool taskCategoryForKey(const QString &key, TaskCategory *category = nullptr);

class DailyTokenBudget
{
public:
    void rollover(const QDate &date);
    void setLimit(qint64 tokens);
    void record(qint64 tokens, const QDate &date);

    qint64 limit() const { return m_limit; }
    qint64 used() const { return m_used; }
    qint64 remaining() const;
    QDate date() const { return m_date; }
    bool limited() const { return m_limit > 0; }
    bool warning() const;
    bool exceeded() const;
    int outputAllowance(int estimatedInputTokens) const;

private:
    QDate m_date;
    qint64 m_used = 0;
    qint64 m_limit = 0;
};
