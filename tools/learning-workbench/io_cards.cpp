#include "io_cards.hpp"

#include <QDir>
#include <QDirIterator>
#include <QFile>
#include <QHash>
#include <QJsonArray>
#include <QLabel>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QScrollBar>
#include <QStringDecoder>
#include <QVBoxLayout>

#include <algorithm>

namespace {
constexpr qsizetype previewLimit = 2048;
constexpr qsizetype fileLimit = 100;

QLabel* cardLabel(const QString& text, const char* name)
{
    auto* label = new QLabel(text);
    label->setObjectName(QString::fromLatin1(name));
    label->setTextFormat(Qt::PlainText);
    label->setWordWrap(true);
    label->setTextInteractionFlags(Qt::TextSelectableByMouse);
    auto policy = label->sizePolicy();
    policy.setHorizontalPolicy(QSizePolicy::Ignored);
    label->setSizePolicy(policy);
    return label;
}

QVBoxLayout* addCard(QVBoxLayout* list, const char* name, const char* state)
{
    auto* card = new QWidget;
    card->setObjectName(QString::fromLatin1(name));
    card->setProperty("state", QString::fromLatin1(state));
    auto* layout = new QVBoxLayout(card);
    layout->setContentsMargins(11, 8, 9, 8);
    layout->setSpacing(4);
    list->insertWidget(list->count() - 1, card);
    return layout;
}

bool isBinary(const QByteArray& bytes)
{
    if (std::ranges::any_of(bytes, [](unsigned char byte) {
            return byte < 32 && byte != '\r' && byte != '\n' && byte != '\t';
        })) {
        return true;
    }
    QStringDecoder decoder(QStringDecoder::Utf8);
    [[maybe_unused]] const QString text = decoder(bytes);
    return decoder.hasError();
}

QString hexPreview(const QByteArray& bytes)
{
    QStringList lines;
    for (qsizetype offset = 0; offset < bytes.size(); offset += 16) {
        const auto block = bytes.mid(offset, 16);
        lines.append(QStringLiteral("%1  %2").arg(offset, 4, 16, QLatin1Char('0'))
                         .arg(QString::fromLatin1(block.toHex(' ').toUpper())));
    }
    return lines.join(QLatin1Char('\n'));
}

void showFilePreview(QVBoxLayout* layout, const IoFilePreview& file,
                     const std::optional<IoFilePreview>& previous)
{
    auto* tools = new QHBoxLayout;
    auto* caption = cardLabel({}, "ioMeta");
    auto* history = new QPushButton(QStringLiteral("查看上次内容"));
    history->setObjectName(QStringLiteral("ioFilePrevious"));
    history->setCheckable(true);
    history->setVisible(previous.has_value());
    auto* hex = new QPushButton(QStringLiteral("十六进制"));
    hex->setObjectName(QStringLiteral("ioHex"));
    hex->setCheckable(true);
    hex->setChecked(isBinary(file.prefix));
    tools->addWidget(caption, 1);
    tools->addWidget(history);
    tools->addWidget(hex);
    layout->addLayout(tools);

    auto* preview = new QPlainTextEdit;
    preview->setObjectName(QStringLiteral("ioFilePreview"));
    preview->setReadOnly(true);
    preview->setFixedHeight(104);
    layout->addWidget(preview);
    const auto update = [file, previous, caption, history, hex, preview] {
        const auto& shown = history->isChecked() && previous ? *previous : file;
        const bool truncated = shown.bytes > shown.prefix.size();
        caption->setText(truncated ? QStringLiteral("预览前 %1 字节").arg(shown.prefix.size())
                                   : QStringLiteral("预览 %1 字节").arg(shown.prefix.size()));
        history->setText(history->isChecked() ? QStringLiteral("查看本次内容")
                                              : QStringLiteral("查看上次内容"));
        preview->setPlainText(hex->isChecked() ? hexPreview(shown.prefix)
                                              : QString::fromUtf8(shown.prefix));
        preview->setPlaceholderText(QStringLiteral("空文件"));
    };
    QObject::connect(history, &QPushButton::toggled, preview, update);
    QObject::connect(hex, &QPushButton::toggled, preview, update);
    update();
}

void clearCards(QVBoxLayout* layout)
{
    while (layout->count() > 1) {
        auto* item = layout->takeAt(0);
        delete item->widget();
        delete item;
    }
}
} // namespace

