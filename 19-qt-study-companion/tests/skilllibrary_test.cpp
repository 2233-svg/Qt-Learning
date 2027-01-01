#include "skilllibrary.h"

#include <QDir>
#include <QFile>
#include <QTemporaryDir>
#include <QElapsedTimer>
#include <QTest>

class SkillLibraryTest : public QObject
{
    Q_OBJECT

private slots:
    void installsFrontMatterAndDeduplicates();
    void rejectsInvalidFiles();
    void installsFoldersAndFallsBackToFolderName();
    void togglesEnabledStatePersistently();
    void removesSkillsAndRejectsBadIds();
    void truncatesEnabledInstructions();
    void benchmarksSkillLoadingAndPromptAssembly();
};

namespace
{
QString writeFile(const QDir &directory, const QString &name, const QByteArray &content)
{
    const QString path = directory.filePath(name);
    QFile file(path);
    if (!file.open(QIODevice::WriteOnly))
        return {};
    file.write(content);
    file.close();
    return path;
}
}

void SkillLibraryTest::installsFrontMatterAndDeduplicates()
{
    QTemporaryDir data;
    QTemporaryDir source;
    const QString path = writeFile(QDir(source.path()), QStringLiteral("review.md"),
        "---\nname: 代码审查\ndescription: 检查 Qt 代码的常见问题\n---\n先列出问题，再给出修改建议。\n");
    QVERIFY(!path.isEmpty());
    SkillLibrary library(QDir(data.path()).filePath(QStringLiteral("skills")));
    QVERIFY(library.load());
    QCOMPARE(library.installFile(path), QString());
    const auto rows = library.skills();
    QCOMPARE(rows.size(), 1);
    const auto skill = rows.first().toMap();
    QCOMPARE(skill.value(QStringLiteral("name")).toString(), QStringLiteral("代码审查"));
    QCOMPARE(skill.value(QStringLiteral("description")).toString(), QStringLiteral("检查 Qt 代码的常见问题"));
    QVERIFY(skill.value(QStringLiteral("enabled")).toBool());
    const QString instructions = library.enabledInstructions();
    QVERIFY(instructions.contains(QStringLiteral("代码审查")));
    QVERIFY(instructions.contains(QStringLiteral("先列出问题")));

    const QString installedId = library.lastInstalledId();
    QVERIFY(!installedId.isEmpty());
    // Same content again: no duplicate row, same id reported.
    QCOMPARE(library.installFile(path), QString());
    QCOMPARE(library.lastInstalledId(), installedId);
    QCOMPARE(library.skills().size(), 1);

    SkillLibrary reloaded(QDir(data.path()).filePath(QStringLiteral("skills")));
    QVERIFY(reloaded.load());
    QCOMPARE(reloaded.skills().size(), 1);
    QCOMPARE(reloaded.skills().first().toMap().value(QStringLiteral("name")).toString(), QStringLiteral("代码审查"));
}

void SkillLibraryTest::rejectsInvalidFiles()
{
    QTemporaryDir data;
    QTemporaryDir source;
    SkillLibrary library(QDir(data.path()).filePath(QStringLiteral("skills")));
    QVERIFY(library.load());

    QVERIFY(!library.installFile(QDir(source.path()).filePath(QStringLiteral("missing.md"))).isEmpty());

    const QString empty = writeFile(QDir(source.path()), QStringLiteral("empty.md"), QByteArray());
    QVERIFY(!library.installFile(empty).isEmpty());

    const QString binary = writeFile(QDir(source.path()), QStringLiteral("binary.md"),
        QByteArray("hello\x00world\xff", 12));
    QVERIFY(!library.installFile(binary).isEmpty());

    QByteArray huge;
    huge.fill('a', static_cast<qsizetype>(SkillLibrary::MaxSkillBytes) + 10);
    const QString oversized = writeFile(QDir(source.path()), QStringLiteral("huge.md"), huge);
    QVERIFY(!library.installFile(oversized).isEmpty());
    QVERIFY(library.skills().isEmpty());
}

void SkillLibraryTest::installsFoldersAndFallsBackToFolderName()
{
    QTemporaryDir data;
    QTemporaryDir source;
    const QDir root(source.path());
    QVERIFY(root.mkdir(QStringLiteral("笔记整理")));
    const QString skillPath = writeFile(QDir(root.filePath(QStringLiteral("笔记整理"))), QStringLiteral("SKILL.md"),
        "# 笔记整理\n把零散笔记归纳成主题列表。\n");
    QVERIFY(!skillPath.isEmpty());

    QVERIFY(root.mkdir(QStringLiteral("empty-folder")));
    SkillLibrary library(QDir(data.path()).filePath(QStringLiteral("skills")));
    QVERIFY(library.load());
    QVERIFY(!library.installFolder(QDir(source.path()).filePath(QStringLiteral("empty-folder"))).isEmpty());
    QVERIFY(!library.installFolder(QDir(source.path()).filePath(QStringLiteral("missing"))).isEmpty());

    QCOMPARE(library.installFolder(QDir(source.path()).filePath(QStringLiteral("笔记整理"))), QString());
    const auto skill = library.skills().first().toMap();
    QCOMPARE(skill.value(QStringLiteral("name")).toString(), QStringLiteral("笔记整理"));
    QVERIFY(skill.value(QStringLiteral("description")).toString().contains(QStringLiteral("主题列表")));

    const QString noHeading = writeFile(QDir(source.path()), QStringLiteral("plain.md"), "随手记录的一条规则。\n");
    QCOMPARE(library.installFile(noHeading), QString());
    bool sawPlain = false;
    for (const auto &row : library.skills())
        sawPlain = sawPlain || row.toMap().value(QStringLiteral("name")).toString() == QStringLiteral("plain");
    QVERIFY(sawPlain);
}

