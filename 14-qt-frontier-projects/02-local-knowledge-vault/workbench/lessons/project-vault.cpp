#include "project_qt.hpp"
#include "mainwindow.h"
#include "sqlite_store.h"

#include <QApplication>
#include <QDir>
#include <QFile>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QTemporaryDir>
#include <QTextEdit>

bool writeFile(const QString& path, const QByteArray& bytes)
{
    QFile file(path);
    return file.open(QIODevice::WriteOnly) && file.write(bytes) == bytes.size();
}

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QTemporaryDir sandbox;
    if (!sandbox.isValid() || !QDir(sandbox.path()).mkpath("notes/subfolder"))
        return 1;
    if (!writeFile(sandbox.filePath("notes/subfolder/泵站记录.md"), "valve pump pump filter")
        || !writeFile(sandbox.filePath("notes/report.txt"), "branch history")
        || !writeFile(sandbox.filePath("notes/bad.txt"), QByteArray::fromHex("c0af")))
        return 1;

    const auto database = sandbox.filePath("vault.sqlite");
    vault::MainWindow window(database);
    if (app.arguments().contains("--import")) {
        window.importFolder(sandbox.filePath("notes"));
        window.importFolder(sandbox.filePath("notes"));
        vault::SqliteStore store(database);
        const auto documents = store.loadAll();
        const auto* status = window.findChild<QLabel*>("importStatus");
        if (!status)
            return 1;
        lesson::projectCheck("imported", documents.size() == 2, "递归导入、坏编码拒收、重复导入后回读",
            {{"数据库条目", lesson::number(documents.size())}, {"导入状态", status->text().toStdString()}});
        lesson::widget("真实导入状态：两份资料，坏编码已跳过", window);
        return 0;
    }

    window.importFolder(sandbox.filePath("notes"));
    vault::MainWindow reopened(database);
    auto* query = reopened.findChild<QLineEdit*>("query");
    const auto* results = reopened.findChild<QListWidget*>("results");
    const auto* preview = reopened.findChild<QTextEdit*>("documentPreview");
    if (!query || !results || !preview)
        return 1;
    query->setText("pump");
    reopened.search();
    const bool matched = results->count() == 1 && preview->toPlainText().contains("pump");
    lesson::projectCheck("retrieved", matched, "重开数据库后排名和正文都能恢复",
        {{"匹配数", lesson::number(results->count())}, {"预览含正文", lesson::yes(matched)}});
    lesson::widget("真实窗口：BM25 结果及来源正文", reopened);

    QFile exported(sandbox.filePath("context.md"));
    reopened.exportContextTo(exported.fileName());
    const QByteArray markdown = exported.open(QIODevice::ReadOnly) ? exported.readAll() : QByteArray{};
    const bool scoped = markdown.contains("valve pump") && !markdown.contains("branch history");
    lesson::projectCheck("exported", scoped, "只原子导出本次命中的正文和来源",
        {{"导出字节", lesson::number(markdown.size())}, {"限本次命中", lesson::yes(scoped)}});
    QTextEdit context;
    context.setObjectName("exportedMarkdown");
    context.setWindowTitle("实际导出的 context.md");
    context.setReadOnly(true);
    context.setPlainText(QString::fromUtf8(markdown));
    context.resize(760, 410);
    lesson::widget("导出文件回读：显示 Markdown 原文和实际来源", context);
}
