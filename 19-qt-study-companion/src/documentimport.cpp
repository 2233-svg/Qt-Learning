#include "documentimport.h"
#include "documentarchive.h"
#include "documentocr.h"
#include "documentai.h"
#include "knowledgestore.h"
#include "officedocument.h"

#include <QCoreApplication>
#include <QJsonArray>
#include <QUrl>
#include <QCryptographicHash>
#include <QDateTime>
#include <QDir>
#include <QElapsedTimer>
#include <QFile>
#include <QImageReader>
#include <QProcess>
#include <QProcessEnvironment>
#include <QRegularExpression>
#include <QSaveFile>
#include <QSet>
#include <QStandardPaths>
#include <QStringDecoder>
#include <QTemporaryDir>
#include <QThread>
#include <QXmlStreamReader>
#include <algorithm>
#include <numeric>
#include <optional>
#include <utility>

namespace
{
constexpr qint64 FileLimit = 512LL * 1024 * 1024;
constexpr qint64 ArchiveBudget = 2LL * 1024 * 1024 * 1024;
constexpr qsizetype ExtractLimit = 96 * 1024 * 1024;
constexpr qsizetype MaxBatchFiles = 2048;

QString tr(const char *message) { return QCoreApplication::translate("DocumentImport", message); }
bool interrupted() { return QThread::currentThread()->isInterruptionRequested(); }

struct Entry {
    QFileInfo file;
    QString label;
    QString unavailable;
    QString sourcePath;
};

struct Parsed {
    QString text;
    QString hash;
    QString error;
    int pages = 0;
    bool duplicate = false;
    QList<int> reviewPages;
    QHash<int, QString> selectableText;
    int blankPages = 0;
    bool existingReview = false;
    std::shared_ptr<QTemporaryDir> scratch;
    QString snapshot;
    qint64 documentId = 0;
};

const QSet<QString> textFormats{QStringLiteral("txt"), QStringLiteral("text"), QStringLiteral("md"), QStringLiteral("markdown"),
    QStringLiteral("csv"), QStringLiteral("tsv"), QStringLiteral("json"), QStringLiteral("jsonl"),
    QStringLiteral("ndjson"), QStringLiteral("xml"), QStringLiteral("log"), QStringLiteral("rst"),
    QStringLiteral("yaml"), QStringLiteral("yml"), QStringLiteral("toml"), QStringLiteral("ini"),
    QStringLiteral("cfg"), QStringLiteral("conf"), QStringLiteral("tex"), QStringLiteral("sql"),
    QStringLiteral("srt"), QStringLiteral("vtt")};
const QSet<QString> htmlFormats{QStringLiteral("html"), QStringLiteral("htm"), QStringLiteral("xhtml")};
const QSet<QString> legacyOfficeFormats{QStringLiteral("doc"), QStringLiteral("xls"), QStringLiteral("ppt")};
const QSet<QString> codeFormats{
    QStringLiteral("c"), QStringLiteral("h"), QStringLiteral("cc"), QStringLiteral("cpp"), QStringLiteral("cxx"),
    QStringLiteral("hh"), QStringLiteral("hpp"), QStringLiteral("hxx"), QStringLiteral("inl"), QStringLiteral("ipp"),
    QStringLiteral("ixx"), QStringLiteral("cppm"), QStringLiteral("m"), QStringLiteral("mm"),
    QStringLiteral("py"), QStringLiteral("pyw"), QStringLiteral("pyi"), QStringLiteral("java"), QStringLiteral("kt"),
    QStringLiteral("kts"), QStringLiteral("cs"), QStringLiteral("fs"), QStringLiteral("fsx"), QStringLiteral("go"),
    QStringLiteral("rs"), QStringLiteral("swift"), QStringLiteral("rb"), QStringLiteral("php"), QStringLiteral("lua"),
    QStringLiteral("js"), QStringLiteral("jsx"), QStringLiteral("mjs"), QStringLiteral("cjs"), QStringLiteral("ts"),
    QStringLiteral("tsx"), QStringLiteral("vue"), QStringLiteral("svelte"), QStringLiteral("css"),
    QStringLiteral("scss"), QStringLiteral("less"), QStringLiteral("qml"), QStringLiteral("qrc"),
    QStringLiteral("sh"), QStringLiteral("bash"), QStringLiteral("zsh"), QStringLiteral("fish"), QStringLiteral("ps1"),
    QStringLiteral("psm1"), QStringLiteral("psd1"), QStringLiteral("bat"), QStringLiteral("cmd"),
    QStringLiteral("cmake"), QStringLiteral("mk"), QStringLiteral("gradle"), QStringLiteral("props"),
    QStringLiteral("targets"), QStringLiteral("vcxproj"), QStringLiteral("sln"), QStringLiteral("patch"),
    QStringLiteral("diff"), QStringLiteral("dockerfile"), QStringLiteral("makefile"),
    QStringLiteral("gitignore"), QStringLiteral("gitattributes"), QStringLiteral("editorconfig")
};
const QSet<QString> officeFormats{QStringLiteral("docx"), QStringLiteral("docm"), QStringLiteral("pptx"),
    QStringLiteral("pptm"), QStringLiteral("xlsx"), QStringLiteral("xlsm"), QStringLiteral("vsdx"),
    QStringLiteral("odt"), QStringLiteral("ods"), QStringLiteral("odp"), QStringLiteral("epub")};
const QSet<QString> imageFormats{QStringLiteral("png"), QStringLiteral("jpg"), QStringLiteral("jpeg"),
    QStringLiteral("bmp"), QStringLiteral("webp"), QStringLiteral("tif"), QStringLiteral("tiff"), QStringLiteral("gif")};
const QSet<QString> archiveFormats{QStringLiteral("zip"), QStringLiteral("rar"), QStringLiteral("7z"),
    QStringLiteral("tar"), QStringLiteral("tar.gz"), QStringLiteral("tgz"), QStringLiteral("tar.xz"),
    QStringLiteral("txz"), QStringLiteral("tar.bz2"), QStringLiteral("tbz2")};

QString format(const QFileInfo &file)
{
    const QString name = file.fileName().toLower();
    if (name == QStringLiteral("makefile") || name == QStringLiteral("gnumakefile"))
        return QStringLiteral("makefile");
    if (name == QStringLiteral("dockerfile") || name.startsWith(QStringLiteral("dockerfile.")))
        return QStringLiteral("dockerfile");
    for (const auto &suffix : {QStringLiteral("tar.gz"), QStringLiteral("tar.xz"), QStringLiteral("tar.bz2")}) {
        if (name.endsWith(u'.' + suffix))
            return suffix;
    }
    return file.suffix().toLower();
}

bool supported(const QString &suffix)
{
    return textFormats.contains(suffix) || codeFormats.contains(suffix) || officeFormats.contains(suffix) || imageFormats.contains(suffix)
        || archiveFormats.contains(suffix) || suffix == QStringLiteral("pdf") || htmlFormats.contains(suffix)
        || legacyOfficeFormats.contains(suffix);
}

bool expandArchive(const Entry &entry, const QDir &temporary, QList<Entry> &expanded,
                   qint64 &unpacked, qsizetype &sequence, int depth = 0)
{
    if (!entry.unavailable.isEmpty() || !archiveFormats.contains(format(entry.file))
        || entry.file.isDir() || entry.file.isSymLink() || entry.file.isJunction()) {
        if (expanded.size() >= MaxBatchFiles)
            return false;
        expanded.append(entry);
        return true;
    }
    const auto addFailure = [&](const QString &error) {
        if (expanded.size() >= MaxBatchFiles)
            return false;
        expanded.append({entry.file, entry.label, error});
        return true;
    };
    if (depth >= 3 || entry.file.size() < 1 || entry.file.size() > FileLimit)
        return addFailure(tr("压缩包过大、为空或嵌套超过 3 层。"));
    QList<Entry> staged;
    const QString error = DocumentArchive::visit(entry.file.absoluteFilePath(), [&](const DocumentArchive::Member &member,
                                                                                   const DocumentArchive::Read &next) {
        if (staged.size() + expanded.size() >= MaxBatchFiles)
            return false;
        const QString label = entry.label + QStringLiteral("!/") + member.path;
        const QString extension = format(QFileInfo(member.path));
        if (!supported(extension)) {
            staged.append({{}, label, tr("压缩包内的文件格式暂不支持。")});
            return true;
        }
        if (member.size > FileLimit || member.size > ArchiveBudget - unpacked)
            return false;
        QFile file(temporary.filePath(QString::number(++sequence) + u'.' + extension));
        if (!file.open(QIODevice::WriteOnly | QIODevice::NewOnly))
            return false;
        QByteArray buffer(256 * 1024, Qt::Uninitialized);
        qint64 count = 0, written = 0;
        while ((count = next(buffer.data(), buffer.size())) > 0) {
            if (count > FileLimit - written || count > ArchiveBudget - unpacked
                || file.write(buffer.constData(), count) != count)
                return false;
            written += count;
            unpacked += count;
        }
        if (count < 0 || (member.size >= 0 && written != member.size) || !file.flush())
            return false;
        file.close();
        staged.append({QFileInfo(file.fileName()), label, {}});
        return true;
    });
    if (!error.isEmpty())
        return addFailure(error);
    const QFileInfo afterReading(entry.file.absoluteFilePath());
    if (afterReading.size() != entry.file.size() || afterReading.lastModified() != entry.file.lastModified())
        return addFailure(tr("压缩包在读取期间发生变化，请重试。"));
    if (staged.isEmpty())
        return addFailure(tr("压缩包没有可读取的成员。"));
    for (const auto &member : staged) {
        if (!expandArchive(member, temporary, expanded, unpacked, sequence, depth + 1))
            return false;
    }
    return true;
}

bool collect(const QFileInfo &file, const QString &label, QList<Entry> &entries,
             QSet<QString> &seen, int depth = 0)
{
    if (interrupted() || entries.size() >= MaxBatchFiles || depth > 32)
        return false;
    if (file.isDir() && !file.isSymLink() && !file.isJunction() && file.isReadable()) {
        const auto children = QDir(file.absoluteFilePath()).entryInfoList(
            QDir::AllEntries | QDir::Hidden | QDir::System | QDir::NoDotAndDotDot, QDir::DirsFirst | QDir::Name);
        if (!children.isEmpty()) {
            for (const auto &child : children) {
                if (!collect(child, label + u'/' + child.fileName(), entries, seen, depth + 1))
                    return false;
            }
            return true;
        }
    }
    const QString path = file.canonicalFilePath();
    if (file.isSymLink() || file.isJunction() || path.isEmpty() || !seen.contains(path)) {
        if (!file.isSymLink() && !file.isJunction() && !path.isEmpty())
            seen.insert(path);
        entries.append({file, label, {}, file.absoluteFilePath()});
    }
    return true;
}

QString pdfTool(const QString &tool)
{
    const QString bundled = QDir(QCoreApplication::applicationDirPath()).filePath(
        QStringLiteral("pdf-runtime/bin/") + tool + QStringLiteral(".exe"));
    return QFileInfo(bundled).isFile() ? bundled : QStandardPaths::findExecutable(tool);
}

struct CommandResult {
    QByteArray output;
    QString error;
};

enum class DiagnosticPolicy { Strict, RasterForReview };

CommandResult extract(const QString &tool, const QStringList &arguments, qsizetype limit, int timeout,
                      DiagnosticPolicy policy = DiagnosticPolicy::Strict)
{
    if (tool.isEmpty())
        return {{}, tr("缺少对应的本地解析工具。")};
    QProcess process;
    auto environment = QProcessEnvironment::systemEnvironment();
    environment.insert(QStringLiteral("LC_ALL"), QStringLiteral("C"));
    process.setProcessEnvironment(environment);
    process.start(tool, arguments);
    if (!process.waitForStarted(3000))
        return {{}, tr("无法启动本地解析工具。")};
    process.closeWriteChannel();
    QByteArray output, diagnostics;
    QElapsedTimer timer;
    timer.start();
    while (true) {
        output.append(process.readAllStandardOutput());
        diagnostics.append(process.readAllStandardError());
        if (output.size() > limit || diagnostics.size() > 65536 || interrupted() || timer.elapsed() > timeout) {
            if (process.state() != QProcess::NotRunning) {
                process.kill();
                process.waitForFinished(2000);
            }
            return {{}, interrupted() ? tr("已取消。") : tr("解析超时或输出超过安全上限。")};
        }
        if (process.state() == QProcess::NotRunning)
            break;
        process.waitForReadyRead(50);
    }
    if (process.exitStatus() != QProcess::NormalExit || process.exitCode() != 0)
        return {{}, tr("解析器报告错误或警告，请检查文件是否加密、损坏或缺少字体映射。")};
    // Windows Poppler may report missing display-font mappings while initializing
    // rasterization. The raster is only a draft and the native PDF text stays
    // available for review. File, encoding and other errors still stop import.
    static const QRegularExpression fontMapping(QStringLiteral("^Syntax Error: No display font for '[^']+'$"));
    for (const auto &diagnostic : diagnostics.split('\n')) {
        const auto line = diagnostic.trimmed();
        if (!line.isEmpty() && (policy != DiagnosticPolicy::RasterForReview
            || !fontMapping.match(QString::fromLocal8Bit(line)).hasMatch()))
            return {{}, tr("解析器报告错误或警告，请检查文件是否加密、损坏或缺少字体映射。")};
    }
    return {output, {}};
}

QString decode(const QByteArray &bytes)
{
    const auto encoding = QStringConverter::encodingForData(bytes).value_or(QStringConverter::Utf8);
    QStringDecoder decoder(encoding, QStringConverter::Flag::Stateless);
    const QString decoded = decoder.decode(bytes);
    return !decoder.hasError() && !decoded.contains(QChar::Null) && !decoded.contains(QChar::ReplacementCharacter)
        ? decoded : QString();
}

QList<DocumentOcr::Result> rapidOcr(const QStringList &images)
{
    const auto files = DocumentAi::run(QStringLiteral("ocr"), {{QStringLiteral("paths"), QJsonArray::fromStringList(images)}},
                                      ExtractLimit, qMin(180000, 20000 + int(images.size()) * 12000))
                           .value(QStringLiteral("files")).toArray();
    QList<DocumentOcr::Result> results;
    for (const auto &file : files) {
        QStringList pages;
        for (const auto &page : file.toArray()) {
            const auto text = page.toString();
            if (text.trimmed().isEmpty() || text.contains(u'\f') || text.contains(QChar::Null)
                || text.contains(QChar::ReplacementCharacter)) {
                pages.clear();
                break;
            }
            pages.append(text);
        }
        results.append({pages, pages.isEmpty() ? tr("未取得可复核的 RapidOCR 文字。") : QString()});
    }
    return results;
}

DocumentOcr::Result recognizeImage(const QString &image, DocumentOcr::Result rapid)
{
    if (!rapid.pages.isEmpty())
        return rapid;
    return DocumentOcr::read(image);
}

bool complexPdfLayout(const QString &page)
{
    static const QRegularExpression alignedColumns(QStringLiteral(R"(\S {4,}\S)"));
    int rowsWithColumns = 0;
    for (const auto &line : QStringView(page).split(u'\n')) {
        if (alignedColumns.matchView(line.trimmed()).hasMatch() && ++rowsWithColumns >= 4)
            return true;
    }
    return false;
}

Parsed readLegacyOffice(const QString &path)
{
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly)
        || file.read(8) != QByteArray::fromHex("d0cf11e0a1b11ae1"))
        return {{}, {}, tr("旧版 Office 文件的 OLE 文件头无效。")};
    file.close();
    const QDir runtime(QDir(QCoreApplication::applicationDirPath()).filePath(QStringLiteral("tika-runtime")));
    const auto java = runtime.filePath(QStringLiteral("java/bin/java.exe"));
    const auto jar = runtime.filePath(QStringLiteral("tika-app.jar"));
    if (!QFileInfo(java).isFile() || !QFileInfo(jar).isFile())
        return {{}, {}, tr("缺少随程序部署的旧版 Office 解析器。")};
    const auto result = extract(java,
        {QStringLiteral("-Xmx384m"), QStringLiteral("-Dfile.encoding=UTF-8"),
         QStringLiteral("-Djava.io.tmpdir=") + QFileInfo(path).absolutePath(),
         QStringLiteral("-Dlog4j2.configurationFile=") + QUrl::fromLocalFile(
            runtime.filePath(QStringLiteral("tika-logging.xml"))).toString(),
         QStringLiteral("-jar"), jar,
         QStringLiteral("--config=") + runtime.filePath(QStringLiteral("tika-legacy.xml")),
         QStringLiteral("--text"), QStringLiteral("--encoding=UTF-8"), path}, ExtractLimit, 120000);
    if (!result.error.isEmpty())
        return {{}, {}, result.error};
    return {decode(result.output)};
}

