#pragma once

#include <QDateTime>
#include <QString>
#include <QStringList>

struct CompanionMood
{
    QString key;
    QString label;
};

struct CompanionBehavior
{
    QString key;
    QString title;
    QString text;
    QString tone;
};

int relationshipPointsForInteraction();
int relationshipPointsForFocus(int focusMinutes);
QString relationshipStage(int points);
QString relationshipStageHint(int points);
CompanionMood companionMood(const QTime &time, bool focusing, bool busy, bool hasError);
bool autonomousBehaviorDue(const QDateTime &now, const QDateTime &startedAt,
                           const QDateTime &lastInteraction, const QDateTime &lastAutonomous);
CompanionBehavior chooseCompanionBehavior(const QDateTime &now, int bondPoints,
                                          const QStringList &topics, bool quietHours);
