#include "git_practice.hpp"
#include "code_editor.hpp"
#include "git_chapters.hpp"
#include "../../common/qt_workbench_panel.hpp"

#include <QApplication>
#include <QComboBox>
#include <QDesktopServices>
#include <QDir>
#include <QDirIterator>
#include <QFile>
#include <QFileInfo>
#include <QFontDatabase>
#include <QHeaderView>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QMenu>
#include <QPainter>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QRegularExpression>
#include <QSaveFile>
#include <QSettings>
#include <QSignalBlocker>
#include <QSplitter>
#include <QStandardPaths>
#include <QStyle>
#include <QStyledItemDelegate>
#include <QTemporaryDir>
#include <QTextDocument>
#include <QTextCursor>
#include <QToolButton>
#include <QTreeWidget>
#include <QUrl>
#include <QVBoxLayout>
#include <array>
#include <optional>
#include <utility>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

namespace {
constexpr int historyLimit = 200;
constexpr int laneWidth = 12;
constexpr int laneColorsRole = Qt::UserRole;
const QRegularExpression ansiColor(QStringLiteral("\\x1b\\[([0-9;]*)m"));
const QColor textColor("#e5e7eb");
const QColor commandColor("#7dd3fc");
const QColor successColor("#86efac");
const QColor warningColor("#fbbf24");
const QColor errorColor("#fda4af");

void showTerminalText(QPlainTextEdit* view, const QString& text, const QColor& base = textColor)
{
    // Preserve Git's colors for branches, diffs and status in selectable text.
    static const std::array<QColor, 8> colors{
        QColor("#cbd5e1"), errorColor, successColor, warningColor,
        QColor("#93c5fd"), QColor("#e9b4ff"), commandColor, QColor("#f8fafc")
    };
    QTextCursor cursor(view->document());
    cursor.movePosition(QTextCursor::End);
    cursor.beginEditBlock();
    if (!view->document()->isEmpty())
        cursor.insertBlock();
    QTextCharFormat style;
    style.setForeground(base);
    qsizetype from = 0;
    auto sequences = ansiColor.globalMatch(text);
    while (sequences.hasNext()) {
        const auto sequence = sequences.next();
        cursor.insertText(text.mid(from, sequence.capturedStart() - from), style);
        for (const auto& code : sequence.captured(1).split(';')) {
            const int number = code.toInt();
            if (number == 0 || number == 39)
                style.setForeground(base);
            if (number == 0 || number == 22)
                style.setFontWeight(QFont::Normal);
            else if (number == 1)
                style.setFontWeight(QFont::Bold);
            else if (number >= 30 && number <= 37)
                style.setForeground(colors.at(number - 30));
            else if (number >= 90 && number <= 97)
                style.setForeground(colors.at(number - 90));
            else if (number == 38 || number == 48)
                break; // Extended color parameters do not change the text style.
        }
        from = sequence.capturedEnd();
    }
    cursor.insertText(text.mid(from), style);
    cursor.endEditBlock();
    view->setTextCursor(cursor);
}

std::optional<QStringList> gitArguments(const QString& input)
{
    QStringList tokens;
    QString token;
    QChar quote;
    bool hasToken = false;
    for (qsizetype index = 0; index < input.size(); ++index) {
        const QChar ch = input.at(index);
        if (!quote.isNull()) {
            if (ch == quote) {
                quote = {};
            } else if (quote == '"' && ch == '\\' && index + 1 < input.size() && input.at(index + 1) == '"') {
                token += input.at(++index);
            } else {
                token += ch;
            }
        } else if (ch == '"' || ch == '\'') {
            quote = ch;
            hasToken = true;
        } else if (ch.isSpace()) {
            if (hasToken)
                tokens.append(std::exchange(token, {}));
            hasToken = false;
        } else {
            token += ch;
            hasToken = true;
        }
    }
    if (!quote.isNull())
        return std::nullopt;
    if (hasToken)
        tokens.append(token);
    if (tokens.isEmpty() || tokens.takeFirst() != QStringLiteral("git") || tokens.isEmpty())
        return std::nullopt;
    return tokens;
}

bool copySeed(const QString& seedPath, const QDir& work)
{
    if (!QFileInfo(seedPath).isDir() || !QDir().mkpath(work.path()))
        return false;
    const QDir seed(seedPath);
    QDirIterator files(seedPath, QDir::Files | QDir::Hidden | QDir::NoSymLinks, QDirIterator::Subdirectories);
    while (files.hasNext()) {
        const auto source = files.next();
        const auto target = work.filePath(seed.relativeFilePath(source));
        if (!QDir().mkpath(QFileInfo(target).absolutePath()) || !QFile::copy(source, target))
            return false;
    }
    return true;
}

class GitLanes final : public QStyledItemDelegate {
public:
    using QStyledItemDelegate::QStyledItemDelegate;