std::optional<QList<bool>> pdfImagePages(const QByteArray &listing, int expected)
{
    const auto lines = listing.split('\n');
    if (lines.size() < 2 || !lines.at(0).startsWith("page") || !lines.at(1).startsWith("---"))
        return std::nullopt;
    QList<bool> pages(expected, false);
    for (qsizetype row = 2; row < lines.size(); ++row) {
        const auto line = lines.at(row).trimmed();
        if (line.isEmpty())
            continue;
        const auto separator = line.indexOf(' ');
        bool valid = false;
        const int page = line.first(separator < 0 ? line.size() : separator).toInt(&valid);
        if (!valid || separator < 0 || page < 1 || page > expected)
            return std::nullopt;
        pages[page - 1] = true;
    }
    return pages;
}

bool isBlankPdfPage(const QString &path, int page, const QString &prefix)
{
    const auto number = QString::number(page);
    // A separate, stricter render verifies blanks at higher resolution in
    // color. Leave any page with marks or a rendering warning unresolved.
    const auto raster = extract(pdfTool(QStringLiteral("pdftoppm")),
        {QStringLiteral("-f"), number, QStringLiteral("-l"), number,
         QStringLiteral("-r"), QStringLiteral("300"), QStringLiteral("-scale-to"), QStringLiteral("5000"),
         QStringLiteral("-singlefile"), QStringLiteral("-png"), path, prefix}, 64 * 1024, 30000);
    const auto file = prefix + QStringLiteral(".png");
    QImage image;
    if (raster.error.isEmpty()) {
        QImageReader reader(file, "png");
        const auto size = reader.size();
        if (size.isValid() && size.width() <= 5000 && size.height() <= 5000)
            image = reader.read().convertToFormat(QImage::Format_ARGB32);
    }
    QFile::remove(file);
    if (image.isNull())
        return false;

    // Only accept a uniform white or near-white background. A tiny mark,
    // even one shade darker, must not disappear into a coverage threshold.
    const QRgb background = image.pixel(0, 0);
    if (background != qRgb(255, 255, 255) && background != qRgb(254, 254, 254))
        return false;
    for (int y = 0; y < image.height(); ++y) {
        const auto *line = reinterpret_cast<const QRgb *>(image.constScanLine(y));
        if (interrupted() || std::any_of(line, line + image.width(), [background](QRgb pixel) {
                return pixel != background;
            }))
            return false;
    }
    return true;
}

