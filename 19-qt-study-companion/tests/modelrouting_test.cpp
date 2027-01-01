#include "modelrouting.h"

#include <QElapsedTimer>
#include <QTest>

class ModelRoutingTest : public QObject
{
    Q_OBJECT

private slots:
    void classifiesTasks_data();
    void classifiesTasks();
    void mapsStableKeys();
    void enforcesDailyBudget();
    void rollsOverAndClampsInputs();
    void benchmarksLargeRoutingBatch();
};

void ModelRoutingTest::classifiesTasks_data()
{
    QTest::addColumn<QString>("input");
    QTest::addColumn<bool>("sources");
    QTest::addColumn<bool>("images");
    QTest::addColumn<int>("expected");

    QTest::newRow("chat") << QStringLiteral("晚上好，今天有点累") << false << false
                          << static_cast<int>(TaskCategory::Chat);
    QTest::newRow("code_keyword") << QStringLiteral("这段 Qt 信号槽代码为什么编译报错") << false << false
                                  << static_cast<int>(TaskCategory::Code);
    QTest::newRow("code_fence") << QStringLiteral("解释一下 ```int main(){}```") << false << false
                                << static_cast<int>(TaskCategory::Code);
    QTest::newRow("knowledge") << QStringLiteral("解释一下虚拟内存和物理内存的区别") << false << false
                               << static_cast<int>(TaskCategory::Knowledge);
    QTest::newRow("sources") << QStringLiteral("帮我看看") << true << false
                             << static_cast<int>(TaskCategory::Knowledge);
    QTest::newRow("writing") << QStringLiteral("润色这封邮件，语气更正式") << false << false
                             << static_cast<int>(TaskCategory::Writing);
    QTest::newRow("vision") << QStringLiteral("这道电路题选什么") << false << true
                            << static_cast<int>(TaskCategory::Vision);
    QTest::newRow("empty") << QString() << false << false
                           << static_cast<int>(TaskCategory::Chat);
}

void ModelRoutingTest::classifiesTasks()
{
    QFETCH(QString, input);
    QFETCH(bool, sources);
    QFETCH(bool, images);
    QFETCH(int, expected);
    QCOMPARE(static_cast<int>(classifyTask(input, sources, images)), expected);
}

void ModelRoutingTest::mapsStableKeys()
{
    QCOMPARE(taskCategories().size(), 5);
    for (const auto category : taskCategories()) {
        TaskCategory parsed = TaskCategory::Chat;
        QVERIFY(taskCategoryForKey(taskCategoryKey(category), &parsed));
        QCOMPARE(parsed, category);
        QVERIFY(!taskCategoryLabel(category).isEmpty());
    }
    QVERIFY(!taskCategoryForKey(QStringLiteral("unknown")));
}

void ModelRoutingTest::enforcesDailyBudget()
{
    const QDate day(2027, 1, 1);
    DailyTokenBudget budget;
    QVERIFY(!budget.limited());
    QCOMPARE(budget.outputAllowance(500), -1);
    budget.setLimit(1000);
    budget.rollover(day);
    QCOMPARE(budget.remaining(), 1000);
    QCOMPARE(budget.outputAllowance(400), 600);
    QCOMPARE(budget.outputAllowance(1001), 0);
    budget.record(799, day);
    QVERIFY(!budget.warning());
    QVERIFY(!budget.exceeded());
    budget.record(1, day);
    QVERIFY(budget.warning());
    QVERIFY(!budget.exceeded());
    budget.record(200, day);
    QVERIFY(budget.exceeded());
    QCOMPARE(budget.remaining(), 0);
    QCOMPARE(budget.outputAllowance(0), 0);
    budget.setLimit(0);
    QVERIFY(!budget.warning());
    QVERIFY(!budget.exceeded());
    QCOMPARE(budget.remaining(), -1);
}

void ModelRoutingTest::rollsOverAndClampsInputs()
{
    DailyTokenBudget budget;
    budget.rollover(QDate(2027, 1, 1));
    budget.setLimit(-20);
    QCOMPARE(budget.limit(), 0);
    budget.setLimit(20'000'000'000LL);
    QCOMPARE(budget.limit(), 1'000'000'000LL);
    budget.record(-50, QDate(2027, 1, 1));
    QCOMPARE(budget.used(), 0);
    budget.record(120, QDate(2027, 1, 1));
    QCOMPARE(budget.used(), 120);
    budget.rollover(QDate(2027, 1, 2));
    QCOMPARE(budget.used(), 0);
    QCOMPARE(budget.remaining(), budget.limit());
}

void ModelRoutingTest::benchmarksLargeRoutingBatch()
{
    if (!qEnvironmentVariableIsSet("STUDY_BENCHMARK_COMPONENTS"))
        return;
    const QStringList inputs{QStringLiteral("这段 Qt 信号槽代码为什么编译报错"),
        QStringLiteral("解释一下虚拟内存和物理内存的区别"), QStringLiteral("润色这封邮件"),
        QStringLiteral("晚上好，今天有点累"), QStringLiteral("帮我总结这份资料")};
    QElapsedTimer timer;
    timer.start();
    int categories = 0;
    constexpr int runs = 10000;
    for (int index = 0; index < runs; ++index)
        categories += int(classifyTask(inputs.at(index % inputs.size()), index % 3 == 0, false));
    const double elapsedMs = timer.nsecsElapsed() / 1e6;
    QVERIFY(categories > 0);
    qInfo("task routing: %d classifications in %.2f ms (%.3f us/input)",
          runs, elapsedMs, elapsedMs * 1000.0 / runs);
}

QTEST_GUILESS_MAIN(ModelRoutingTest)

#include "modelrouting_test.moc"
