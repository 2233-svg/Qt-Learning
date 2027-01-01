#include "companionbehavior.h"

#include <QTime>

int relationshipPointsForInteraction()
{
    return 1;
}

int relationshipPointsForFocus(int focusMinutes)
{
    return qBound(1, focusMinutes / 5, 24);
}

QString relationshipStage(int points)
{
    if (points >= 140)
        return QStringLiteral("信赖");
    if (points >= 60)
        return QStringLiteral("默契");
    if (points >= 20)
        return QStringLiteral("熟悉");
    return QStringLiteral("初识");
}

QString relationshipStageHint(int points)
{
    if (points >= 140)
        return QStringLiteral("会主动留意你的学习节奏，也记得一起解决过的问题。");
    if (points >= 60)
        return QStringLiteral("已经熟悉你的习惯，提醒和建议会更有针对性。");
    if (points >= 20)
        return QStringLiteral("开始记住你的偏好，也会更自然地分享学习建议。");
    return QStringLiteral("先从问候、专注陪伴和一起复习开始积累。");
}

CompanionMood companionMood(const QTime &time, bool focusing, bool busy, bool hasError)
{
    if (hasError)
        return {QStringLiteral("concerned"), QStringLiteral("留意")};
    if (focusing)
        return {QStringLiteral("focused"), QStringLiteral("专注陪伴")};
    if (busy)
        return {QStringLiteral("curious"), QStringLiteral("思考中")};
    const int hour = time.hour();
    if (hour >= 22 || hour < 6)
        return {QStringLiteral("resting"), QStringLiteral("轻声陪伴")};
    if (hour >= 13 && hour < 15)
        return {QStringLiteral("relaxed"), QStringLiteral("午后伸展")};
    if (hour >= 6 && hour < 11)
        return {QStringLiteral("energetic"), QStringLiteral("精神饱满")};
    return {QStringLiteral("content"), QStringLiteral("平静陪伴")};
}

bool autonomousBehaviorDue(const QDateTime &now, const QDateTime &startedAt,
                           const QDateTime &lastInteraction, const QDateTime &lastAutonomous)
{
    if (!now.isValid() || !startedAt.isValid() || !lastInteraction.isValid())
        return false;
    const auto local = now.toLocalTime();
    if (local.time().hour() < 8 || local.time() >= QTime(22, 30))
        return false;
    if (startedAt.msecsTo(now) < 2 * 60 * 1000 || lastInteraction.msecsTo(now) < 8 * 60 * 1000)
        return false;
    return !lastAutonomous.isValid() || lastAutonomous.msecsTo(now) >= 20 * 60 * 1000;
}

CompanionBehavior chooseCompanionBehavior(const QDateTime &now, int bondPoints,
                                          const QStringList &topics, bool quietHours)
{
    if (quietHours)
        return {QStringLiteral("quiet"), QString(), QString(), QStringLiteral("neutral")};
    const auto local = now.toLocalTime();
    const int hour = local.time().hour();
    if (hour < 11) {
        return {QStringLiteral("greeting"), QStringLiteral("上午好"),
                QStringLiteral("我在。可以先花五分钟看看今天最想解决哪一件事。"),
                QStringLiteral("neutral")};
    }
    if (hour >= 12 && hour < 14) {
        return {QStringLiteral("break"), QStringLiteral("午后歇一会儿"),
                QStringLiteral("刚才专注于自己了吗？起来走走，喝口水，再继续。"),
                QStringLiteral("neutral")};
    }
    if (hour >= 16 && hour < 19 && !topics.isEmpty()) {
        const auto topic = topics.at((local.date().dayOfYear() + qMax(0, bondPoints)) % topics.size());
        return {QStringLiteral("explore"), QStringLiteral("自主探索"),
                QStringLiteral("我翻到之前接触过的「%1」。要不要挑一个片段一起弄懂？").arg(topic),
                QStringLiteral("neutral")};
    }
    if (bondPoints >= 20 && !topics.isEmpty()) {
        const auto topic = topics.at(local.date().dayOfYear() % topics.size());
        return {QStringLiteral("review"), QStringLiteral("一起回想"),
                QStringLiteral("用一句话说说「%1」讲的是什么？想不起来也没关系。").arg(topic),
                QStringLiteral("neutral")};
    }
    return {QStringLiteral("self-talk"), QStringLiteral("安静地在"),
            QStringLiteral("我先安静陪着你。需要复盘或查资料时叫我。"),
            QStringLiteral("neutral")};
}