Parsed readPdf(const QString &path, const DocumentImport::Progress &progress)
{
    const auto info = extract(pdfTool(QStringLiteral("pdfinfo")), {path}, 128 * 1024, 30000);
    if (!info.error.isEmpty())
        return {{}, {}, info.error};
    const QString fields = QString::fromUtf8(info.output);
    static const QRegularExpression pageCount(QStringLiteral(R"(^Pages:\s*([0-9]+))"),
                                               QRegularExpression::MultilineOption);
    static const QRegularExpression encrypted(QStringLiteral(R"(^Encrypted:\s*yes\b)"),
                                               QRegularExpression::MultilineOption);
    if (encrypted.match(fields).hasMatch())
        return {{}, {}, tr("加密 PDF 需先在本地导出可读取的副本。")};
    const int expected = pageCount.match(fields).captured(1).toInt();
    if (expected < 1 || expected > 10000)
        return {{}, {}, tr("无法确认 PDF 页数，或页数超过 10000。")};
    const auto images = extract(pdfTool(QStringLiteral("pdfimages")),
                                {QStringLiteral("-list"), path}, 8 * 1024 * 1024, 120000);
    const auto imagePages = images.error.isEmpty() ? pdfImagePages(images.output, expected) : std::nullopt;
    if (!imagePages) {
        return {{}, {}, tr("无法核对 PDF 中的图片页。%1").arg(images.error)};
    }
    progress(65, tr("正在提取 PDF 文字"));
    const auto raw = extract(pdfTool(QStringLiteral("pdftotext")),
        {QStringLiteral("-layout"), QStringLiteral("-enc"), QStringLiteral("UTF-8"), QStringLiteral("-eol"),
         QStringLiteral("unix"), path, QStringLiteral("-")}, ExtractLimit, 5 * 60 * 1000);
    if (!raw.error.isEmpty())
        return {{}, {}, raw.error};
    QString text = decode(raw.output);
    if (!text.endsWith(u'\f') || text.size() > DocumentImport::TextLimit)
        return {{}, {}, tr("PDF 文字编码或页边界不可核对，或提取文字过长。")};
    text.chop(1);
    if (text.count(u'\f') + 1 != expected)
        return {{}, {}, tr("提取页数与原文件不一致。")};
    auto pages = text.split(u'\f');
    QList<int> needsReview;
    QList<int> layoutPages;
    for (qsizetype index = 0; index < pages.size(); ++index) {
        const auto &page = pages.at(index);
        if (imagePages->at(index) || !std::any_of(page.cbegin(), page.cend(), [](QChar c) {
                return c.isLetterOrNumber() || c.isHighSurrogate();
            }))
            needsReview.append(int(index));
        else if (complexPdfLayout(page))
            layoutPages.append(int(index));
    }
    QHash<int, QString> selectableText;
    QList<int> reviewPages;
    if (!layoutPages.isEmpty() && DocumentAi::available()) {
        progress(68, tr("正在核对 PDF 的栏位和表格"));
        // Reuse one converter per PDF. Keep each page range bounded to limit
        // raster and document-object memory while the models stay loaded.
        QJsonArray ranges;
        for (qsizetype i = 0; i < layoutPages.size();) {
            const int first = layoutPages[i++];
            int last = first;
            while (i < layoutPages.size() && last - first < 23 && layoutPages[i] == last + 1)
                last = layoutPages[i++];
            ranges.append(QJsonArray{first + 1, last + 1});
        }
        const auto result = DocumentAi::run(QStringLiteral("layout"), {{QStringLiteral("path"), path},
            {QStringLiteral("ranges"), ranges}}, ExtractLimit, 600000).value(QStringLiteral("pages")).toObject();
        for (const int page : std::as_const(layoutPages)) {
            const auto draft = result.value(QString::number(page + 1)).toString();
            const bool valid = !draft.trimmed().isEmpty() && !draft.contains(u'\f') && !draft.contains(QChar::Null)
                && !draft.contains(QChar::ReplacementCharacter);
            if (valid && draft.simplified() == pages[page].simplified())
                continue;
            if (valid) {
                selectableText.insert(page, pages[page]);
                pages[page] = draft;
            }
            reviewPages.append(page);
        }
    }
    if (interrupted())
        return {{}, {}, tr("已取消。")};
    if (needsReview.isEmpty() && reviewPages.isEmpty())
        return {text, {}, {}, expected};
    if (needsReview.isEmpty())
        return {pages.join(u'\f'), {}, {}, expected, false, reviewPages, selectableText};

    QTemporaryDir rasters;
    if (!rasters.isValid())
        return {{}, {}, tr("无法创建扫描页的本地识别目录。")};
    const QString prefix = rasters.filePath(QStringLiteral("page"));
    const int digits = QString::number(expected).size();
    int blankPages = 0;
    for (qsizetype start = 0; start < needsReview.size();) {
        progress(70 + int(18 * start / needsReview.size()), tr("正在准备 PDF 图片页识别"));
        qsizetype end = start + 1;
        while (end < needsReview.size() && end - start < 12 && needsReview[end] == needsReview[end - 1] + 1)
            ++end;
        const auto raster = extract(pdfTool(QStringLiteral("pdftoppm")),
            {QStringLiteral("-f"), QString::number(needsReview[start] + 1), QStringLiteral("-l"),
             QString::number(needsReview[end - 1] + 1), QStringLiteral("-gray"), QStringLiteral("-r"),
             QStringLiteral("220"), QStringLiteral("-scale-to"), QStringLiteral("3200"),
             QStringLiteral("-tiff"), QStringLiteral("-tiffcompression"), QStringLiteral("packbits"),
             path, prefix}, 64 * 1024, 120000, DiagnosticPolicy::RasterForReview);
        const auto rasterPath = [&](int page) {
            return prefix + u'-' + QString::number(page + 1).rightJustified(digits, u'0') + QStringLiteral(".tif");
        };
        const auto batchStart = start;
        QStringList images;
        for (auto index = start; index < end; ++index)
            images.append(rasterPath(needsReview[index]));
        const auto rapid = raster.error.isEmpty() ? rapidOcr(images) : QList<DocumentOcr::Result>{};
        for (; start < end; ++start) {
            const int page = needsReview.at(start);
            progress(70 + int(18 * start / needsReview.size()), tr("正在识别 PDF 第 %1 页").arg(page + 1));
            const auto image = rasterPath(page);
            if (interrupted())
                return {{}, {}, tr("已取消。")};
            const auto recognized = raster.error.isEmpty() ? recognizeImage(image, rapid.value(start - batchStart))
                : DocumentOcr::Result{{}, raster.error};
            QFile::remove(image);
            if (!recognized.error.isEmpty()) {
                if (pages.at(page).trimmed().isEmpty() && !interrupted()
                    && isBlankPdfPage(path, page + 1, rasters.filePath(QStringLiteral("blank-check")))) {
                    pages[page].clear();
                    ++blankPages;
                    continue;
                }
                if (!pages.at(page).trimmed().isEmpty())
                    selectableText.insert(page, pages.at(page));
                pages[page].clear();
                reviewPages.append(page);
                continue;
            }
            if (imagePages->at(page) && !pages.at(page).trimmed().isEmpty())
                selectableText.insert(page, pages.at(page));
            pages[page] = recognized.pages.first();
            reviewPages.append(page);
        }
    }
    std::sort(reviewPages.begin(), reviewPages.end());
    return {pages.join(u'\f'), {}, {}, expected, false, reviewPages, selectableText, blankPages};
}