    void paint(QPainter* painter, const QStyleOptionViewItem& option, const QModelIndex& index) const override
    {
        if (index.column() != 0) {
            QStyledItemDelegate::paint(painter, option, index);
            return;
        }
        QStyleOptionViewItem background(option);
        initStyleOption(&background, index);
        const QString route = background.text;
        background.text.clear();
        const auto* style = option.widget ? option.widget->style() : QApplication::style();
        style->drawControl(QStyle::CE_ItemViewItem, &background, painter, option.widget);

        const auto colors = index.data(laneColorsRole).toList();
        const std::array<QColor, 7> palette = {QColor("#d1d5db"), QColor("#fb7185"), QColor("#4ade80"),
            QColor("#fbbf24"), QColor("#60a5fa"), QColor("#c084fc"), QColor("#22d3ee")};
        painter->save();
        painter->setRenderHint(QPainter::Antialiasing);
        const qreal top = option.rect.top();
        const qreal bottom = option.rect.bottom() + 1;
        const qreal middle = (top + bottom) / 2;
        const qreal left = option.rect.left() + 12;
        for (qsizetype column = 0; column < route.size(); ++column) {
            const qreal x = left + column * laneWidth;
            const QColor color = palette.at(colors.value(column).toInt());
            painter->setPen(QPen(color, 1.6));
            switch (route.at(column).unicode()) {
            case '|': painter->drawLine(QPointF(x, top), QPointF(x, bottom)); break;
            case '/': painter->drawLine(QPointF(x + laneWidth, top), QPointF(x - laneWidth, bottom)); break;
            case '\\': painter->drawLine(QPointF(x - laneWidth, top), QPointF(x + laneWidth, bottom)); break;
            case '_': painter->drawLine(QPointF(x - laneWidth, bottom), QPointF(x + laneWidth, bottom)); break;
            case '-': case '.':
                painter->drawLine(QPointF(x - laneWidth, middle), QPointF(x + laneWidth, middle));
                break;
            case '*': {
                const auto refs = index.siblingAtColumn(3).data().toString();
                const bool head = refs == QStringLiteral("HEAD") || refs.startsWith(QStringLiteral("HEAD "))
                    || refs.startsWith(QStringLiteral("HEAD,"));
                painter->drawLine(QPointF(x, index.row() == 0 ? middle : top),
                    QPointF(x, index.row() + 1 == index.model()->rowCount() ? middle : bottom));
                painter->setBrush(head ? QColor("#38bdf8") : color);
                painter->setPen(head ? QPen(QColor("#e0f2fe"), 1.5) : Qt::NoPen);
                painter->drawEllipse(QPointF(x, middle), head ? 5.0 : 3.5, head ? 5.0 : 3.5);
                break;
            }
            default: break;
            }
        }
        painter->restore();
    }
};

QPair<QString, QVariantList> parseLanes(const QString& input)
{
    QString lanes;
    QVariantList colors;
    int color = 0;
    for (qsizetype i = 0; i < input.size();) {
        const auto match = ansiColor.match(input, i, QRegularExpression::NormalMatch,
                                           QRegularExpression::AnchorAtOffsetMatchOption);
        if (match.hasMatch()) {
            for (const auto& code : match.captured(1).split(';')) {
                const int number = code.toInt();
                if (number == 0)
                    color = 0;
                else if (number >= 31 && number <= 36)
                    color = number - 30;
            }
            i += match.capturedLength();
            continue;
        }
        lanes += input.at(i++);
        colors.append(color);
    }
    return {lanes, colors};
}

QString fileStatus(char code)
{
    switch (code) {
    case 'A': return QStringLiteral("新增");
    case 'M': return QStringLiteral("修改");
    case 'D': return QStringLiteral("删除");
    case 'R': return QStringLiteral("重命名");
    case 'C': return QStringLiteral("复制");
    case 'T': return QStringLiteral("类型变化");
    default: return QStringLiteral("—");
    }
}
} // namespace

