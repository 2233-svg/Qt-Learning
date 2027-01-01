#include "studycompanion.h"
#include "companionbehavior.h"

#include <QTime>

QString StudyCompanion::companionMood() const
{
    return ::companionMood(QTime::currentTime(), focusing(), chatBusy(), !m_chatError.isEmpty()).key;
}

QString StudyCompanion::companionMoodLabel() const
{
    return ::companionMood(QTime::currentTime(), focusing(), chatBusy(), !m_chatError.isEmpty()).label;
}

QString StudyCompanion::relationshipStage() const
{
    return ::relationshipStage(m_bondPoints);
}

QString StudyCompanion::relationshipStageHint() const
{
    return ::relationshipStageHint(m_bondPoints);
}

void StudyCompanion::refreshCompanionMood()
{
    const auto mood = ::companionMood(QTime::currentTime(), focusing(), chatBusy(), !m_chatError.isEmpty());
    if (mood.key == m_moodKey)
        return;
    m_moodKey = mood.key;
    emit companionMoodChanged();
}

void StudyCompanion::maybeAutonomousBehavior()
{
    refreshCompanionMood();
    if (!m_autonomousBehavior)
        return;
    const auto now = QDateTime::currentDateTimeUtc();
    const auto local = now.toLocalTime();
    if (!mayInterrupt() || busy() || voiceBusy() || voiceTrainerBusy())
        return;
    if (!autonomousBehaviorDue(now, m_proactiveStartedAt, m_lastUserInteraction, m_lastAutonomousBehavior))
        return;
    if (!canOfferProactiveReminder(local))
        return;
    const auto behavior = chooseCompanionBehavior(now, m_bondPoints,
        growthProfile().value(QStringLiteral("topics")).toStringList(), proactiveIsQuiet(local));
    if (behavior.key == QStringLiteral("quiet") || behavior.text.isEmpty())
        return;
    m_lastAutonomousBehavior = now;
    m_settings.setValue(QStringLiteral("companion/lastAutonomous"), now);
    reserveProactiveReminder(local);
    emit companionSpoke(behavior.title, behavior.text, behavior.tone);
}

bool StudyCompanion::setAutonomousBehavior(bool enabled)
{
    if (m_autonomousBehavior == enabled)
        return m_autonomousBehavior;
    m_autonomousBehavior = enabled;
    m_settings.setValue(QStringLiteral("companion/autonomous"), enabled);
    emit behaviorSettingsChanged();
    return m_autonomousBehavior;
}

void StudyCompanion::awardRelationship(int points)
{
    if (points <= 0)
        return;
    m_bondPoints = qBound(0, m_bondPoints + points, 1000000);
    m_settings.setValue(QStringLiteral("companion/bondPoints"), m_bondPoints);
    emit relationshipChanged();
}