class StreamDecoder : public QStringDecoder
{
public:
    using QStringDecoder::QStringDecoder;
    bool complete() const { return !hasError() && state.remainingChars == 0; }
};

Parsed read(const Entry &entry, const KnowledgeStore &store, const DocumentImport::Progress &progress, bool replacement)
{
    const auto &info = entry.file;
    if (info.isSymLink() || info.isJunction())
        return {{}, {}, tr("已跳过符号链接或联接。")};
    if (info.isDir())
        return {{}, {}, tr("文件夹为空或无法读取。")};
    const QString suffix = format(info);
    const bool pdf = suffix == QStringLiteral("pdf");
    const bool office = officeFormats.contains(suffix);
    const bool legacyOffice = legacyOfficeFormats.contains(suffix);
    const bool image = imageFormats.contains(suffix);
    const bool html = htmlFormats.contains(suffix);
    const bool needsSnapshot = pdf || office || legacyOffice || image;
    if (!needsSnapshot && !html && !textFormats.contains(suffix) && !codeFormats.contains(suffix))
        return {{}, {}, tr("不支持此文件格式。")};
    if (!info.isFile() || !info.isReadable() || info.size() < 1 || info.size() > FileLimit)
        return {{}, {}, tr("文件为空、不可读取或超过 512 MiB。")};

    QFile input(info.absoluteFilePath());
    if (!input.open(QIODevice::ReadOnly))
        return {{}, {}, tr("无法打开文件。")};
    QCryptographicHash digest(QCryptographicHash::Sha256);
    std::shared_ptr<QTemporaryDir> scratch;
    QFile snapshot;
    QString text;
    std::optional<StreamDecoder> decoder;
    if (needsSnapshot) {
        scratch = std::make_shared<QTemporaryDir>();
        if (!scratch->isValid())
            return {{}, {}, tr("无法创建本地解析目录。")};
        snapshot.setFileName(scratch->filePath(QStringLiteral("source.") + suffix));
        if (!snapshot.open(QIODevice::WriteOnly | QIODevice::NewOnly))
            return {{}, {}, tr("无法创建本地解析副本。")};
    }
    const qint64 sourceSize = info.size();
    const QString reading = tr("正在读取");
    qint64 copied = 0;
    while (!input.atEnd() && !interrupted()) {
        const auto buffer = input.read(1024 * 1024);
        if (buffer.isEmpty() || input.error() != QFileDevice::NoError)
            return {{}, {}, tr("读取中断，未能取得完整文件。")};
        copied += buffer.size();
        if (copied > FileLimit)
            return {{}, {}, tr("读取量超过安全上限。")};
        digest.addData(buffer);
        if (needsSnapshot) {
            if (snapshot.write(buffer) != buffer.size())
                return {{}, {}, tr("无法完整写入临时解析副本。")};
        } else {
            if (!decoder) {
                const auto encoding = (html ? QStringConverter::encodingForHtml(buffer) : QStringConverter::encodingForData(buffer))
                    .value_or(QStringConverter::Utf8);
                decoder.emplace(encoding);
            }
            text += decoder->decode(buffer);
            if (decoder->hasError() || text.size() > DocumentImport::TextLimit)
                return {{}, {}, tr("文字编码不可核对或提取文字超限。")};
        }
        progress(int(qMin(qint64(55), copied * 55 / sourceSize)), reading);
    }
    if (interrupted())
        return {{}, {}, tr("已取消。")};
    const QFileInfo current(input.fileName());
    if (input.error() != QFileDevice::NoError || copied != info.size() || current.size() != info.size()
        || current.lastModified() != info.lastModified())
        return {{}, {}, tr("源文件在读取期间发生变化，请重试。")};
    if (snapshot.isOpen() && !snapshot.flush())
        return {{}, {}, tr("无法完成临时解析副本。")};
    snapshot.close();
    const QString sha256 = QString::fromLatin1(digest.result().toHex());
    if (const auto id = replacement ? 0 : store.documentSourceId(entry.label, sha256, pdf); id > 0) {
        Parsed existing{{}, sha256, {}, 0, true};
        existing.documentId = id;
        if (pdf) {
            existing.scratch = std::move(scratch);
            existing.snapshot = snapshot.fileName();
        }
        return existing;
    }
    if (needsSnapshot && store.hasDocumentReview(entry.label, sha256)) {
        Parsed existing;
        existing.hash = sha256;
        existing.duplicate = true;
        existing.existingReview = true;
        if (pdf) {
            existing.scratch = std::move(scratch);
            existing.snapshot = snapshot.fileName();
        }
        return existing;
    }
    progress(55, image ? tr("正在识别图片文字") : tr("正在解析"));
    Parsed document;
    if (pdf) {
        document = readPdf(snapshot.fileName(), progress);
        if (!replacement && document.error.isEmpty() && document.reviewPages.isEmpty()) {
            document.documentId = store.documentSourceId(entry.label, sha256);
            document.duplicate = document.documentId > 0;
        }
    } else if (office) {
        const auto converted = OfficeDocument::read(snapshot.fileName(), suffix);
        document = {converted.text, {}, converted.error, converted.pages};
    } else if (legacyOffice) {
        document = readLegacyOffice(snapshot.fileName());
    } else if (image) {
        const auto recognized = recognizeImage(snapshot.fileName(), rapidOcr({snapshot.fileName()}).value(0));
        const int count = int(recognized.pages.size());
        QList<int> reviewPages(count);
        std::iota(reviewPages.begin(), reviewPages.end(), 0);
        document = {recognized.pages.join(u'\f'), {}, recognized.error, count, false, reviewPages};
    } else if (!decoder || !decoder->complete() || text.contains(QChar::Null) || text.contains(QChar::ReplacementCharacter)) {
        document.error = tr("文字编码不可核对，文件可能包含截断字节或乱码。");
    } else if (html) {
        document.text = OfficeDocument::htmlText(text);
    } else {
        document.text = text;
    }
    const QFileInfo afterParsing(info.absoluteFilePath());
    if (document.error.isEmpty() && (afterParsing.size() != info.size() || afterParsing.lastModified() != info.lastModified()))
        document.error = tr("源文件在解析期间发生变化，请重试。");
    if (document.error.isEmpty() && ((document.text.trimmed().isEmpty() && document.reviewPages.isEmpty())
                                    || document.text.size() > DocumentImport::TextLimit))
        document.error = tr("未找到有效文字、文字编码不可核对，或提取文字超限。");
    document.hash = sha256;
    if (pdf && document.error.isEmpty()) {
        document.scratch = std::move(scratch);
        document.snapshot = snapshot.fileName();
    }
    return document;
}
}