GitPractice::GitPractice(const QString& sessionsPath, const QString& seedPath, QWidget* parent)
    : QWidget(parent), sessionsPath_(sessionsPath), seedPath_(seedPath),
      gitPath_(QStandardPaths::findExecutable(QStringLiteral("git")))
{
    setStyleSheet(QStringLiteral(R"css(
        QWidget { background: #242528; color: #f8fafc; }
        QLabel { color: #f8fafc; }
        QTreeWidget, QListWidget, QPlainTextEdit, QLineEdit, QComboBox {
            background: #17191d; color: #f8fafc; border: 1px solid #4b5563;
            selection-background-color: #5b3f86; selection-color: #ffffff;
        }
        QPlainTextEdit { color: #e5e7eb; }
        QLineEdit, QComboBox { padding: 6px; }
        QLineEdit:focus, QComboBox:focus, QPlainTextEdit:focus { border: 1px solid #a78bfa; }
        QTreeWidget::item, QListWidget::item { min-height: 24px; }
        QListWidget::item:selected, QTreeWidget::item:selected { background: #5b3f86; color: #ffffff; }
        QAbstractItemView { color: #f8fafc; background: #17191d; }
        QHeaderView::section { background: #343946; color: #ffffff; border: 1px solid #4b5563; padding: 4px; font-weight: 600; }
        QPushButton { color: #f8fafc; background: #33343a; border: 1px solid #64748b; border-radius: 3px; padding: 5px 8px; }
        QPushButton:hover:enabled { background: #454650; }
        QPushButton:disabled { color: #94a3b8; }
        QPushButton#gitExecute:enabled { background: #4d3e69; }
        QLabel#gitPath { color: #7dd3fc; }
        QLabel#gitChapterIntro { color: #c4b5fd; }
        QLabel#gitExampleHint { color: #fbbf24; }
        QToolButton#gitSampleToggle { color: #67e8f9; font-weight: 600; padding: 4px 5px; }
        QToolButton#gitSampleToggle:hover { background: #343946; }
        QToolButton#gitOptions { background: #33343a; border: 1px solid #64748b; padding: 4px 9px; }
        QMenu { background: #252830; selection-background-color: #5b3f86; }
        QLabel#gitActivity { font-weight: 600; }
        QLabel#gitGraphHeading, QLabel#gitChangesHeading, QLabel#gitStatusHeading { color: #f0abfc; font-weight: 600; }
    )css"));
    auto* layout = new QVBoxLayout(this);
    layout->setContentsMargins(12, 10, 12, 10);
    layout->setSpacing(9);
    auto* tools = new QHBoxLayout;
    path_ = new QLabel;
    path_->setObjectName(QStringLiteral("gitPath"));
    path_->setTextFormat(Qt::PlainText);
    path_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    path_->setSizePolicy(QSizePolicy::Ignored, QSizePolicy::Fixed);
    auto* more = new QToolButton;
    more->setObjectName(QStringLiteral("gitOptions"));
    more->setText(QStringLiteral("⋯"));
    more->setAccessibleName(QStringLiteral("仓库选项"));
    more->setPopupMode(QToolButton::InstantPopup);
    auto* options = new QMenu(more);
    more->setMenu(options);
    openFolder_ = options->addAction(QStringLiteral("打开练习目录"));
    refreshButton_ = options->addAction(QStringLiteral("刷新状态"));
    newButton_ = options->addAction(QStringLiteral("新建沙盒"));
    tools->addWidget(path_, 1);
    tools->addWidget(more);
    layout->addLayout(tools);

    const QFont fixed = QFontDatabase::systemFont(QFontDatabase::FixedFont);
    auto* split = new QSplitter(Qt::Horizontal);
    split->setChildrenCollapsible(false);
    split->setHandleWidth(12);
    auto* terminal = new QWidget;
    terminal->setMinimumWidth(320);
    auto* terminalLayout = new QVBoxLayout(terminal);
    terminalLayout->setContentsMargins(0, 0, 0, 0);
    terminalLayout->setSpacing(6);
    auto* chapterBar = new QHBoxLayout;
    chapter_ = new QComboBox;
    chapter_->setObjectName(QStringLiteral("gitChapter"));
    chapter_->setAccessibleName(QStringLiteral("练习章节"));
    for (const auto& chapter : git_chapters::chapters)
        chapter_->addItem(chapter.title, chapter.id);
    chapterBar->addWidget(chapter_, 1);
    fill_ = new QPushButton(QStringLiteral("填入命令"));
    fill_->setObjectName(QStringLiteral("gitFillCommand"));
    fill_->setToolTip(QStringLiteral("把选中的示例填入命令框，按回车后执行。"));
    chapterBar->addWidget(fill_);
    terminalLayout->addLayout(chapterBar);
    chapterIntro_ = new QLabel;
    chapterIntro_->setObjectName(QStringLiteral("gitChapterIntro"));
    chapterIntro_->setWordWrap(true);
    terminalLayout->addWidget(chapterIntro_);

    examples_ = new QListWidget;
    examples_->setObjectName(QStringLiteral("gitExamples"));
    examples_->setAccessibleName(QStringLiteral("示例命令与练习进度"));
    examples_->setFont(fixed);
    examples_->setUniformItemSizes(true);
    examples_->setTextElideMode(Qt::ElideRight);
    examples_->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    terminalLayout->addWidget(examples_);
    exampleHint_ = new QLabel;
    exampleHint_->setObjectName(QStringLiteral("gitExampleHint"));
    exampleHint_->setWordWrap(true);
    terminalLayout->addWidget(exampleHint_);

    auto* input = new QHBoxLayout;
    command_ = new QLineEdit;
    command_->setObjectName(QStringLiteral("gitCommand"));
    command_->setAccessibleName(QStringLiteral("Git 命令"));
    command_->setPlaceholderText(QStringLiteral("git status"));
    command_->setFont(fixed);
    execute_ = new QPushButton(QStringLiteral("执行"));
    execute_->setObjectName(QStringLiteral("gitExecute"));
    stop_ = new QPushButton(QStringLiteral("停止"));
    stop_->hide();
    input->addWidget(command_, 1);
    input->addWidget(execute_);
    input->addWidget(stop_);
    terminalLayout->addLayout(input);
    activity_ = new QLabel;
    activity_->setObjectName(QStringLiteral("gitActivity"));
    activity_->setTextFormat(Qt::PlainText);
    activity_->setWordWrap(true);
    terminalLayout->addWidget(activity_);
    output_ = new QPlainTextEdit;
    output_->setObjectName(QStringLiteral("gitCommandOutput"));
    output_->setAccessibleName(QStringLiteral("Git 命令输出"));
    output_->setPlaceholderText(QStringLiteral("Git 命令输出"));
    output_->setFont(fixed);
    output_->setReadOnly(true);
    output_->setMinimumHeight(128);
    output_->setMaximumBlockCount(2500);
    terminalLayout->addWidget(output_, 1);

    auto* sampleBar = new QHBoxLayout;
    sampleToggle_ = new QToolButton;
    sampleToggle_->setObjectName(QStringLiteral("gitSampleToggle"));
    sampleToggle_->setToolButtonStyle(Qt::ToolButtonTextBesideIcon);
    sampleToggle_->setCheckable(true);
    sampleBar->addWidget(sampleToggle_);
    sampleBar->addStretch(1);
    reloadSample_ = new QPushButton(QStringLiteral("重新读取"));
    reloadSample_->setToolTip(QStringLiteral("读取磁盘上的文件并丢弃代码区未保存的编辑。"));
    saveSample_ = new QPushButton(QStringLiteral("保存代码"));
    saveSample_->setObjectName(QStringLiteral("gitSaveSample"));
    sampleBar->addWidget(reloadSample_);
    sampleBar->addWidget(saveSample_);
    terminalLayout->addLayout(sampleBar);
    auto* sampleEditor = new CodeEditor;
    sampleEditor->setTraceCompletionsEnabled(false);
    sample_ = sampleEditor;
    sample_->setObjectName(QStringLiteral("gitSampleCode"));
    sample_->setAccessibleName(QStringLiteral("练习代码 src/main.cpp"));
    sample_->setPlaceholderText(QStringLiteral("当前分支没有可读取的 src/main.cpp"));
    sample_->setFont(fixed);
    sample_->setMinimumHeight(68);
    sample_->setMaximumHeight(104);
    terminalLayout->addWidget(sample_);
    split->addWidget(terminal);

    auto* feedback = new QSplitter(Qt::Vertical);
    feedback->setChildrenCollapsible(false);
    feedback->setHandleWidth(12);
    auto* history = new QWidget;
    auto* historyLayout = new QVBoxLayout(history);
    historyLayout->setContentsMargins(0, 0, 0, 0);
    graphHeading_ = new QLabel(QStringLiteral("分支与提交图"));
    graphHeading_->setObjectName(QStringLiteral("gitGraphHeading"));
    historyLayout->addWidget(graphHeading_);
    graph_ = new QTreeWidget;
    graph_->setObjectName(QStringLiteral("gitCommitGraph"));
    graph_->setHeaderLabels({QStringLiteral("分支图"), QStringLiteral("提交"), QStringLiteral("提交说明"), QStringLiteral("引用")});
    graph_->setRootIsDecorated(false);
    graph_->setIndentation(0);
    graph_->setUniformRowHeights(true);
    graph_->setHorizontalScrollMode(QAbstractItemView::ScrollPerPixel);
    graph_->setItemDelegateForColumn(0, new GitLanes(graph_));
    graph_->header()->setStretchLastSection(false);
    graph_->header()->setSectionResizeMode(1, QHeaderView::ResizeToContents);
    graph_->header()->setSectionResizeMode(2, QHeaderView::Stretch);
    graph_->header()->setSectionResizeMode(3, QHeaderView::Interactive);
    graph_->setColumnWidth(3, 210);
    historyLayout->addWidget(graph_, 1);
    feedback->addWidget(history);

    auto* changesPanel = new QWidget;
    auto* changesLayout = new QVBoxLayout(changesPanel);
    changesLayout->setContentsMargins(0, 0, 0, 0);
    changesHeading_ = new QLabel(QStringLiteral("文件变化"));
    changesHeading_->setObjectName(QStringLiteral("gitChangesHeading"));
    changesLayout->addWidget(changesHeading_);
    changes_ = new QTreeWidget;
    changes_->setObjectName(QStringLiteral("gitChangedFiles"));
    changes_->setRootIsDecorated(false);
    changes_->setUniformRowHeights(true);
    changes_->setHeaderLabels({QStringLiteral("文件"), QStringLiteral("工作区"), QStringLiteral("暂存区")});
    changes_->header()->setStretchLastSection(false);
    changes_->header()->setSectionResizeMode(0, QHeaderView::Stretch);
    changes_->header()->setSectionResizeMode(1, QHeaderView::ResizeToContents);
    changes_->header()->setSectionResizeMode(2, QHeaderView::ResizeToContents);
    changesLayout->addWidget(changes_, 1);
    status_ = new QPlainTextEdit;
    status_->setObjectName(QStringLiteral("gitRepositoryStatus"));
    status_->setFont(fixed);
    status_->setReadOnly(true);
    auto* statusPanel = workbenchPanel(this, QStringLiteral("仓库状态 · git status"), status_);
    options->addAction(QStringLiteral("查看完整仓库状态"), statusPanel,
                       [statusPanel] { openWorkbenchPanel(statusPanel); });
    feedback->addWidget(changesPanel);
    feedback->setSizes({520, 235});
    split->addWidget(feedback);
    split->setStretchFactor(0, 0);
    split->setStretchFactor(1, 1);
    split->setSizes({400, 980});
    layout->addWidget(split, 1);

    connect(execute_, &QPushButton::clicked, this, &GitPractice::submit);
    connect(command_, &QLineEdit::returnPressed, this, &GitPractice::submit);
    connect(chapter_, &QComboBox::currentIndexChanged, this, [this] {
        showChapter();
        saveProgress();
    });
    connect(examples_, &QListWidget::currentRowChanged, this, [this](int row) {
        exampleHint_->setText(row < 0 ? QString{} : git_chapters::chapters.at(chapter_->currentIndex()).steps.at(row).hint);
    });
    connect(examples_, &QListWidget::itemChanged, this, [this](QListWidgetItem* item) {
        const QSignalBlocker blockExamples(examples_);
        item->setForeground(item->checkState() == Qt::Checked ? successColor : textColor);
        saveProgress();
    });
    connect(examples_, &QListWidget::itemDoubleClicked, this, &GitPractice::fillCommand);
    connect(fill_, &QPushButton::clicked, this, &GitPractice::fillCommand);
    connect(sampleToggle_, &QToolButton::toggled, this, &GitPractice::setSampleExpanded);
    connect(reloadSample_, &QPushButton::clicked, this, &GitPractice::reloadSample);
    connect(saveSample_, &QPushButton::clicked, this, &GitPractice::saveSample);
    connect(sample_->document(), &QTextDocument::modificationChanged, this, &GitPractice::updateSampleControls);
    connect(newButton_, &QAction::triggered, this, &GitPractice::newSession);
    connect(refreshButton_, &QAction::triggered, this, [this] { result_.clear(); refresh(); });
    connect(openFolder_, &QAction::triggered, this, [this] {
        if (!QDesktopServices::openUrl(QUrl::fromLocalFile(workPath())))
            setActivity(QStringLiteral("无法在文件管理器打开练习目录。"), errorColor);
    });
    connect(stop_, &QPushButton::clicked, this, [this] {
        result_ = QStringLiteral("命令已停止");
        process_.kill();
    });
    process_.setStandardInputFile(QProcess::nullDevice());
#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* options) {
        options->flags |= CREATE_NO_WINDOW;
    });
#endif
    connect(&process_, &QProcess::finished, this, [this](int code, QProcess::ExitStatus status) {
        finished(status == QProcess::NormalExit ? code : -1, true);
    });
    connect(&process_, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart)
            finished(-1, false);
    });
    timeout_.setSingleShot(true);
    connect(&timeout_, &QTimer::timeout, this, [this] {
        if (operation_ == Operation::Command)
            result_ = QStringLiteral("命令超时，已停止");
        process_.kill();
    });
    showChapter();
    setIdle();
    QTimer::singleShot(0, this, &GitPractice::resume);
}

GitPractice::~GitPractice()
{
    process_.disconnect(this);
    if (process_.state() != QProcess::NotRunning) {
        process_.kill();
        process_.waitForFinished(3000);
    }
}

QString GitPractice::workPath() const
{
    return QDir(sessionPath_).filePath(QStringLiteral("work"));
}

QString GitPractice::progressPath() const
{
    return QDir(sessionPath_).filePath(QStringLiteral("chapter-progress.ini"));
}

void GitPractice::restoreChapter()
{
    QSettings progress(progressPath(), QSettings::IniFormat);
    const QSignalBlocker blockChapter(chapter_);
    const int index = chapter_->findData(progress.value(QStringLiteral("chapter")));
    if (index >= 0)
        chapter_->setCurrentIndex(index);
    showChapter();
}

void GitPractice::showChapter()
{
    const auto& chapter = git_chapters::chapters.at(chapter_->currentIndex());
    QStringList checked;
    if (!sessionPath_.isEmpty()) {
        const QSettings progress(progressPath(), QSettings::IniFormat);
        checked = progress.value(QStringLiteral("checked/") + chapter.id).toStringList();
    }
    chapterIntro_->setText(chapter.intro);
    {
        const QSignalBlocker blockExamples(examples_);
        examples_->clear();
        for (int index = 0; index < chapter.steps.size(); ++index) {
            const auto& step = chapter.steps.at(index);
            auto* item = new QListWidgetItem(step.command, examples_);
            item->setFlags(item->flags() | Qt::ItemIsUserCheckable);
            const bool done = checked.contains(QString::number(index));
            item->setCheckState(done ? Qt::Checked : Qt::Unchecked);
            item->setForeground(done ? successColor : textColor);
            item->setToolTip(step.command + QLatin1Char('\n') + step.hint);
        }
    }
    examples_->setCurrentRow(0);
    const int visibleRows = qMin(examples_->count(), 4);
    examples_->setFixedHeight(visibleRows * examples_->sizeHintForRow(0) + 2 * examples_->frameWidth());
    setSampleExpanded(chapter.usesEditor || sample_->document()->isModified());
}

void GitPractice::fillCommand()
{
    const auto* item = examples_->currentItem();
    if (!item || !command_->isEnabled())
        return;
    command_->setText(item->text());
    command_->setFocus();
}

void GitPractice::saveProgress()
{
    if (sessionPath_.isEmpty())
        return;
    QStringList checked;
    for (int row = 0; row < examples_->count(); ++row) {
        if (examples_->item(row)->checkState() == Qt::Checked)
            checked.append(QString::number(row));
    }
    QSettings progress(progressPath(), QSettings::IniFormat);
    const auto id = chapter_->currentData().toString();
    progress.setValue(QStringLiteral("chapter"), id);
    progress.setValue(QStringLiteral("checked/") + id, checked);
}

void GitPractice::checkCommand(int exitCode)
{
    const auto& chapter = git_chapters::chapters.at(chapter_->currentIndex());
    for (int row = 0; row < chapter.steps.size(); ++row) {
        auto* item = examples_->item(row);
        const auto& step = chapter.steps.at(row);
        if (item->checkState() == Qt::Unchecked && step.expectedExit == exitCode
            && gitArguments(step.command) == submittedCommand_) {
            item->setCheckState(Qt::Checked);
            const int next = row + 1;
            if (next < examples_->count())
                examples_->setCurrentRow(next);
            return;
        }
    }
}

QString GitPractice::samplePath() const
{
    if (sessionPath_.isEmpty())
        return {};
    const QDir work(workPath());
    const auto root = work.canonicalPath();
    const QFileInfo sample(work.filePath(QStringLiteral("src/main.cpp")));
    const auto canonical = sample.canonicalFilePath();
    if (root.isEmpty() || !sample.isFile() || sample.isSymLink() || !canonical.startsWith(root + QLatin1Char('/')))
        return {};
    return sample.absoluteFilePath();
}

void GitPractice::reloadSample()
{
    QFile file(samplePath());
    const bool opened = !file.fileName().isEmpty() && file.size() <= 128 * 1024 && file.open(QIODevice::ReadOnly);
    const auto bytes = opened ? file.readAll() : QByteArray{};
    sampleAvailable_ = opened && file.error() == QFileDevice::NoError;
    const auto contents = sampleAvailable_ ? bytes : QByteArray{};
    if (contents != sampleBytes_ || sample_->document()->isModified()) {
        sampleBytes_ = contents;
        sample_->setPlainText(QString::fromUtf8(sampleBytes_));
    }
    updateSampleControls();
}

void GitPractice::saveSample()
{
    const auto path = samplePath();
    QFile existing(path);
    if (path.isEmpty() || !existing.open(QIODevice::ReadOnly) || existing.read(128 * 1024 + 1) != sampleBytes_) {
        setActivity(QStringLiteral("磁盘上的代码已变化。请先保留编辑内容，再重新读取文件。"), warningColor);
        return;
    }
    existing.close();
    auto bytes = sample_->toPlainText().toUtf8();
    if (sampleBytes_.contains("\r\n"))
        bytes.replace("\n", "\r\n");
    QSaveFile save(path);
    if (!save.open(QIODevice::WriteOnly) || save.write(bytes) != bytes.size() || !save.commit()) {
        setActivity(QStringLiteral("无法保存练习代码。"), errorColor);
        return;
    }
    sampleBytes_ = bytes;
    sample_->document()->setModified(false);
    result_ = QStringLiteral("代码已保存");
    refresh();
}

void GitPractice::setSampleExpanded(bool expanded)
{
    const QSignalBlocker blockToggle(sampleToggle_);
    sampleToggle_->setChecked(expanded);
    sampleToggle_->setArrowType(expanded ? Qt::DownArrow : Qt::RightArrow);
    sampleToggle_->setToolTip(expanded ? QStringLiteral("收起代码区") : QStringLiteral("展开代码区"));
    sample_->setVisible(expanded);
    reloadSample_->setVisible(expanded);
    saveSample_->setVisible(expanded);
}

void GitPractice::updateSampleControls()
{
    const bool ready = operation_ == Operation::Idle && !sessionPath_.isEmpty();
    const bool modified = sample_->document()->isModified();
    sample_->setReadOnly(!ready || !sampleAvailable_);
    sampleToggle_->setText(modified ? QStringLiteral("练习代码 · 未保存") : QStringLiteral("练习代码 · src/main.cpp"));
    reloadSample_->setEnabled(ready);
    saveSample_->setEnabled(ready && sampleAvailable_ && modified);
    newButton_->setEnabled(operation_ == Operation::Idle && !gitPath_.isEmpty() && !modified);
    newButton_->setToolTip(modified ? QStringLiteral("保存或重新读取代码后可新建沙盒。") : QString{});
}

void GitPractice::resume()
{
    if (operation_ != Operation::Idle || gitPath_.isEmpty())
        return;
    QFile recent(QDir(sessionsPath_).filePath(QStringLiteral("current.txt")));
    if (recent.open(QIODevice::ReadOnly)) {
        const auto name = QString::fromUtf8(recent.readAll()).trimmed();
        static const QRegularExpression sessionName(QStringLiteral("^session-[a-zA-Z0-9]+$"));
        const QDir session(QDir(sessionsPath_).filePath(name));
        if (sessionName.match(name).hasMatch() && QFileInfo(session.filePath("work/.git")).isDir()) {
            sessionPath_ = session.path();
            path_->setText(QDir::toNativeSeparators(workPath()));
            path_->setToolTip(path_->text());
            restoreChapter();
            refresh();
            return;
        }
    }
    newSession();
}

void GitPractice::newSession()
{
    if (operation_ != Operation::Idle || gitPath_.isEmpty())
        return;
    if (!QDir().mkpath(sessionsPath_)) {
        setActivity(QStringLiteral("无法创建练习目录。"), errorColor);
        return;
    }
    auto candidate = std::make_unique<QTemporaryDir>(QDir(sessionsPath_).filePath("session-XXXXXX"));
    const QDir session(candidate->path());
    if (!candidate->isValid() || !copySeed(seedPath_, QDir(session.filePath("work")))) {
        setActivity(QStringLiteral("无法复制练习素材。"), errorColor);
        return;
    }

    newSession_ = std::move(candidate);
    setupCommands_ = {
        {"init", "--quiet", "--template=", "--initial-branch=main"},
        {"config", "user.name", QStringLiteral("Git 练习者")},
        {"config", "user.email", "git-learner@example.invalid"},
        {"add", "--all"},
        {"commit", "--quiet", "-m", QStringLiteral("初始化 Git 练习项目")},
        {"init", "--bare", "--quiet", "--template=", "--initial-branch=main", "../remote.git"},
        {"remote", "add", "origin", "../remote.git"},
        {"push", "--quiet", "--set-upstream", "origin", "main"},
    };
    setActivity(QStringLiteral("正在创建练习仓库和本地远端…"), commandColor);
    setupNext();
}

void GitPractice::setupNext()
{
    if (!setupCommands_.isEmpty()) {
        start(Operation::Setup, setupCommands_.takeFirst());
        return;
    }
    sessionPath_ = newSession_->path();
    newSession_->setAutoRemove(false);
    newSession_.reset();
    QSaveFile recent(QDir(sessionsPath_).filePath(QStringLiteral("current.txt")));
    const auto name = QFileInfo(sessionPath_).fileName().toUtf8();
    const bool saved = recent.open(QIODevice::WriteOnly) && recent.write(name) == name.size() && recent.commit();
    path_->setText(QDir::toNativeSeparators(workPath()));
    path_->setToolTip(path_->text());
    restoreChapter();
    saveProgress();
    output_->setPlainText(QStringLiteral("练习仓库已创建。origin 指向同一沙盒里的本地远端。"));
    result_ = saved ? QStringLiteral("沙盒已就绪") : QStringLiteral("沙盒已创建，但无法保存下次打开的位置");
    refresh();
}

void GitPractice::submit()
{
    if (operation_ != Operation::Idle || sessionPath_.isEmpty())
        return;
    const auto text = command_->text().trimmed();
    if (text.isEmpty())
        return;
    const auto arguments = gitArguments(text);
    if (!arguments) {
        setActivity(QStringLiteral("请输入一条以 git 开头的命令，并检查引号是否成对。"), warningColor);
        return;
    }
    showTerminalText(output_, QStringLiteral("\n> ") + text, commandColor);
    command_->clear();
    submittedCommand_ = *arguments;
    focusCommand_ = true;
    result_.clear();
    setActivity(QStringLiteral("正在执行命令…"), commandColor);
    start(Operation::Command, *arguments);
}

void GitPractice::refresh()
{
    refreshError_.clear();
    setActivity(QStringLiteral("正在读取仓库状态和提交图…"), commandColor);
    start(Operation::Status, {"--no-optional-locks", "status", "--untracked-files=all"});
}

void GitPractice::start(Operation operation, const QStringList& arguments)
{
    operation_ = operation;
    command_->setEnabled(false);
    execute_->setEnabled(false);
    chapter_->setEnabled(false);
    examples_->setEnabled(false);
    fill_->setEnabled(false);
    updateSampleControls();
    refreshButton_->setEnabled(false);
    stop_->setVisible(operation == Operation::Command);

    const QDir session(newSession_ ? newSession_->path() : sessionPath_);
    auto env = QProcessEnvironment::systemEnvironment();
    for (const auto& key : env.keys()) {
        if (key.startsWith("GIT_", Qt::CaseInsensitive))
            env.remove(key);
    }
    env.insert("GIT_CONFIG_NOSYSTEM", "1");
    env.insert("GIT_CONFIG_GLOBAL", session.filePath("global.gitconfig"));
    env.insert("GIT_CONFIG_SYSTEM", session.filePath("system.gitconfig"));
    // 即使练习仓库的 .git 被移走，也不让 Git 向上找到主项目。
    env.insert("GIT_CEILING_DIRECTORIES", session.absolutePath());
    env.insert("GIT_TERMINAL_PROMPT", "0");
    env.insert("GIT_EDITOR", ":");
    process_.setProcessEnvironment(env);
    process_.setWorkingDirectory(session.filePath("work"));
    QStringList full = {"--no-pager", "-c", "core.quotepath=false"};
    full << "-c" << (operation == Operation::Command || operation == Operation::Status
        ? "color.ui=always" : "color.ui=false");
    timeout_.start(operation == Operation::Command ? 60000 : 12000);
    process_.start(gitPath_, full + arguments);
}

void GitPractice::finished(int code, bool started)
{
    timeout_.stop();
    const auto outputBytes = process_.readAllStandardOutput();
    const auto standardOutput = QString::fromUtf8(outputBytes);
    const auto standardError = started ? QString::fromUtf8(process_.readAllStandardError()) : process_.errorString();
    const auto diagnostic = standardError.trimmed().isEmpty() ? QStringLiteral("退出码 %1").arg(code) : standardError.trimmed();
    switch (operation_) {
    case Operation::Setup:
        if (code == 0) {
            setupNext();
        } else {
            newSession_.reset();
            setupCommands_.clear();
            setActivity(QStringLiteral("创建沙盒失败"), errorColor);
            showTerminalText(output_, diagnostic, errorColor);
            setIdle();
        }
        break;
    case Operation::Command:
        commandFailed_ = code != 0;
        if (result_.isEmpty())
            checkCommand(code);
        if (!standardOutput.isEmpty()) {
            auto text = standardOutput;
            if (text.endsWith('\n'))
                text.chop(text.endsWith(QStringLiteral("\r\n")) ? 2 : 1);
            showTerminalText(output_, text);
        }
        if (!standardError.trimmed().isEmpty())
            showTerminalText(output_, standardError.trimmed(), commandFailed_ ? errorColor : textColor);
        if (result_.isEmpty())
            result_ = code < 0 ? QStringLiteral("命令异常退出") : QStringLiteral("退出码 %1").arg(code);
        showTerminalText(output_, QStringLiteral("[%1]").arg(result_), commandFailed_ ? errorColor : successColor);
        refresh();
        break;
    case Operation::Status:
        status_->clear();
        showTerminalText(status_, code == 0 ? standardOutput.trimmed() : diagnostic,
                         code == 0 ? textColor : errorColor);
        status_->moveCursor(QTextCursor::Start);
        if (code != 0)
            refreshError_ = QStringLiteral("读取 git status 失败");
        start(Operation::Changes, {"--no-optional-locks", "status", "--porcelain=v1", "-z", "--untracked-files=all"});
        break;
    case Operation::Changes:
        showChanges(code == 0 ? outputBytes : QByteArray{});
        if (code != 0) {
            changesHeading_->setText(QStringLiteral("读取文件变化失败"));
            changesHeading_->setToolTip(diagnostic);
            if (refreshError_.isEmpty())
                refreshError_ = QStringLiteral("读取文件变化失败");
        }
        start(Operation::Graph, {"--no-optional-locks", "-c", "log.graphColors=red,green,yellow,blue,magenta,cyan",
            "log", "--all", "--graph", "--color=always", "--decorate=short", "--no-show-signature",
            "--max-count=" + QString::number(historyLimit), "--format=%x1f%h%x1f%D%x1f%s"});
        break;
    case Operation::Graph:
        showGraph(code == 0 ? standardOutput : QString{});
        if (code != 0) {
            graphHeading_->setText(QStringLiteral("读取提交图失败"));
            graphHeading_->setToolTip(diagnostic);
            refreshError_ = refreshError_.isEmpty() ? QStringLiteral("读取提交图失败") : QStringLiteral("读取仓库状态失败");
        }
        setActivity((result_.isEmpty() ? QString{} : result_ + QStringLiteral(" · "))
                    + (refreshError_.isEmpty() ? QStringLiteral("仓库状态已更新") : refreshError_),
                    refreshError_.isEmpty() && !(focusCommand_ && commandFailed_) ? successColor : errorColor);
        setIdle();
        if (!sample_->document()->isModified())
            reloadSample();
        if (std::exchange(focusCommand_, false))
            command_->setFocus();
        break;
    case Operation::Idle: break;
    }
}

void GitPractice::showChanges(const QByteArray& status)
{
    changes_->clear();
    changesHeading_->setToolTip({});
    const auto records = status.split('\0');
    int stagedCount = 0, workingCount = 0, conflictCount = 0;
    for (qsizetype index = 0; index < records.size(); ++index) {
        const auto& record = records.at(index);
        if (record.size() < 4)
            continue;
        const auto code = record.first(2);
        auto file = QString::fromUtf8(record.sliced(3));
        // porcelain -z 在重命名或复制记录中先写目标，再写来源。
        if ((code.contains('R') || code.contains('C')) && index + 1 < records.size())
            file = QString::fromUtf8(records.at(++index)) + QStringLiteral(" → ") + file;

        QString working = fileStatus(code.at(1));
        QString staged = fileStatus(code.at(0));
        const bool conflict = code.contains('U') || code == "AA" || code == "DD";
        if (code == "??")
            working = QStringLiteral("未跟踪");
        if (conflict) {
            working = QStringLiteral("冲突");
            staged = QStringLiteral("未合并");
        }
        conflictCount += conflict;
        stagedCount += !conflict && staged != QStringLiteral("—");
        workingCount += !conflict && working != QStringLiteral("—");
        auto* item = new QTreeWidgetItem(changes_, {file, working, staged});
        item->setToolTip(0, file);
        item->setToolTip(1, QStringLiteral("Git 状态：%1").arg(QString::fromLatin1(code)));
        item->setToolTip(2, item->toolTip(1));
        if (working != QStringLiteral("—"))
            item->setForeground(1, QColor(conflict ? "#fb7185" : "#fbbf24"));
        if (staged != QStringLiteral("—"))
            item->setForeground(2, QColor(conflict ? "#fb7185" : "#86efac"));
    }
    const auto count = changes_->topLevelItemCount();
    changesHeading_->setText(count ? QStringLiteral("工作区 %1  ·  已暂存 %2  ·  冲突 %3")
                                         .arg(workingCount).arg(stagedCount).arg(conflictCount)
                                  : QStringLiteral("文件变化 · 工作区和暂存区干净"));
}

void GitPractice::showGraph(const QString& log)
{
    graph_->setUpdatesEnabled(false);
    graph_->clear();
    graphHeading_->setToolTip({});
    int widest = 0;
    int commits = 0;
    for (const auto& line : log.split('\n', Qt::SkipEmptyParts)) {
        const auto fields = line.split(QChar(0x1f));
        const auto [lanes, colors] = parseLanes(fields.first());
        auto* item = new QTreeWidgetItem(graph_);
        item->setText(0, lanes);
        item->setData(0, laneColorsRole, colors);
        widest = qMax(widest, static_cast<int>(lanes.size()));
        if (fields.size() >= 4) {
            item->setText(1, fields.at(1));
            item->setText(2, fields.mid(3).join(QChar(0x1f)).trimmed());
            item->setText(3, fields.at(2));
            for (int column = 1; column < 4; ++column)
                item->setToolTip(column, item->text(column));
            item->setForeground(1, warningColor);
            item->setForeground(3, item->text(3).startsWith(QStringLiteral("HEAD"))
                ? commandColor : QColor("#c4b5fd"));
            ++commits;
        }
    }
    graph_->setColumnWidth(0, qMax(82, widest * laneWidth + 16));
    graph_->setUpdatesEnabled(true);
    graphHeading_->setText(commits ? QStringLiteral("分支与提交图 · %1 笔%2")
                                      .arg(commits).arg(commits == historyLimit ? QStringLiteral("（最近）") : QString{})
                                   : QStringLiteral("分支与提交图 · 暂无提交"));
}

void GitPractice::setIdle()
{
    operation_ = Operation::Idle;
    const bool ready = !sessionPath_.isEmpty();
    command_->setEnabled(ready);
    execute_->setEnabled(ready);
    chapter_->setEnabled(true);
    examples_->setEnabled(ready);
    fill_->setEnabled(ready);
    openFolder_->setEnabled(ready);
    refreshButton_->setEnabled(ready);
    updateSampleControls();
    stop_->hide();
    if (gitPath_.isEmpty())
        setActivity(QStringLiteral("未找到 Git。安装 Git 后重新打开工作台。"), errorColor);
}

void GitPractice::setActivity(const QString& text, const QColor& color)
{
    activity_->setStyleSheet(QStringLiteral("color: %1;").arg(color.name()));
    activity_->setText(text);
}