IoFileReport readIoOutputs(const QString& workPath)
{
    const QDir work(workPath);
    const auto sandboxRoot = work.canonicalPath() + QLatin1Char('/');
    const auto entries = work.entryInfoList(QDir::Files | QDir::Dirs | QDir::Hidden
                                           | QDir::NoDotAndDotDot | QDir::NoSymLinks);
    IoFileReport report;
    const auto read = [&](const QFileInfo& info) {
        if (!info.isFile() || !info.canonicalFilePath().startsWith(sandboxRoot))
            return;
        if (report.files.size() == fileLimit) {
            report.limited = true;
            return;
        }
        QFile file(info.absoluteFilePath());
        if (file.open(QIODevice::ReadOnly)) {
            report.files.append({work.relativeFilePath(info.absoluteFilePath()),
                                 file.size(), file.read(previewLimit)});
        }
    };
    for (const auto& entry : entries) {
        const auto name = entry.fileName();
        if (name == "main.cpp" || name == "exercise-input.txt" || name == "build")
            continue;
        if (entry.isFile()) {
            read(entry);
        } else if (entry.canonicalFilePath().startsWith(sandboxRoot)) {
            QDirIterator nested(entry.absoluteFilePath(),
                                QDir::Files | QDir::Hidden | QDir::NoSymLinks,
                                QDirIterator::Subdirectories);
            while (!report.limited && nested.hasNext())
                read(nested.nextFileInfo());
        }
        if (report.limited)
            break;
    }
    std::ranges::sort(report.files, {}, &IoFilePreview::path);
    return report;
}

IoCards::IoCards(QWidget* parent) : QScrollArea(parent)
{
    setWidgetResizable(true);
    setFrameShape(QFrame::NoFrame);
    setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    auto* content = new QWidget;
    content->setObjectName(QStringLiteral("ioCards"));
    auto* layout = new QVBoxLayout(content);
    layout->setContentsMargins(10, 9, 10, 9);
    layout->setSpacing(8);
    layout->setSizeConstraint(QLayout::SetMinAndMaxSize);
    stepArea_ = new QWidget;
    fileArea_ = new QWidget;
    cards_ = new QVBoxLayout(stepArea_);
    files_ = new QVBoxLayout(fileArea_);
    cards_->setContentsMargins(0, 0, 0, 0);
    files_->setContentsMargins(0, 0, 0, 0);
    cards_->setSpacing(7);
    files_->setSpacing(7);
    cards_->addStretch(1);
    files_->addStretch(1);
    layout->addWidget(stepArea_);
    layout->addWidget(fileArea_);
    layout->addStretch(1);
    setWidget(content);
    fileArea_->hide();
}

void IoCards::prepend(QWidget* overview)
{
    static_cast<QVBoxLayout*>(widget()->layout())->insertWidget(0, overview);
}

void IoCards::clear(const QString& message)
{
    clearCards(cards_);
    clearCards(files_);
    stepArea_->show();
    fileArea_->hide();
    if (!message.isEmpty())
        cards_->insertWidget(0, cardLabel(message, "ioMeta"));
    verticalScrollBar()->setValue(0);
}

void IoCards::showStep(const QJsonObject& frame, const QJsonObject& previous)
{
    clearCards(cards_);
    stepArea_->show();
    QHash<QString, QString> earlier;
    for (const auto& row : previous.value("rows").toArray()) {
        const auto pair = row.toArray();
        if (pair.size() == 2)
            earlier.insert(pair.at(0).toString(), pair.at(1).toString());
    }
    auto* details = frame.contains("file") ? addCard(cards_, "ioStepCard",
        frame.value("failed").toBool() ? "failed" : "normal") : nullptr;
    for (const auto& row : frame.value("rows").toArray()) {
        const auto pair = row.toArray();
        if (pair.size() != 2)
            continue;
        const auto name = pair.at(0).toString();
        const auto value = pair.at(1).toString();
        const bool changed = earlier.contains(name) && earlier.value(name) != value;
        if (details) {
            auto* line = new QHBoxLayout;
            auto* title = cardLabel(name, "ioHeading");
            title->setMinimumWidth(94);
            line->addWidget(title, 1);
            line->addWidget(cardLabel(value.isEmpty() ? QStringLiteral("（空文本）") : value, "ioValue"), 2);
            details->addLayout(line);
            continue;
        }
        auto* content = addCard(cards_, "ioStepCard", changed ? "changed"
            : frame.value("failed").toBool() ? "failed" : "normal");
        content->addWidget(cardLabel(name, "ioHeading"));
        content->addWidget(cardLabel(value.isEmpty() ? QStringLiteral("（空文本）") : value, "ioValue"));
        if (changed) {
            const auto prior = earlier.value(name);
            content->addWidget(cardLabel(QStringLiteral("上一步  %1").arg(
                prior.isEmpty() ? QStringLiteral("（空文本）") : prior), "ioPrevious"));
        }
    }
    if (details && details->count() == 0)
        delete details->parentWidget();
    if (cards_->count() == 1 && !frame.contains("file"))
        cards_->insertWidget(0, cardLabel(QStringLiteral("这一步没有单独记录字段。"), "ioMeta"));
}

