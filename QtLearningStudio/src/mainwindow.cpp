#include "mainwindow.h"

#include <QDir>
#include <QFileDialog>
#include <QFileInfo>
#include <QFileSystemModel>
#include <QHBoxLayout>
#include <QItemSelectionModel>
#include <QLabel>
#include <QLineEdit>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QScrollArea>
#include <QScrollBar>
#include <QSplitter>
#include <QStatusBar>
#include <QTimer>
#include <QTreeView>
#include <QUrl>
#include <QVBoxLayout>
#include <QDesktopServices>

CourseFileFilter::CourseFileFilter(QObject *parent)
    : QSortFilterProxyModel(parent)
{
    setRecursiveFilteringEnabled(true);
    setFilterCaseSensitivity(Qt::CaseInsensitive);
}

bool CourseFileFilter::filterAcceptsRow(int sourceRow, const QModelIndex &sourceParent) const
{
    auto *fileModel = qobject_cast<QFileSystemModel *>(sourceModel());
    if (fileModel == nullptr)
        return QSortFilterProxyModel::filterAcceptsRow(sourceRow, sourceParent);

    const QModelIndex sourceIndex = fileModel->index(sourceRow, 0, sourceParent);
    if (fileModel->fileName(sourceIndex) == QStringLiteral(".git"))
        return false;

    return QSortFilterProxyModel::filterAcceptsRow(sourceRow, sourceParent);
}

MainWindow::MainWindow(const QString &courseRoot, QWidget *parent)
    : QMainWindow(parent),
      m_fileSystemModel(new QFileSystemModel(this)),
      m_fileFilter(new CourseFileFilter(this))
{
    setWindowTitle(tr("Qt 学习工作台"));
    setMinimumSize(1080, 700);
    resize(1440, 900);

    m_fileSystemModel->setFilter(QDir::AllEntries | QDir::NoDotAndDotDot | QDir::Hidden);
    m_fileFilter->setSourceModel(m_fileSystemModel);

    buildInterface();
    setCourseRoot(courseRoot);
}