namespace
{
QString copyPdfSnapshot(const QString &source, const QString &hash, const QString &snapshot)
{
    if (!QFileInfo::exists(snapshot)) {
        QFile input(source);
        const QFileInfo original(source);
        if (!original.isFile() || !input.open(QIODevice::ReadOnly))
            return tr("找不到原 PDF，请重新选择原文件。");
        QSaveFile copy(snapshot);
        const auto size = input.size();
        if (size < 1 || size > FileLimit || !copy.open(QIODevice::WriteOnly))
            return tr("无法创建用于核对的本地副本。");
        QCryptographicHash digest(QCryptographicHash::Sha256);
        qint64 copied = 0;
        while (!input.atEnd() && !interrupted()) {
            const auto bytes = input.read(1024 * 1024);
            if (bytes.isEmpty() || bytes.size() > size - copied || copy.write(bytes) != bytes.size())
                return tr("原 PDF 读取中断，请重新选择文件。");
            copied += bytes.size();
            digest.addData(bytes);
        }
        if (interrupted() || copied != size || input.error() != QFileDevice::NoError)
            return tr("未能完整读取原 PDF。");
        if (QString::fromLatin1(digest.result().toHex()) != hash)
            return tr("此 PDF 与生成草稿的原文件不一致，请选择原文件。");
        if (!copy.commit())
            return tr("无法保存用于核对的本地副本。");
    }

    return {};
}
}

