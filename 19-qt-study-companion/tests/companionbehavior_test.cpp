#include "companionbehavior.h"

#include <QTest>
#include <QTime>

class CompanionBehaviorTest : public QObject
{
    Q_OBJECT

private slots:
    void growsRelationshipStages();
    void scoresInteractionAndFocus();
    void derivesMoodFromStateAndTime();
    void schedulesAutonomousBehaviorByActivity();
    void choosesBehaviorForTimeAndBond();
};

void CompanionBehaviorTest::growsRelationshipStages()
{
    QCOMPARE(relationshipStage(0), QStringLiteral("初识"));
    QCOMPARE(relationshipStage(19), QStringLiteral("初识"));
    QCOMPARE(relationshipStage(20), QStringLiteral("熟悉"));
    QCOMPARE(relationshipStage(59), QStringLiteral("熟悉"));
    QCOMPARE(relationshipStage(60), QStringLiteral("默契"));
    QCOMPARE(relationshipStage(139), QStringLiteral("默契"));
    QCOMPARE(relationshipStage(140), QStringLiteral("信赖"));
    QCOMPARE(relationshipStage(1000), QStringLiteral("信赖"));
    QCOMPARE(relationshipStage(0), relationshipStage(-10));
    QVERIFY(!relationshipStageHint(0).isEmpty());
    QVERIFY(relationshipStageHint(0) != relationshipStageHint(140));
}

void CompanionBehaviorTest::scoresInteractionAndFocus()
{
    QCOMPARE(relationshipPointsForInteraction(), 1);
    QCOMPARE(relationshipPointsForFocus(1), 1);
    QCOMPARE(relationshipPointsForFocus(25), 5);
    QCOMPARE(relationshipPointsForFocus(60), 12);
    QCOMPARE(relationshipPointsForFocus(600), 24);
}

void CompanionBehaviorTest::derivesMoodFromStateAndTime()
{
    QCOMPARE(companionMood(QTime(10, 0), false, false, true).key, QStringLiteral("concerned"));
    QCOMPARE(companionMood(QTime(10, 0), true, true, false).key, QStringLiteral("focused"));
    QCOMPARE(companionMood(QTime(10, 0), false, true, false).key, QStringLiteral("curious"));
    QCOMPARE(companionMood(QTime(23, 0), false, false, false).key, QStringLiteral("resting"));
    QCOMPARE(companionMood(QTime(5, 0), false, false, false).key, QStringLiteral("resting"));
    QCOMPARE(companionMood(QTime(14, 0), false, false, false).key, QStringLiteral("relaxed"));
    QCOMPARE(companionMood(QTime(8, 0), false, false, false).key, QStringLiteral("energetic"));
    QCOMPARE(companionMood(QTime(16, 0), false, false, false).key, QStringLiteral("content"));
    QVERIFY(!companionMood(QTime(10, 0), false, false, false).label.isEmpty());
}

void CompanionBehaviorTest::schedulesAutonomousBehaviorByActivity()
{
    const QDate day(2027, 1, 2);
    const auto at = [&day](int hour, int minute) { return QDateTime(day, QTime(hour, minute)); };
    const auto now = at(10, 0);
    QVERIFY(autonomousBehaviorDue(now, at(9, 50), at(9, 50), {}));
    QVERIFY(!autonomousBehaviorDue(now, at(9, 50), at(9, 50), at(9, 45)));
    QVERIFY(autonomousBehaviorDue(now, at(9, 50), at(9, 50), at(9, 30)));
    QVERIFY(!autonomousBehaviorDue(now, at(9, 59), at(9, 50), {}));
    QVERIFY(!autonomousBehaviorDue(now, at(9, 50), at(9, 55), {}));
    QVERIFY(!autonomousBehaviorDue(at(23, 0), at(22, 50), at(22, 50), {}));
    QVERIFY(!autonomousBehaviorDue(at(7, 59), at(7, 50), at(7, 50), {}));
    QVERIFY(autonomousBehaviorDue(at(22, 29), at(22, 0), at(22, 0), {}));
    QVERIFY(!autonomousBehaviorDue(at(22, 30), at(22, 0), at(22, 0), {}));
    QVERIFY(!autonomousBehaviorDue({}, at(9, 50), at(9, 50), {}));
    QVERIFY(!autonomousBehaviorDue(now, {}, at(9, 50), {}));
    QVERIFY(!autonomousBehaviorDue(now, at(9, 50), {}, {}));
}

void CompanionBehaviorTest::choosesBehaviorForTimeAndBond()
{
    const QDate day(2027, 1, 2);
    const auto at = [&day](int hour, int minute) { return QDateTime(day, QTime(hour, minute)); };
    const QStringList topics{QStringLiteral("Qt 信号槽"), QStringLiteral("电路暂态")};
    QCOMPARE(chooseCompanionBehavior(at(9, 0), 0, topics, true).key, QStringLiteral("quiet"));
    QVERIFY(chooseCompanionBehavior(at(9, 0), 0, topics, true).text.isEmpty());
    QCOMPARE(chooseCompanionBehavior(at(9, 0), 0, topics, false).key, QStringLiteral("greeting"));
    QCOMPARE(chooseCompanionBehavior(at(12, 30), 0, topics, false).key, QStringLiteral("break"));
    const auto explore = chooseCompanionBehavior(at(17, 0), 5, topics, false);
    QCOMPARE(explore.key, QStringLiteral("explore"));
    const auto expected = topics.at((day.dayOfYear() + 5) % topics.size());
    QVERIFY(explore.text.contains(expected));
    const auto review = chooseCompanionBehavior(at(20, 0), 25, topics, false);
    QCOMPARE(review.key, QStringLiteral("review"));
    QVERIFY(review.text.contains(topics.at(day.dayOfYear() % topics.size())));
    const auto alone = chooseCompanionBehavior(at(20, 0), 5, {}, false);
    QCOMPARE(alone.key, QStringLiteral("self-talk"));
    QVERIFY(!alone.text.isEmpty());
    QCOMPARE(chooseCompanionBehavior(at(17, 0), 5, {}, false).key, QStringLiteral("self-talk"));
}

QTEST_MAIN(CompanionBehaviorTest)
#include "companionbehavior_test.moc"
