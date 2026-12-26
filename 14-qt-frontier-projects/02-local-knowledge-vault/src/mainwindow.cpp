#include "mainwindow.h"
#include "sqlite_store.h"
#include <QDir>
#include <QDesktopServices>
#include <QFile>
#include <QFileDialog>
#include <QFileInfo>
#include <QHBoxLayout>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QListWidgetItem>
#include <QMessageBox>
#include <QPushButton>
#include <QSaveFile>
#include <QStandardPaths>
#include <QTextEdit>
#include <QTextStream>
#include <QUrl>
#include <QVBoxLayout>
#include <QStringDecoder>
#include <functional>
namespace vault {
namespace {
bool supportedText(const QString& suffix)
{
    static const QStringList extensions = {
        "md", "txt", "cpp", "h", "hpp", "c", "cxx", "json", "csv", "log",
        "cmake", "yaml", "yml", "toml", "ps1", "py", "xml", "ini"
    };
    return extensions.contains(suffix.toLower());
}
}
MainWindow::MainWindow(QWidget* parent)
    : MainWindow(QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation) + "/vault.db", parent)
{
}
MainWindow::MainWindow(const QString& databasePath, QWidget* parent) : QWidget(parent)
{
    setWindowTitle(QStringLiteral("Local Knowledge Vault · 本地知识库")); resize(1100, 720);
    setStyleSheet("QWidget { background:#111722; color:#e6edf7; font-family:'Microsoft YaHei UI'; }"
                  "QLineEdit,QListWidget,QTextEdit { background:#171f2c; border:1px solid #2e3c50; border-radius:7px; padding:8px; }"
                  "QPushButton { background:#26364d; border:1px solid #374c69; border-radius:7px; padding:9px 13px; }"
                  "QPushButton:hover { background:#344a66; }");
    try { m_store = std::make_unique<SqliteStore>(databasePath); m_documents = m_store->loadAll(); }
    catch (const std::exception& e) {
        QMessageBox::critical(this, QStringLiteral("数据库错误"), QString::fromUtf8(e.what()));
    }
    auto* root = new QVBoxLayout(this);
    auto* title = new QLabel(QStringLiteral("LOCAL KNOWLEDGE VAULT  /  隐私优先的本地检索"));
    title->setStyleSheet("font-size:21px; font-weight:700; color:#90d8ff;");
    auto* intro = new QLabel(QStringLiteral("BM25 + SQLite · 离线可用 · 只索引本地文本"));
    intro->setStyleSheet("color:#93a3b9; padding-bottom:8px;");
    root->addWidget(title); root->addWidget(intro);
    auto* controls = new QHBoxLayout;
    auto* importButton = new QPushButton(QStringLiteral("导入资料目录"));
    m_query = new QLineEdit; m_query->setPlaceholderText(QStringLiteral("输入关键词，检索本地资料…"));
    m_query->setObjectName("query");
    auto* searchButton = new QPushButton(QStringLiteral("搜索"));
    auto* exportButton = new QPushButton(QStringLiteral("导出上下文包"));
    controls->addWidget(importButton); controls->addWidget(m_query, 1);
    controls->addWidget(searchButton); controls->addWidget(exportButton); root->addLayout(controls);
    auto* panes = new QHBoxLayout;
    m_resultList = new QListWidget; m_preview = new QTextEdit;
    m_resultList->setObjectName("results");
    m_preview->setObjectName("documentPreview");
    m_preview->setReadOnly(true); m_preview->setPlaceholderText(QStringLiteral("选择结果查看原文片段"));
    panes->addWidget(m_resultList, 1); panes->addWidget(m_preview, 2); root->addLayout(panes, 1);
    m_status = new QLabel; root->addWidget(m_status);
    m_status->setObjectName("importStatus");
    connect(importButton, &QPushButton::clicked, this, [this] { chooseAndImport(); });
    connect(searchButton, &QPushButton::clicked, this, [this] { search(); });
    connect(m_query, &QLineEdit::returnPressed, this, [this] { search(); });
    connect(m_resultList, &QListWidget::currentRowChanged, this, [this] { showSelected(); });
    connect(m_resultList, &QListWidget::itemDoubleClicked, this,
        [this](QListWidgetItem*) {
            const int row = m_resultList->currentRow();
            if (row >= 0 && row < m_results.size()) {
                const auto& doc = m_documents.at(m_results.at(row).documentIndex);
                QDesktopServices::openUrl(QUrl::fromLocalFile(doc.path));
            }
        });
    connect(exportButton, &QPushButton::clicked, this, [this] { exportContext(); });
    setStatus(QStringLiteral("已加载 %1 项；可选择 QtLearning 目录导入").arg(m_documents.size()));
}
MainWindow::~MainWindow() = default;