QString DocumentImport::originalPdf(const QString &database, const QString &hash)
{
    static const QRegularExpression sha256(QStringLiteral("^[0-9a-f]{64}$"));
    if (!sha256.match(hash).hasMatch())
        return {};
    const QDir data(QFileInfo(database).absolutePath());
    return data.filePath(QStringLiteral("document-originals/%1.pdf").arg(hash));
}

DocumentImport::Result DocumentImport::run(const QString &database, const QStringList &paths,
                                          const Progress &progress, qint64 replaces)
{
    Result result;
    if (replaces && (paths.size() != 1 || !QFileInfo(paths.first()).isFile()
        || archiveFormats.contains(format(QFileInfo(paths.first()))))) {
        result.failed = 1;
        result.report = tr("替换资料时请选择一个文档文件，当前资料已保留。");
        return result;
    }
    QList<Entry> entries;
    QSet<QString> seen;
    for (const auto &path : paths) {
        const QFileInfo file(path);
        if (!collect(file, file.fileName().isEmpty() ? path : file.fileName(), entries, seen)) {
            result.canceled = interrupted();
            result.report = result.canceled ? tr("扫描已取消，尚未开始入库。")
                : tr("文件数或文件夹深度超过单批上限（2048 个文件，32 层），尚未开始入库。请分批。");
            if (!result.canceled)
                ++result.failed;
            return result;
        }
    }
    QTemporaryDir archiveScratch;
    if (!archiveScratch.isValid()) {
        result.failed = 1;
        result.report = tr("无法创建批量导入临时目录，本批没有写入。");
        return result;
    }
    QList<Entry> expanded;
    qint64 unpacked = 0;
    qsizetype sequence = 0;
    for (const auto &entry : std::as_const(entries)) {
        if (interrupted() || !expandArchive(entry, QDir(archiveScratch.path()), expanded, unpacked, sequence)) {
            result.canceled = interrupted();
            result.failed = result.canceled ? 0 : 1;
            result.report = result.canceled ? tr("扫描已取消，尚未开始入库。") : tr("展开后的文件数超过单批上限，请分批。");
            return result;
        }
    }
    entries = std::move(expanded);
    KnowledgeStore store;
    if (!store.open(database)) {
        result.report = tr("无法打开本地知识库，本批没有写入。");
        ++result.failed;
        return result;
    }
    QStringList details;
    QElapsedTimer progressClock;
    int lastPercent = -1;
    qsizetype reviewCharacters = 0;
    for (qsizetype i = 0; i < entries.size() && !interrupted(); ++i) {
        const auto &entry = entries.at(i);
        const auto reportFile = [&](int filePercent, const QString &stage) {
            // Give each item an equal share of the batch. Within an item, byte
            // counts advance reads and milestones advance parsing and writes.
            const int percent = int((100 * i + filePercent) / entries.size());
            if (progressClock.isValid() && progressClock.elapsed() < 75 && percent - lastPercent < 5)
                return;
            progress(percent, tr("%1 / %2 · %3《%4》").arg(i + 1).arg(entries.size()).arg(stage, entry.label));
            lastPercent = percent;
            progressClock.start();
        };
        reportFile(0, tr("正在处理"));
        const auto document = entry.unavailable.isEmpty() ? read(entry, store, reportFile, replaces > 0) : Parsed{{}, {}, entry.unavailable};
        if (interrupted())
            break;
        if (!document.error.isEmpty()) {
            details.append(tr("《%1》未入库 · %2").arg(entry.label, document.error));
            ++result.failed;
            continue;
        }
        const bool pdf = format(entry.file) == QStringLiteral("pdf");
        QString original;
        bool addedOriginal = false;
        if (pdf) {
            original = originalPdf(database, document.hash);
            const QFileInfo destination(original);
            const QFileInfo folder(destination.absolutePath());
            const bool existed = destination.exists();
            if (original.isEmpty() || folder.isSymLink() || folder.isJunction() || destination.isSymLink()
                || destination.isJunction() || (existed && !destination.isFile())
                || !QDir().mkpath(folder.absoluteFilePath())
                || !copyPdfSnapshot(document.snapshot, document.hash, original).isEmpty()) {
                ++result.failed;
                details.append(tr("《%1》未入库 · 无法保存可供核对的 PDF 原件。").arg(entry.label));
                continue;
            }
            addedOriginal = !existed;
        }
        if (document.duplicate) {
            if (document.documentId > 0)
                store.logEvent(QStringLiteral("library_duplicate"), entry.label);
            if (document.documentId > 0)
                result.documentIds.append(document.documentId);
            ++result.duplicates;
            details.append((document.existingReview ? tr("《%1》已有待复核草稿。") : tr("《%1》已在库中。")).arg(entry.label));
            continue;
        }
        const auto blankNote = document.blankPages
            ? tr(" 已核实 %1 个空白页，保留原页码。").arg(document.blankPages) : QString();
        if (!document.reviewPages.isEmpty()) {
            qsizetype pendingCharacters = document.text.size();
            for (const auto &text : document.selectableText)
                pendingCharacters += text.size();
            if (result.pendingReviews == 32 || pendingCharacters > 8 * 1024 * 1024
                || pendingCharacters > DocumentImport::TextLimit - reviewCharacters) {
                ++result.failed;
                if (addedOriginal)
                    QFile::remove(original);
                details.append(tr("《%1》未入库 · 待复核资料超过单批审核上限，请分批。").arg(entry.label));
            } else if (!store.addDocumentReview({entry.label, document.hash, document.text.split(u'\f'),
                                                document.reviewPages, document.pages, document.selectableText, pdf,
                                                0, pdf ? entry.sourcePath : QString(), {}, replaces})) {
                ++result.failed;
                if (addedOriginal)
                    QFile::remove(original);
                details.append(tr("《%1》未入库 · 无法保存 OCR 草稿，请重新导入此文件。").arg(entry.label));
            } else {
                reviewCharacters += pendingCharacters;
                ++result.pendingReviews;
                const auto pages = document.text.split(u'\f');
                const auto failed = std::count_if(document.reviewPages.cbegin(), document.reviewPages.cend(),
                    [&pages](int index) { return pages.at(index).trimmed().isEmpty(); });
                const auto failedNote = failed ? tr(" %1 页未取得文字，可单独重试。").arg(failed) : QString();
                details.append(tr("《%1》待复核 · %2 页需核对，复核完成后才入库。")
                    .arg(entry.label).arg(document.reviewPages.size()) + blankNote + failedNote);
            }
            continue;
        }
        reportFile(90, tr("正在写入知识库"));
        const auto saved = store.learn(entry.label, document.text, document.pages, document.hash, pdf, replaces);
        if (!saved.saved && addedOriginal)
            QFile::remove(original);
        if (!saved.saved && interrupted())
            break;
        if (saved.saved && saved.documentId > 0)
            result.documentIds.append(saved.documentId);
        if (!saved.saved) {
            ++result.failed;
            details.append(tr("《%1》未入库 · 无法完成写入，已回滚本文件。").arg(entry.label));
        } else if (saved.duplicate) {
            ++result.duplicates;
            details.append(tr("《%1》已在库中。").arg(entry.label));
        } else {
            ++result.imported;
            details.append(tr("《%1》已入库 · %2 个知识块，%3 项待确认冲突%4。")
                .arg(entry.label).arg(saved.blocks).arg(saved.conflicts)
                .arg(document.pages ? tr("，%1 个页面、幻灯片或工作表可溯源").arg(document.pages) : QString())
                + blankNote);
        }
    }
    result.canceled = interrupted();
    result.report = tr("已入库 %1，重复 %2，未入库 %3，共 %4 项。")
        .arg(result.imported).arg(result.duplicates).arg(result.failed).arg(entries.size());
    if (result.pendingReviews)
        result.report += tr(" 待复核 %1。").arg(result.pendingReviews);
    if (result.canceled)
        result.report += tr(" 已取消，已完成的文件保留，未完成事务回滚。");
    if (!details.isEmpty())
        result.report += QStringLiteral("\n\n") + details.join(u'\n');
    if (!result.canceled && !entries.isEmpty())
        progress(100, tr("本批处理完成"));
    return result;
}