void IoCards::showFiles(const IoFileReport& report, const std::optional<IoFileReport>& previous)
{
    clearCards(files_);
    fileArea_->setVisible(!report.files.isEmpty() || (previous && !previous->files.isEmpty()));
    QHash<QString, const IoFilePreview*> earlier;
    if (previous) {
        for (const auto& file : previous->files)
            earlier.insert(file.path, &file);
    }
    for (qsizetype index = 0; index < report.files.size(); ++index) {
        const auto& file = report.files.at(index);
        addFile(file, earlier.take(file.path), previous && !previous->limited, index == 0);
    }
    if (previous && !report.limited) {
        for (const auto& file : previous->files) {
            if (earlier.contains(file.path))
                addFile(file, nullptr, true, false, true);
        }
    }
    if (files_->count() > 1)
        files_->insertWidget(0, cardLabel(QStringLiteral("输出文件 · %1%2")
            .arg(report.files.size()).arg(report.limited ? QStringLiteral("+") : QString{}), "ioFileHeading"));
    if (report.limited)
        files_->insertWidget(files_->count() - 1,
            cardLabel(QStringLiteral("仅显示找到的前 %1 个文件。").arg(fileLimit), "ioMeta"));
}

void IoCards::hideStep(bool hidden)
{
    stepArea_->setHidden(hidden);
}

void IoCards::addFile(const IoFilePreview& file, const IoFilePreview* previous,
                      bool comparing, bool expanded, bool removed)
{
    const bool changed = previous && (file.bytes != previous->bytes || file.prefix != previous->prefix);
    const bool added = comparing && !previous && !removed;
    auto* card = addCard(files_, "ioFileCard", changed ? "changed" : added ? "added"
                                                         : removed ? "removed" : "normal");
    auto* header = new QHBoxLayout;
    header->addWidget(cardLabel(file.path, "ioFilePath"), 1);
    auto* toggle = new QPushButton;
    toggle->setObjectName(QStringLiteral("ioFileToggle"));
    toggle->setCheckable(true);
    toggle->setAccessibleName(QStringLiteral("预览 %1").arg(file.path));
    header->addWidget(toggle);
    card->addLayout(header);
    const QString size = QStringLiteral("%1 字节").arg(file.bytes);
    const QString details = removed ? QStringLiteral("本次未生成 · 上次 %1").arg(size)
        : changed ? QStringLiteral("%1 · 与上次不同 · 上次 %2 字节").arg(size).arg(previous->bytes)
        : added ? QStringLiteral("%1 · 本次新增").arg(size) : size;
    card->addWidget(cardLabel(details, "ioFileSize"));

    auto* panel = new QWidget;
    auto* panelLayout = new QVBoxLayout(panel);
    panelLayout->setContentsMargins(0, 3, 0, 0);
    panelLayout->setSpacing(5);
    card->addWidget(panel);
    const auto earlier = changed ? std::optional{*previous} : std::nullopt;
    const auto expand = [toggle, panel, panelLayout, file, earlier](bool visible) {
        if (visible && panelLayout->count() == 0)
            showFilePreview(panelLayout, file, earlier);
        toggle->setText(visible ? QStringLiteral("收起") : QStringLiteral("预览"));
        panel->setVisible(visible);
    };
    connect(toggle, &QPushButton::toggled, panel, expand);
    toggle->setChecked(expanded);
    if (!expanded)
        expand(false);
}