void MainWindow::buildInterface()
{
    setStyleSheet(QStringLiteral(R"(
        QWidget {
            background: #111318;
            color: #e8eaf0;
            font-family: "Segoe UI", "Microsoft YaHei UI", sans-serif;
            font-size: 13px;
        }
        QWidget#Sidebar { background: #181a20; border-right: 1px solid #292c35; }
        QWidget#ConversationPanel { background: #111318; }
        QWidget#MaterialsPanel { background: #171920; border-left: 1px solid #292c35; }
        QLabel#BrandMark {
            background: #d7f36a; color: #20251b; border-radius: 10px;
            font-size: 20px; font-weight: 700; min-width: 38px; max-width: 38px;
            min-height: 38px; max-height: 38px; qproperty-alignment: AlignCenter;
        }
        QLabel#Muted { color: #9ba0ad; }
        QLabel#SectionTitle { font-size: 17px; font-weight: 650; }
        QPushButton {
            background: #22252d; border: 1px solid #343843; border-radius: 9px;
            padding: 9px 12px; text-align: left;
        }
        QPushButton:hover { background: #2b2f39; border-color: #484e5c; }
        QPushButton#NewChatButton { background: #d7f36a; color: #20251b; border: 0; font-weight: 650; }
        QPushButton#NewChatButton:hover { background: #e3ff7c; }
        QPushButton#SendButton { background: #d7f36a; color: #20251b; border: 0; font-weight: 700; min-width: 78px; }
        QPushButton#SendButton:hover { background: #e3ff7c; }
        QLineEdit, QPlainTextEdit {
            background: #1b1e26; border: 1px solid #343843; border-radius: 10px;
            padding: 10px; selection-background-color: #627b27;
        }
        QLineEdit:focus, QPlainTextEdit:focus { border-color: #a8c64e; }
        QTreeView {
            background: #171920; alternate-background-color: #1b1e26;
            border: 0; outline: 0; padding: 4px;
        }
        QTreeView::item { padding: 5px 2px; border-radius: 5px; }
        QTreeView::item:hover { background: #252934; }
        QTreeView::item:selected { background: #343d28; color: #eaf5c3; }
        QLabel#CourseRootLabel { color: #9ba0ad; }
        QScrollArea { border: 0; background: transparent; }
        QScrollBar:vertical { background: transparent; width: 9px; margin: 2px; }
        QScrollBar::handle:vertical { background: #3b404b; border-radius: 4px; min-height: 24px; }
        QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical { height: 0; }
        QStatusBar { background: #171920; color: #9ba0ad; border-top: 1px solid #292c35; }
    )"));

    auto *splitter = new QSplitter(Qt::Horizontal, this);
    splitter->setChildrenCollapsible(false);
    splitter->setHandleWidth(1);
    splitter->addWidget(buildSidebar());
    splitter->addWidget(buildConversationPanel());
    splitter->addWidget(buildMaterialsPanel());
    splitter->setStretchFactor(0, 0);
    splitter->setStretchFactor(1, 1);
    splitter->setStretchFactor(2, 0);
    splitter->setSizes({220, 820, 360});
    setCentralWidget(splitter);

    statusBar()->showMessage(tr("第 0 阶段 · Qt Widgets 外壳与课程资料浏览"));
}

QWidget *MainWindow::buildSidebar()
{
    auto *sidebar = new QWidget;
    sidebar->setObjectName(QStringLiteral("Sidebar"));
    sidebar->setMinimumWidth(205);
    sidebar->setMaximumWidth(260);

    auto *layout = new QVBoxLayout(sidebar);
    layout->setContentsMargins(16, 18, 16, 16);
    layout->setSpacing(12);

    auto *brandRow = new QHBoxLayout;
    auto *brandMark = new QLabel(QStringLiteral("Q"));
    brandMark->setObjectName(QStringLiteral("BrandMark"));
    auto *brandName = new QLabel(tr("Qt Learning"));
    brandName->setStyleSheet(QStringLiteral("font-size: 16px; font-weight: 700;"));
    brandRow->addWidget(brandMark);
    brandRow->addWidget(brandName);
    brandRow->addStretch();
    layout->addLayout(brandRow);

    auto *newChatButton = new QPushButton(tr("＋  新建学习对话"));
    newChatButton->setObjectName(QStringLiteral("NewChatButton"));
    connect(newChatButton, &QPushButton::clicked, this, &MainWindow::clearConversation);
    layout->addWidget(newChatButton);

    auto *sectionLabel = new QLabel(tr("工作区"));
    sectionLabel->setObjectName(QStringLiteral("Muted"));
    layout->addWidget(sectionLabel);

    auto *conversationButton = new QPushButton(tr("▣  学习对话"));
    conversationButton->setEnabled(false);
    layout->addWidget(conversationButton);

    auto *materialsButton = new QPushButton(tr("⌕  浏览课程资料"));
    connect(materialsButton, &QPushButton::clicked, this, [this] {
        m_searchEdit->setFocus();
        statusBar()->showMessage(tr("在右侧搜索源码、笔记、题目或测试素材。"), 4000);
    });
    layout->addWidget(materialsButton);

    auto *mapButton = new QPushButton(tr("☷  打开课程总览"));
    connect(mapButton, &QPushButton::clicked, this, &MainWindow::openCourseReadme);
    layout->addWidget(mapButton);

    layout->addStretch();

    auto *courseHint = new QLabel(
        tr("这里先做界面骨架。对话历史、搜索索引和真实模型连接会在后续课程中逐步实现。"));
    courseHint->setObjectName(QStringLiteral("Muted"));
    courseHint->setWordWrap(true);
    layout->addWidget(courseHint);

    return sidebar;
}

QWidget *MainWindow::buildConversationPanel()
{
    auto *panel = new QWidget;
    panel->setObjectName(QStringLiteral("ConversationPanel"));
    auto *layout = new QVBoxLayout(panel);
    layout->setContentsMargins(28, 18, 28, 18);
    layout->setSpacing(14);

    auto *topBar = new QHBoxLayout;
    auto *title = new QLabel(tr("学习对话"));
    title->setObjectName(QStringLiteral("SectionTitle"));
    auto *mode = new QLabel(tr("本地课程模式 · 尚未连接模型"));
    mode->setObjectName(QStringLiteral("Muted"));
    topBar->addWidget(title);
    topBar->addStretch();
    topBar->addWidget(mode);
    layout->addLayout(topBar);

    m_conversationScroll = new QScrollArea(panel);
    m_conversationScroll->setWidgetResizable(true);
    auto *messages = new QWidget;
    m_messageLayout = new QVBoxLayout(messages);
    m_messageLayout->setContentsMargins(8, 12, 8, 12);
    m_messageLayout->setSpacing(16);
    m_messageLayout->addStretch();
    m_conversationScroll->setWidget(messages);
    layout->addWidget(m_conversationScroll, 1);

    auto *composerCard = new QWidget(panel);
    composerCard->setObjectName(QStringLiteral("Composer"));
    composerCard->setStyleSheet(QStringLiteral(
        "QWidget#Composer { background:#191c23; border:1px solid #343843; border-radius:14px; }"));
    auto *composerLayout = new QVBoxLayout(composerCard);
    composerLayout->setContentsMargins(12, 10, 12, 10);
    composerLayout->setSpacing(8);

    m_composer = new QPlainTextEdit(composerCard);
    m_composer->setPlaceholderText(tr("描述你想学习的内容……（当前版本只演示界面交互）"));
    m_composer->setFixedHeight(84);
    m_composer->setStyleSheet(QStringLiteral(
        "QPlainTextEdit { background:transparent; border:0; padding:4px; }"));
    composerLayout->addWidget(m_composer);

    auto *composerFooter = new QHBoxLayout;
    auto *privacyHint = new QLabel(tr("课程资料留在本地；接入在线模型时再学习密钥与 TLS 安全。"));
    privacyHint->setObjectName(QStringLiteral("Muted"));
    auto *sendButton = new QPushButton(tr("发送  ↑"));
    sendButton->setObjectName(QStringLiteral("SendButton"));
    connect(sendButton, &QPushButton::clicked, this, &MainWindow::sendMessage);
    composerFooter->addWidget(privacyHint, 1);
    composerFooter->addWidget(sendButton);
    composerLayout->addLayout(composerFooter);
    layout->addWidget(composerCard);

    addWelcomeCard();
    return panel;
}

QWidget *MainWindow::buildMaterialsPanel()
{
    auto *panel = new QWidget;
    panel->setObjectName(QStringLiteral("MaterialsPanel"));
    panel->setMinimumWidth(300);
    panel->setMaximumWidth(470);

    auto *layout = new QVBoxLayout(panel);
    layout->setContentsMargins(16, 18, 16, 16);
    layout->setSpacing(10);

    auto *heading = new QLabel(tr("课程资料库"));
    heading->setObjectName(QStringLiteral("SectionTitle"));
    layout->addWidget(heading);

    auto *chooseButton = new QPushButton(tr("选择 Qt-Learning 文件夹…"));
    connect(chooseButton, &QPushButton::clicked, this, &MainWindow::chooseCourseRoot);
    layout->addWidget(chooseButton);

    auto *rootLabel = new QLabel(tr("尚未选择资料目录"));
    rootLabel->setObjectName(QStringLiteral("Muted"));
    rootLabel->setWordWrap(true);
    rootLabel->setTextInteractionFlags(Qt::TextSelectableByMouse);
    rootLabel->setProperty("courseRootLabel", true);
    rootLabel->setObjectName(QStringLiteral("CourseRootLabel"));
    layout->addWidget(rootLabel);

    m_searchEdit = new QLineEdit(panel);
    m_searchEdit->setPlaceholderText(tr("搜索文件名…"));
    connect(m_searchEdit, &QLineEdit::textChanged, m_fileFilter, [this](const QString &text) {
        m_fileFilter->setFilterFixedString(text.trimmed());
    });
    layout->addWidget(m_searchEdit);

    m_fileTree = new QTreeView(panel);
    m_fileTree->setModel(m_fileFilter);
    m_fileTree->setHeaderHidden(true);
    m_fileTree->setAnimated(true);
    m_fileTree->setUniformRowHeights(true);
    m_fileTree->setIndentation(14);
    m_fileTree->setColumnHidden(1, true);
    m_fileTree->setColumnHidden(2, true);
    m_fileTree->setColumnHidden(3, true);
    connect(m_fileTree, &QTreeView::doubleClicked, this, &MainWindow::openSelectedFile);
    connect(m_fileTree->selectionModel(), &QItemSelectionModel::currentChanged,
            this, [this](const QModelIndex &current, const QModelIndex &) {
                updateSelectedFile(current);
            });
    layout->addWidget(m_fileTree, 1);

    auto *openHint = new QLabel(tr("双击文档可用系统默认程序打开。隐藏 Git 数据目录，课程文件保持原样只读浏览。"));
    openHint->setObjectName(QStringLiteral("Muted"));
    openHint->setWordWrap(true);
    layout->addWidget(openHint);

    return panel;
}

void MainWindow::addWelcomeCard()
{
    auto *card = new QWidget;
    card->setStyleSheet(QStringLiteral(
        "QWidget { background:#191c23; border:1px solid #30343e; border-radius:14px; }"));
    auto *layout = new QVBoxLayout(card);
    layout->setContentsMargins(22, 18, 22, 18);
    layout->setSpacing(8);

    auto *title = new QLabel(tr("从一个窗口，逐步搭出完整的 Qt 学习工作台"));
    title->setStyleSheet(QStringLiteral("font-size:20px; font-weight:700; border:0; background:transparent;"));
    title->setWordWrap(true);
    auto *body = new QLabel(
        tr("我们会沿着仓库里的 C++ 与 Qt 课程逐步实现：对话布局、课程检索、会话存储、异步网络、取消与流式响应、SQLite、测试和安全连接。右侧可浏览这套课程中的源码、笔记、图片、PDF、题目与测试数据。"));
    body->setStyleSheet(QStringLiteral("color:#b5bac5; border:0; background:transparent;"));
    body->setWordWrap(true);
    auto *scope = new QLabel(
        tr("现在是第 0 课：QApplication、事件循环、QMainWindow、布局和 CMake。此版本是离线原型，不会伪装成已连接大模型。"));
    scope->setStyleSheet(QStringLiteral("color:#d7f36a; border:0; background:transparent;"));
    scope->setWordWrap(true);

    layout->addWidget(title);
    layout->addWidget(body);
    layout->addWidget(scope);
    m_messageLayout->insertWidget(0, card);
}

void MainWindow::addMessage(const QString &speaker, const QString &message, bool fromUser)
{
    auto *bubble = new QWidget;
    bubble->setMaximumWidth(760);
    bubble->setStyleSheet(fromUser
        ? QStringLiteral("QWidget { background:#26301e; border:1px solid #39462a; border-radius:14px; }")
        : QStringLiteral("QWidget { background:#191c23; border:1px solid #30343e; border-radius:14px; }"));

    auto *bubbleLayout = new QVBoxLayout(bubble);
    bubbleLayout->setContentsMargins(16, 11, 16, 12);
    bubbleLayout->setSpacing(6);

    auto *speakerLabel = new QLabel(speaker);
    speakerLabel->setStyleSheet(QStringLiteral("color:#d7f36a; font-weight:650; border:0; background:transparent;"));
    auto *messageLabel = new QLabel(message);
    messageLabel->setWordWrap(true);
    messageLabel->setTextInteractionFlags(Qt::TextSelectableByMouse);
    messageLabel->setStyleSheet(QStringLiteral("border:0; background:transparent;"));
    bubbleLayout->addWidget(speakerLabel);
    bubbleLayout->addWidget(messageLabel);

    auto *row = new QHBoxLayout;
    if (fromUser)
        row->addStretch();
    row->addWidget(bubble);
    if (!fromUser)
        row->addStretch();

    auto *rowWidget = new QWidget;
    rowWidget->setStyleSheet(QStringLiteral("background:transparent; border:0;"));
    rowWidget->setLayout(row);
    m_messageLayout->insertWidget(m_messageLayout->count() - 1, rowWidget);
    scrollConversationToBottom();
}

void MainWindow::setCourseRoot(const QString &path)
{
    const QString cleanedPath = path.trimmed();
    if (cleanedPath.isEmpty())
        return;

    const QDir directory(cleanedPath);
    if (!directory.exists()) {
        statusBar()->showMessage(tr("目录不存在，请重新选择课程文件夹。"), 6000);
        return;
    }

    m_courseRoot = directory.absolutePath();
    m_fileSystemModel->setRootPath(m_courseRoot);
    const QModelIndex sourceRoot = m_fileSystemModel->index(m_courseRoot);
    m_fileTree->setRootIndex(m_fileFilter->mapFromSource(sourceRoot));

    auto *rootLabel = findChild<QLabel *>(QStringLiteral("CourseRootLabel"));
    if (rootLabel != nullptr) {
        rootLabel->setText(QDir::toNativeSeparators(m_courseRoot));
        rootLabel->setToolTip(m_courseRoot);
    }
    statusBar()->showMessage(tr("已加载课程资料目录。工作台不复制或写入源文件。"), 5000);
}

void MainWindow::chooseCourseRoot()
{
    const QString startDir = m_courseRoot.isEmpty() ? QDir::homePath() : m_courseRoot;
    const QString path = QFileDialog::getExistingDirectory(
        this, tr("选择 Qt-Learning 文件夹"), startDir);
    if (!path.isEmpty())
        setCourseRoot(path);
}

void MainWindow::sendMessage()
{
    const QString message = m_composer->toPlainText().trimmed();
    if (message.isEmpty())
        return;

    addMessage(tr("你"), message, true);
    m_composer->clear();
    addMessage(
        tr("课程助手（离线原型）"),
        tr("我已把这条消息显示在对话里。当前第 0 课还没有接入大模型或网络请求；后续我们会先学信号与槽，再学习异步 Qt Network、TLS 校验和密钥管理，最后接入你选择的模型服务。"),
        false);
}

void MainWindow::openSelectedFile(const QModelIndex &index)
{
    const QModelIndex sourceIndex = m_fileFilter->mapToSource(index);
    const QString path = m_fileSystemModel->filePath(sourceIndex);
    if (QFileInfo(path).isDir())
        return;

    if (!QDesktopServices::openUrl(QUrl::fromLocalFile(path)))
        statusBar()->showMessage(tr("系统没有可用于打开此文件的程序。"), 5000);
}

void MainWindow::updateSelectedFile(const QModelIndex &index)
{
    if (!index.isValid())
        return;

    const QModelIndex sourceIndex = m_fileFilter->mapToSource(index);
    const QFileInfo info(m_fileSystemModel->filePath(sourceIndex));
    const QString kind = info.isDir() ? tr("文件夹") : tr("文件");
    statusBar()->showMessage(
        tr("%1 · %2 · %3 字节")
            .arg(kind, QDir::toNativeSeparators(info.filePath()))
            .arg(info.isDir() ? 0 : info.size()));
}

void MainWindow::openCourseReadme()
{
    if (m_courseRoot.isEmpty()) {
        statusBar()->showMessage(tr("请先在右侧选择 Qt-Learning 文件夹。"), 5000);
        return;
    }

    const QString readmePath = QDir(m_courseRoot).filePath(QStringLiteral("README.md"));
    if (!QFileInfo::exists(readmePath)) {
        statusBar()->showMessage(tr("这个目录中没有找到 README.md。"), 5000);
        return;
    }

    QDesktopServices::openUrl(QUrl::fromLocalFile(readmePath));
}

void MainWindow::clearConversation()
{
    while (m_messageLayout->count() > 0) {
        QLayoutItem *item = m_messageLayout->takeAt(0);
        if (QWidget *widget = item->widget())
            widget->deleteLater();
        delete item;
    }
    m_messageLayout->addStretch();
    addWelcomeCard();
    statusBar()->showMessage(tr("已开始一段新的本地学习对话。"), 3000);
}

void MainWindow::scrollConversationToBottom()
{
    QTimer::singleShot(0, this, [this] {
        if (m_conversationScroll != nullptr)
            m_conversationScroll->verticalScrollBar()->setValue(
                m_conversationScroll->verticalScrollBar()->maximum());
    });
}