DocumentImport::Result DocumentImport::commitReview(const QString &database, const Review &review)
{
    Result result;
    KnowledgeStore store;
    if (store.open(database)) {
        const auto saved = store.learnReviewedDocument(review);
        if (saved.saved) {
            result.imported = saved.duplicate ? 0 : 1;
            result.duplicates = saved.duplicate ? 1 : 0;
            result.report = saved.duplicate ? tr("《%1》已在库中。").arg(review.label)
                : tr("《%1》经人工复核后已入库 · %2 个知识块。").arg(review.label).arg(saved.blocks);
            return result;
        }
    }
    result.canceled = interrupted();
    result.failed = result.canceled ? 0 : 1;
    result.report = tr("未完成《%1》的复核入库，已保留审核内容。").arg(review.label);
    return result;
}

DocumentImport::PagePreview DocumentImport::previewPdf(const QString &source, const QString &hash, int page,
                                                       const QTemporaryDir &directory)
{
    if (!directory.isValid() || page < 1)
        return {{}, tr("无法创建本地原页预览。")};
    const auto snapshot = directory.filePath(QStringLiteral("source.pdf"));
    const auto error = copyPdfSnapshot(source, hash, snapshot);
    if (!error.isEmpty())
        return {{}, error};

    const auto prefix = directory.filePath(QStringLiteral("preview-%1").arg(page));
    const auto image = prefix + QStringLiteral(".png");
    if (QFileInfo::exists(image))
        return {image, {}};
    const auto number = QString::number(page);
    const auto raster = extract(pdfTool(QStringLiteral("pdftoppm")),
        {QStringLiteral("-f"), number, QStringLiteral("-l"), number, QStringLiteral("-scale-to"),
         QStringLiteral("1700"), QStringLiteral("-singlefile"), QStringLiteral("-png"), snapshot, prefix},
        64 * 1024, 30000, DiagnosticPolicy::RasterForReview);
    if (!raster.error.isEmpty() || !QImageReader(image, "png").canRead()) {
        QFile::remove(image);
        return {{}, tr("无法显示第 %1 页原图。%2").arg(page).arg(raster.error)};
    }
    auto cached = QDir(directory.path()).entryInfoList({QStringLiteral("preview-*.png")}, QDir::Files, QDir::Time);
    for (qsizetype i = 12; i < cached.size(); ++i) {
        if (cached.at(i).absoluteFilePath() != image)
            QFile::remove(cached.at(i).absoluteFilePath());
    }
    return {image, {}};
}

