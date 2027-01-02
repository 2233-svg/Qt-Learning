#include "startupscreen.h"

#include <QApplication>
#include <QDir>
#include <QFile>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSet>
#include <QtTest>

namespace
{
QString sourceRoot()
{
    return QString::fromUtf8(STUDY_COMPANION_SOURCE_DIR);
}

QVector<StartupPoster> sourcePosters()
{
    const QString root = sourceRoot();
    return StartupScreen::readPosterManifest(
        root + QStringLiteral("/assets/startup-posters/startup-posters.json"),
        root + QStringLiteral("/assets/startup-posters/"));
}

int posterIndex(const QVector<StartupPoster> &posters, const QString &id)
{
    for (int index = 0; index < posters.size(); ++index) {
        if (posters.at(index).id == id)
            return index;
    }
    return -1;
}
}

class StartupScreenTest : public QObject
{
    Q_OBJECT

private slots:
    void posterManifestMatchesCharacterCatalog();
    void randomSelectionUsesMultiplePosters();
    void progressOnlyMovesForward();
    void paintsEditorialSplash();
};

void StartupScreenTest::posterManifestMatchesCharacterCatalog()
{
    const QString root = sourceRoot();
    QFile profileFile(root + QStringLiteral("/assets/character-profiles.json"));
    QVERIFY2(profileFile.open(QIODevice::ReadOnly), qPrintable(profileFile.errorString()));
    const QJsonObject profiles = QJsonDocument::fromJson(profileFile.readAll()).object();

    const QVector<StartupPoster> posters = sourcePosters();
    QCOMPARE(posters.size(), profiles.size());
    QSet<QString> seen;
    for (const StartupPoster &poster : posters) {
        QVERIFY(!poster.id.isEmpty());
        QVERIFY(!poster.name.isEmpty());
        QVERIFY(!poster.id.contains(QStringLiteral("qingyi"), Qt::CaseInsensitive));
        QVERIFY(!poster.name.contains(QStringLiteral("青衣")));
        QVERIFY(!poster.file.contains(QStringLiteral("qingyi"), Qt::CaseInsensitive));
        QVERIFY(profiles.contains(poster.character));
        QVERIFY(!seen.contains(poster.id));
        seen.insert(poster.id);
        QVERIFY2(QFileInfo::exists(poster.path), qPrintable(poster.path));
        QPixmap pixmap(poster.path);
        QVERIFY2(!pixmap.isNull(), qPrintable(poster.path));
        QCOMPARE(pixmap.size(), QSize(1080, 1620));
        QVERIFY(QFileInfo(poster.path).size() > 150000);
    }
    for (const QString &key : profiles.keys())
        QVERIFY2(seen.contains(key), qPrintable(key));
}

void StartupScreenTest::randomSelectionUsesMultiplePosters()
{
    const QVector<StartupPoster> posters = sourcePosters();
    QVERIFY(posters.size() >= 2);
    QSet<QString> selected;
    for (int attempt = 0; attempt < 16; ++attempt) {
        StartupScreen screen(posters, -1);
        QVERIFY(screen.hasPoster());
        QVERIFY(!screen.posterId().isEmpty());
        selected.insert(screen.posterId());
    }
    QVERIFY2(selected.size() >= 2,
             "sixteen random launches should not all show the same poster");
}

void StartupScreenTest::progressOnlyMovesForward()
{
    const QVector<StartupPoster> posters = sourcePosters();
    QVERIFY(!posters.isEmpty());
    StartupScreen screen(posters, 0);
    QCOMPARE(screen.progress(), 2);
    screen.setProgress(58, QStringLiteral("正在载入聊天记录"));
    QCOMPARE(screen.progress(), 58);
    QCOMPARE(screen.stageText(), QStringLiteral("正在载入聊天记录"));
    screen.setProgress(42, QStringLiteral("不应倒退"));
    QCOMPARE(screen.progress(), 58);
    QCOMPARE(screen.stageText(), QStringLiteral("不应倒退"));
    screen.setProgress(120, QStringLiteral("准备就绪"));
    QCOMPARE(screen.progress(), 100);
    screen.setProgress(-5, QString());
    QCOMPARE(screen.progress(), 100);
    QCOMPARE(screen.stageText(), QStringLiteral("准备就绪"));
}

void StartupScreenTest::paintsEditorialSplash()
{
    const QVector<StartupPoster> posters = sourcePosters();
    const int remielle = posterIndex(posters, QStringLiteral("remielle"));
    QVERIFY(remielle >= 0);
    StartupScreen screen(posters, remielle);
    QCOMPARE(screen.posterId(), QStringLiteral("remielle"));
    screen.show();
    QTest::qWait(30);

    screen.setProgress(10, QStringLiteral("正在检查数据目录"));
    const QImage lowProgress = screen.grab().toImage();
    screen.setProgress(70, QStringLiteral("正在载入技能与工具"));
    const QImage highProgress = screen.grab().toImage();
    QVERIFY(!lowProgress.isNull());
    QVERIFY(!highProgress.isNull());
    QVERIFY(lowProgress.width() >= 380);
    QVERIFY(lowProgress.height() >= 570);

    const qreal dpr = lowProgress.devicePixelRatio();
    const qreal logicalWidth = screen.width();
    const qreal logicalHeight = screen.height();
    const qreal side = qMax<qreal>(22.0, logicalWidth * 0.057);
    const qreal barHeight = qMax<qreal>(2.0, logicalHeight * 0.0034);
    const qreal bottomMargin = qMax<qreal>(15.0, logicalHeight * 0.027);
    const int sampleX = qRound((side + (logicalWidth - 2.0 * side) * 0.4) * dpr);
    const int sampleY = qRound((logicalHeight - bottomMargin - barHeight / 2.0) * dpr);
    QVERIFY(lowProgress.pixelColor(sampleX, sampleY)
            != highProgress.pixelColor(sampleX, sampleY));

    const QString outputDir = QDir(sourceRoot()).filePath(
        QStringLiteral("out/startup-posters-work"));
    QVERIFY(QDir().mkpath(outputDir));
    const QString previewPath = QDir(outputDir).filePath(
        QStringLiteral("splash-preview-remielle-70.png"));
    QVERIFY2(highProgress.save(previewPath), qPrintable(previewPath));

    // The completed state uses the same layout with a full bar.
    screen.setProgress(100, QStringLiteral("准备就绪"));
    const QImage complete = screen.grab().toImage();
    QVERIFY(complete.save(QDir(outputDir).filePath(
        QStringLiteral("splash-preview-remielle-100.png"))));
    screen.close();
}

QTEST_MAIN(StartupScreenTest)
#include "startup_screen_test.moc"