void SkillLibraryTest::togglesEnabledStatePersistently()
{
    QTemporaryDir data;
    QTemporaryDir source;
    const QString path = writeFile(QDir(source.path()), QStringLiteral("focus.md"), "# 专注提醒\n完成专注后先肯定具体进步。\n");
    const QString directory = QDir(data.path()).filePath(QStringLiteral("skills"));
    SkillLibrary library(directory);
    QVERIFY(library.load());
    QCOMPARE(library.installFile(path), QString());
    const QString id = library.lastInstalledId();
    QVERIFY(!library.enabledInstructions().isEmpty());

    QVERIFY(library.setEnabled(id, false).isEmpty());
    QVERIFY(library.enabledInstructions().isEmpty());
    QVERIFY(!library.skills().first().toMap().value(QStringLiteral("enabled")).toBool());

    SkillLibrary reloaded(directory);
    QVERIFY(reloaded.load());
    QVERIFY(!reloaded.skills().first().toMap().value(QStringLiteral("enabled")).toBool());
    QVERIFY(reloaded.enabledInstructions().isEmpty());
    QVERIFY(reloaded.setEnabled(id, true).isEmpty());
    QVERIFY(reloaded.enabledInstructions().contains(QStringLiteral("专注提醒")));
}

void SkillLibraryTest::removesSkillsAndRejectsBadIds()
{
    QTemporaryDir data;
    QTemporaryDir source;
    const QString path = writeFile(QDir(source.path()), QStringLiteral("delete-me.md"), "# 临时技能\n用完就删。\n");
    SkillLibrary library(QDir(data.path()).filePath(QStringLiteral("skills")));
    QVERIFY(library.load());
    QCOMPARE(library.installFile(path), QString());
    const QString id = library.lastInstalledId();
    QVERIFY(!library.setEnabled(QStringLiteral("../escape"), false).isEmpty());
    QVERIFY(!library.remove(QStringLiteral("../escape")).isEmpty());
    QVERIFY(!library.remove(QStringLiteral("not-an-id")).isEmpty());
    QVERIFY(library.remove(id).isEmpty());
    QVERIFY(library.skills().isEmpty());
    QVERIFY(!QDir(QDir(library.directory()).filePath(id)).exists());
    QVERIFY(!library.remove(id).isEmpty());
}

void SkillLibraryTest::truncatesEnabledInstructions()
{
    QTemporaryDir data;
    QTemporaryDir source;
    QByteArray body = "# 长技能\n";
    body += QByteArray(8000, 'x');
    body += "\n";
    const QString path = writeFile(QDir(source.path()), QStringLiteral("long.md"), body);
    SkillLibrary library(QDir(data.path()).filePath(QStringLiteral("skills")));
    QVERIFY(library.load());
    QCOMPARE(library.installFile(path), QString());
    const QString shortText = library.enabledInstructions(400);
    QVERIFY(shortText.contains(QStringLiteral("内容已截断")));
    QVERIFY(shortText.size() < 800);
    const QString full = library.enabledInstructions();
    QVERIFY(full.size() <= SkillLibrary::MaxInstructionChars + 300);
    QVERIFY(library.enabledInstructions(0).isEmpty());
}

void SkillLibraryTest::benchmarksSkillLoadingAndPromptAssembly()
{
    if (!qEnvironmentVariableIsSet("STUDY_BENCHMARK_COMPONENTS"))
        return;
    QTemporaryDir data;
    QTemporaryDir source;
    const QDir directory(source.path());
    const QDir destination(QDir(data.path()).filePath(QStringLiteral("skills")));
    SkillLibrary library(destination.absolutePath());
    QVERIFY(library.load());
    QElapsedTimer timer;
    timer.start();
    constexpr int installed = 100;
    for (int index = 0; index < installed; ++index) {
        const QString path = writeFile(directory, QStringLiteral("skill-%1.md").arg(index),
            QStringLiteral("# 技能 %1\n这是第 %1 条本地说明。\n").arg(index).toUtf8());
        QVERIFY(!path.isEmpty());
        QCOMPARE(library.installFile(path), QString());
    }
    const double installMs = timer.nsecsElapsed() / 1e6;
    timer.restart();
    SkillLibrary reloaded(destination.absolutePath());
    QVERIFY(reloaded.load());
    QCOMPARE(reloaded.skills().size(), installed);
    const double loadMs = timer.nsecsElapsed() / 1e6;
    timer.restart();
    qsizetype total = 0;
    constexpr int prompts = 1000;
    for (int index = 0; index < prompts; ++index)
        total += reloaded.enabledInstructions().size();
    const double promptMs = timer.nsecsElapsed() / 1e6;
    QVERIFY(total > 0);
    qInfo("skills: install %d files %.2f ms, reload all %.2f ms, %d capped prompt builds %.2f ms",
          installed, installMs, loadMs, prompts, promptMs);
}

QTEST_GUILESS_MAIN(SkillLibraryTest)
#include "skilllibrary_test.moc"