DocumentImport::PageRecognition DocumentImport::retryPdfOcr(const QString &source, const QString &hash, int page,
                                                        const QTemporaryDir &directory)
{
    if (!directory.isValid() || page < 1)
        return {{}, tr("无法创建该页的重试目录。")};
    const auto snapshot = directory.filePath(QStringLiteral("source.pdf"));
    const auto error = copyPdfSnapshot(source, hash, snapshot);
    if (!error.isEmpty())
        return {{}, error};
    const auto prefix = directory.filePath(QStringLiteral("retry"));
    const auto image = prefix + QStringLiteral(".tif");
    const auto number = QString::number(page);
    const auto raster = extract(pdfTool(QStringLiteral("pdftoppm")),
        {QStringLiteral("-f"), number, QStringLiteral("-l"), number, QStringLiteral("-gray"),
         QStringLiteral("-r"), QStringLiteral("320"), QStringLiteral("-scale-to"), QStringLiteral("4000"),
         QStringLiteral("-singlefile"), QStringLiteral("-tiff"), QStringLiteral("-tiffcompression"),
         QStringLiteral("packbits"), snapshot, prefix}, 64 * 1024, 45000, DiagnosticPolicy::RasterForReview);
    if (!raster.error.isEmpty())
        return {{}, raster.error};
    const auto recognized = recognizeImage(image, rapidOcr({image}).value(0));
    QFile::remove(image);
    return {recognized.pages.value(0), recognized.error};
}