void MainWindow::chooseAndImport()
{
    importFolder(QFileDialog::getExistingDirectory(this, QStringLiteral("选择资料根目录")));
}
void MainWindow::importFolder(const QString& root)
{
    const QFileInfo directory(root);
    if (root.isEmpty() || !directory.isDir() || !m_store) return;
    constexpr qint64 maxFileBytes = 2 * 1024 * 1024;
    constexpr qint64 maxTotalBytes = 128LL * 1024 * 1024;
    constexpr int maxFiles = 5000;
    constexpr int maxDirectories = 20000;
    QVector<Document> imported;
    qint64 totalBytes = 0;
    int skipped = 0, visited = 0;
    const QString canonicalRoot = directory.canonicalFilePath();
    if (canonicalRoot.isEmpty()) return;
    QStringList pending{canonicalRoot};
    while (!pending.isEmpty() && visited < maxDirectories && imported.size() < maxFiles) {
        const QString current = pending.takeLast();
        ++visited;
        const QFileInfoList entries = QDir(current).entryInfoList(
            QDir::Files | QDir::Dirs | QDir::NoDotAndDotDot | QDir::Readable | QDir::Hidden,
            QDir::Name | QDir::DirsFirst);
        for (const QFileInfo& info : entries) {
            if (imported.size() >= maxFiles) break;
            if (info.isSymLink()) continue;
            if (info.isDir()) {
                const QString name = info.fileName();
                if (name == ".git" || name == ".build" || name == "build") continue;
                pending.append(info.absoluteFilePath()); continue;
            }
            Document doc;
            doc.id = info.absoluteFilePath(); doc.path = info.absoluteFilePath();
            doc.title = info.fileName();
            if (supportedText(info.suffix())) {
                if (info.size() < 0 || info.size() > maxFileBytes
                    || totalBytes + info.size() > maxTotalBytes) { ++skipped; continue; }
                QFile file(info.absoluteFilePath());
                if (!file.open(QIODevice::ReadOnly)) { ++skipped; continue; }
                QByteArray bytes = file.readAll(); totalBytes += bytes.size();
                if (bytes.startsWith("\xef\xbb\xbf")) bytes.remove(0, 3);
                QStringDecoder decoder(QStringDecoder::Utf8);
                QString text = decoder(bytes);
                if (decoder.hasError()) { ++skipped; continue; }
                doc.body = std::move(text);
            }
            imported.append(std::move(doc));
        }
    }
    try {
        m_store->replaceAll(imported); m_documents = m_store->loadAll();
        m_results.clear(); m_resultList->clear(); m_preview->clear();
        setStatus(QStringLiteral("资料目录 %1 项；文本体积 %2 MiB；跳过 %3 个超限/不可读文本。媒体只登记路径，双击由系统打开。")
            .arg(imported.size()).arg(totalBytes / (1024 * 1024)).arg(skipped));
    } catch (const std::exception& e) {
        QMessageBox::critical(this, QStringLiteral("导入失败"), QString::fromUtf8(e.what()));
    }
}
void MainWindow::search()
{
    m_results = rankDocuments(m_documents, m_query->text(), 50);
    m_resultList->clear();
    for (const SearchResult& result : m_results) {
        const Document& document = m_documents.at(result.documentIndex);
        auto* item = new QListWidgetItem(QStringLiteral("%1   ·   %2")
            .arg(document.title).arg(result.score, 0, 'f', 3));
        item->setToolTip(document.path); m_resultList->addItem(item);
    }
    if (m_results.isEmpty()) { m_preview->clear(); setStatus(QStringLiteral("没有匹配结果")); }
    else { m_resultList->setCurrentRow(0); setStatus(QStringLiteral("%1 条匹配；检索完全在本地运行").arg(m_results.size())); }
}
void MainWindow::showSelected()
{
    const int row = m_resultList->currentRow();
    if (row < 0 || row >= m_results.size()) return;
    const Document& document = m_documents.at(m_results.at(row).documentIndex);
    if (document.body.isEmpty()) {
        m_preview->setPlainText(QStringLiteral("媒体/非文本原件\n%1\n\n双击列表项可用系统关联程序打开。")
            .arg(document.path));
        return;
    }
    m_preview->setPlainText(QStringLiteral("%1\n%2\n\n%3")
        .arg(document.title, document.path, document.body.left(12000)));
}
void MainWindow::exportContext()
{
    if (m_results.isEmpty()) {
        QMessageBox::information(this, QStringLiteral("没有结果"), QStringLiteral("请先搜索本地资料。"));
        return;
    }
    const QString path = QFileDialog::getSaveFileName(this, QStringLiteral("导出检索上下文"),
        QStringLiteral("context_bundle.md"), QStringLiteral("Markdown 文件 (*.md)"));
    exportContextTo(path);
}
void MainWindow::exportContextTo(const QString& path)
{
    if (path.isEmpty() || m_results.isEmpty()) return;
    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        QMessageBox::warning(this, QStringLiteral("写入失败"), file.errorString()); return;
    }
    QTextStream stream(&file); stream.setEncoding(QStringConverter::Utf8);
    stream << "# 本地检索上下文\n\n查询：" << m_query->text() << "\n\n";
    int written = 0;
    for (const SearchResult& result : m_results) {
        if (written == 5) break;
        const Document& document = m_documents.at(result.documentIndex);
        if (document.body.isEmpty()) continue;
        stream << "## " << document.title << "\n\n来源：" << document.path
               << "\n\n" << document.body.left(6000) << "\n\n";
        ++written;
    }
    if (!file.commit()) { QMessageBox::warning(this, QStringLiteral("写入失败"), file.errorString()); return; }
    setStatus(QStringLiteral("上下文包已安全写入；发送到模型前请检查内容"));
}
void MainWindow::setStatus(const QString& text) { if (m_status) m_status->setText(text); }
}
