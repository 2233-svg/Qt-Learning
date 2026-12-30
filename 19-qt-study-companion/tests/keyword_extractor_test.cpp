#include "keywordextractor.h"

#include <QTest>
#include <QVariantMap>

class KeywordExtractorTest : public QObject
{
    Q_OBJECT
private slots:
    void extractsMixedLanguageAndPreservesLocations();
    void rejectsEmptyAndOversizeInput();
};

void KeywordExtractorTest::extractsMixedLanguageAndPreservesLocations()
{
    const QString text = QStringLiteral("版本说明\r\nSQLite 数据库迁移需要备份。\f"
                                       "数据库迁移前，先检查备份。\nSQLITE 数据库的备份请校验。");
    const auto result = KeywordExtractor::extract(text, true);
    QVERIFY2(!result.error, qPrintable(result.message));
    QVERIFY(!result.keywords.isEmpty());
    QVERIFY(result.keywords.size() <= 12);
    QVariantMap database, sqlite;
    for (const auto &entry : result.keywords) {
        const auto values = entry.toMap();
        const auto keyword = values.value(QStringLiteral("word")).toString();
        QVERIFY(values.value(QStringLiteral("excerpt")).toString().contains(keyword));
        if (keyword == QStringLiteral("数据库"))
            database = values;
        if (keyword.compare(QStringLiteral("SQLite"), Qt::CaseInsensitive) == 0) {
            QVERIFY(sqlite.isEmpty());
            sqlite = values;
        }
    }
    QVERIFY(!database.isEmpty());
    QCOMPARE(database.value(QStringLiteral("count")).toInt(), 3);
    QCOMPARE(database.value(QStringLiteral("page")).toInt(), 1);
    QCOMPARE(database.value(QStringLiteral("line")).toInt(), 2);
    QVERIFY(!sqlite.isEmpty());
    QCOMPARE(sqlite.value(QStringLiteral("count")).toInt(), 2);

    const auto secondPage = KeywordExtractor::extract(QStringLiteral("标题\f机器学习 机器学习"), true);
    QVERIFY(!secondPage.keywords.isEmpty());
    QCOMPARE(secondPage.keywords.first().toMap().value(QStringLiteral("page")).toInt(), 2);
    QCOMPARE(secondPage.keywords.first().toMap().value(QStringLiteral("line")).toInt(), 1);
}

void KeywordExtractorTest::rejectsEmptyAndOversizeInput()
{
    const auto empty = KeywordExtractor::extract(QStringLiteral(" \r\n\t"));
    QVERIFY(empty.keywords.isEmpty());
    QVERIFY(!empty.message.isEmpty());
    const auto punctuation = KeywordExtractor::extract(QStringLiteral("123 !@#$% 9876"));
    QVERIFY(punctuation.keywords.isEmpty());
    const auto oversized = KeywordExtractor::extract(QString(KeywordExtractor::TextLimit + 1, u'x'));
    QVERIFY(oversized.error);
    QVERIFY(oversized.keywords.isEmpty());
}

QTEST_GUILESS_MAIN(KeywordExtractorTest)

#include "keyword_extractor_test.moc"
