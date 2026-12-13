# 第 04 课：真实课程目录、Model/View 与自绘委托

第二课的右栏是静态绘图。本课把它换成可选择根目录、递归搜索、展开折叠和双击打开的真实目录浏览器。完整文件都在本章中，输入到对应空文件；**绘制仍由我们完成，数据加载和树交互交给 Qt Model/View**。

## 为什么不能给每个文件建一个控件

如果递归目录有几万项，逐项创建 `QLabel` 会一次性构造很多 QObject，还要自行实现树关系、展开、滚动、选择、键盘和虚拟化。`QFileSystemModel` 按需装载目录；`QSortFilterProxyModel` 在不复制数据的情况下过滤；`QTreeView` 只管理可见行；`QStyledItemDelegate` 自绘每一行。每一层只负责一件事。

```text
本地文件系统
  → QFileSystemModel（源索引、路径和目录关系）
  → CourseFilterModel（隐藏 .git、按文件名过滤）
  → QTreeView（展开、滚动、焦点和选择）
  → CourseItemDelegate（自绘图标、文本和状态）
```

`QModelIndex` 只属于它所在的模型。点击后要先 `mapToSource()`，再向源模型取路径；不要把行号当成稳定文件 ID 长期保存。

## 1. 自定义过滤代理

`src/presentation/widgets/materials/course_filter_model.h`：

```cpp
#pragma once

#include <QSortFilterProxyModel>

class QModelIndex;

class CourseFilterModel final : public QSortFilterProxyModel
{
public:
    explicit CourseFilterModel(QObject* parent = nullptr);

protected:
    auto filterAcceptsRow(int sourceRow, const QModelIndex& sourceParent) const -> bool override;
};
```

`src/presentation/widgets/materials/course_filter_model.cpp`：

```cpp
#include "presentation/widgets/materials/course_filter_model.h"

#include <QFileSystemModel>
#include <QModelIndex>
#include <QString>

CourseFilterModel::CourseFilterModel(QObject* parent) : QSortFilterProxyModel(parent)
{
    setRecursiveFilteringEnabled(true);
    setFilterCaseSensitivity(Qt::CaseInsensitive);
    setFilterKeyColumn(0);
    setFilterRole(QFileSystemModel::FileNameRole);
}

auto CourseFilterModel::filterAcceptsRow(int sourceRow, const QModelIndex& sourceParent) const
    -> bool
{
    const auto* fileModel = qobject_cast<const QFileSystemModel*>(sourceModel());
    if (fileModel == nullptr)
    {
        return QSortFilterProxyModel::filterAcceptsRow(sourceRow, sourceParent);
    }

    const QModelIndex sourceIndex = fileModel->index(sourceRow, 0, sourceParent);
    if (!sourceIndex.isValid())
    {
        return false;
    }

    if (fileModel->fileName(sourceIndex) == QStringLiteral(".git"))
    {
        return false;
    }

    return QSortFilterProxyModel::filterAcceptsRow(sourceRow, sourceParent);
}
```

代理模型不拥有文件数据，只决定源模型的一行是否可见。启用递归过滤后，父目录会因子孙命中而保留。这里只隐藏 Git 内部对象目录 `.git`；像 `.github` 这类课程材料仍然显示。

## 2. 自绘树行委托

`src/presentation/widgets/materials/course_item_delegate.h`：

```cpp
#pragma once

#include <QStyledItemDelegate>

class QModelIndex;
class QPainter;
class QRectF;
class QStyleOptionViewItem;

class CourseItemDelegate final : public QStyledItemDelegate
{
public:
    explicit CourseItemDelegate(QObject* parent = nullptr);

    auto paint(QPainter* painter, const QStyleOptionViewItem& option,
               const QModelIndex& index) const -> void override;
    auto sizeHint(const QStyleOptionViewItem& option, const QModelIndex& index) const
        -> QSize override;

private:
    auto drawFileIcon(QPainter& painter, const QRectF& rect, bool isDirectory) const -> void;
};
```

`src/presentation/widgets/materials/course_item_delegate.cpp`：

```cpp
#include "presentation/widgets/materials/course_item_delegate.h"

#include <QFileInfo>
#include <QFileSystemModel>
#include <QPainter>
#include <QPainterPath>
#include <QStyle>
#include <QStyleOptionViewItem>

CourseItemDelegate::CourseItemDelegate(QObject* parent) : QStyledItemDelegate(parent)
{
}

auto CourseItemDelegate::sizeHint(const QStyleOptionViewItem& option,
                                  const QModelIndex& index) const -> QSize
{
    Q_UNUSED(index);
    return QSize(option.rect.width(), 36);
}

auto CourseItemDelegate::drawFileIcon(QPainter& painter, const QRectF& rect, bool isDirectory) const
    -> void
{
    painter.save();
    painter.setRenderHint(QPainter::Antialiasing);
    painter.setPen(QPen(isDirectory ? QColor("#D6F36A") : QColor("#A3ABB4"), 1.5, Qt::SolidLine,
                        Qt::RoundCap, Qt::RoundJoin));
    painter.setBrush(Qt::NoBrush);

    if (isDirectory)
    {
        QPainterPath folder;
        folder.moveTo(rect.left() + 1, rect.top() + 5);
        folder.lineTo(rect.left() + 8, rect.top() + 5);
        folder.lineTo(rect.left() + 11, rect.top() + 8);
        folder.lineTo(rect.right() - 1, rect.top() + 8);
        folder.quadTo(rect.right(), rect.top() + 8, rect.right(), rect.top() + 11);
        folder.lineTo(rect.right() - 2, rect.bottom() - 2);
        folder.quadTo(rect.right() - 2, rect.bottom(), rect.right() - 5, rect.bottom());
        folder.lineTo(rect.left() + 3, rect.bottom());
        folder.quadTo(rect.left(), rect.bottom(), rect.left(), rect.bottom() - 3);
        folder.lineTo(rect.left(), rect.top() + 7);
        folder.quadTo(rect.left(), rect.top() + 5, rect.left() + 1, rect.top() + 5);
        painter.drawPath(folder);
    }
    else
    {
        QPainterPath document;
        document.moveTo(rect.left() + 4, rect.top() + 1);
        document.lineTo(rect.right() - 5, rect.top() + 1);
        document.lineTo(rect.right() - 1, rect.top() + 6);
        document.lineTo(rect.right() - 1, rect.bottom() - 1);
        document.lineTo(rect.left() + 4, rect.bottom() - 1);
        document.closeSubpath();
        painter.drawPath(document);
        painter.drawLine(QPointF(rect.left() + 6, rect.top() + 10),
                         QPointF(rect.right() - 4, rect.top() + 10));
        painter.drawLine(QPointF(rect.left() + 6, rect.top() + 14),
                         QPointF(rect.right() - 4, rect.top() + 14));
    }

    painter.restore();
}

auto CourseItemDelegate::paint(QPainter* painter, const QStyleOptionViewItem& option,
                               const QModelIndex& index) const -> void
{
    QStyleOptionViewItem itemOption(option);
    initStyleOption(&itemOption, index);
    painter->save();
    painter->setRenderHint(QPainter::Antialiasing);

    const QRectF row = QRectF(option.rect).adjusted(2, 1, -2, -1);
    if (itemOption.state.testFlag(QStyle::State_Selected))
    {
        painter->setPen(QPen(QColor("#3B492A"), 1));
        painter->setBrush(QColor("#20271B"));
        painter->drawRoundedRect(row, 8, 8);
    }
    else if (itemOption.state.testFlag(QStyle::State_MouseOver))
    {
        painter->setPen(Qt::NoPen);
        painter->setBrush(QColor("#20252B"));
        painter->drawRoundedRect(row, 8, 8);
    }

    const QString path = index.data(QFileSystemModel::FilePathRole).toString();
    const bool isDirectory = QFileInfo(path).isDir();
    const QRectF iconRect(row.left() + 11, row.top() + 8, 19, 19);
    drawFileIcon(*painter, iconRect, isDirectory);

    const QColor textColor =
        itemOption.state.testFlag(QStyle::State_Selected) ? QColor("#EAF5C9") : QColor("#C7CDD3");
    painter->setPen(textColor);
    painter->setFont(itemOption.font);
    const QRectF textRect(row.left() + 40, row.top(), row.width() - 48, row.height());
    painter->drawText(textRect, Qt::AlignLeft | Qt::AlignVCenter,
                      index.data(Qt::DisplayRole).toString());
    painter->restore();
}
```

Delegate 的 `paint()` 只读取模型数据并画当前可见行；不扫描磁盘、不创建 QWidget，也不修改选中状态。目录展开箭头和树的键盘行为继续由 `QTreeView` 管理。行高集中在 `sizeHint()`，避免绘制与布局使用不同尺寸。

## 3. 课程资料面板

替换 `src/presentation/widgets/materials/materials_panel.h`：

```cpp
#pragma once

#include <QWidget>

class CourseFilterModel;
class CourseItemDelegate;
class QFileSystemModel;
class QLineEdit;
class QModelIndex;
class QTreeView;
class QString;
class PaintedButton;

class MaterialsPanel final : public QWidget
{
    Q_OBJECT

public:
    explicit MaterialsPanel(QWidget* parent = nullptr);
    auto sizeHint() const -> QSize override;
    auto setCourseRoot(const QString& path) -> void;

signals:
    void fileActivated(const QString& path);
    void selectionChanged(const QString& path, bool isDirectory, qint64 size);
    void statusMessage(const QString& message);

private:
    auto chooseCourseRoot() -> void;
    auto handleDoubleClick(const QModelIndex& proxyIndex) -> void;
    auto updateSelection(const QModelIndex& proxyIndex) -> void;

    QFileSystemModel* m_fileModel = nullptr;
    CourseFilterModel* m_filterModel = nullptr;
    CourseItemDelegate* m_delegate = nullptr;
    QLineEdit* m_searchEdit = nullptr;
    QTreeView* m_treeView = nullptr;
    PaintedButton* m_chooseButton = nullptr;
    QString m_rootPath;
};
```

`src/presentation/widgets/materials/materials_panel.cpp`：

```cpp
#include "presentation/widgets/materials/materials_panel.h"

#include "presentation/widgets/controls/painted_button.h"
#include "presentation/widgets/materials/course_filter_model.h"
#include "presentation/widgets/materials/course_item_delegate.h"

#include <QAbstractButton>
#include <QAbstractItemView>
#include <QDir>
#include <QFileDialog>
#include <QFileInfo>
#include <QFileSystemModel>
#include <QHBoxLayout>
#include <QItemSelectionModel>
#include <QLabel>
#include <QLineEdit>
#include <QScrollBar>
#include <QTreeView>
#include <QVBoxLayout>

MaterialsPanel::MaterialsPanel(QWidget* parent)
    : QWidget(parent), m_fileModel(new QFileSystemModel(this)),
      m_filterModel(new CourseFilterModel(this)), m_delegate(new CourseItemDelegate(this))
{
    setMinimumWidth(300);
    setMaximumWidth(420);
    setObjectName(QStringLiteral("MaterialsPanel"));
    setAccessibleName(tr("课程资料面板"));
    setStyleSheet("QWidget#MaterialsPanel { background:#14171B; color:#F0F2F4; }");

    auto* const layout = new QVBoxLayout(this);
    layout->setContentsMargins(18, 20, 18, 16);
    layout->setSpacing(10);

    auto* const heading = new QLabel(tr("课程资料"), this);
    heading->setStyleSheet("font-size:16px; font-weight:600; background:transparent;");
    auto* const subtitle = new QLabel(tr("本地学习路线与参考文件"), this);
    subtitle->setStyleSheet("color:#737C86; background:transparent; font-size:11px;");
    layout->addWidget(heading);
    layout->addWidget(subtitle);

    m_chooseButton = new PaintedButton(tr("选择课程目录…"), PaintedButton::Tone::Neutral, this);
    connect(m_chooseButton, &QAbstractButton::clicked, this, &MaterialsPanel::chooseCourseRoot);
    layout->addWidget(m_chooseButton);

    auto* const rootLabel = new QLabel(tr("尚未选择目录"), this);
    rootLabel->setObjectName(QStringLiteral("CourseRootLabel"));
    rootLabel->setWordWrap(true);
    rootLabel->setTextInteractionFlags(Qt::TextSelectableByMouse);
    rootLabel->setStyleSheet("color:#8C959E; background:transparent; font-size:10px;");
    layout->addWidget(rootLabel);

    m_searchEdit = new QLineEdit(this);
    m_searchEdit->setPlaceholderText(tr("搜索课程和文件名"));
    m_searchEdit->setClearButtonEnabled(true);
    m_searchEdit->setStyleSheet(
        "QLineEdit { color:#E5E9ED; background:#191D22; border:1px solid #303740; "
        "border-radius:9px; padding:9px 10px; selection-background-color:#52652D; }"
        "QLineEdit:focus { border-color:#829B43; }");
    layout->addWidget(m_searchEdit);

    m_treeView = new QTreeView(this);
    m_treeView->setAccessibleName(tr("课程文件树"));
    m_treeView->setModel(m_filterModel);
    m_treeView->setItemDelegate(m_delegate);
    m_treeView->setHeaderHidden(true);
    m_treeView->setAnimated(true);
    m_treeView->setMouseTracking(true);
    m_treeView->setUniformRowHeights(true);
    m_treeView->setIndentation(15);
    m_treeView->setEditTriggers(QAbstractItemView::NoEditTriggers);
    m_treeView->setHorizontalScrollBarPolicy(Qt::ScrollBarAsNeeded);
    m_treeView->setStyleSheet(
        "QTreeView { color:#C7CDD3; background:transparent; border:0; outline:0; }"
        "QTreeView::item { border:0; padding:0; }"
        "QTreeView::branch { background:transparent; }");
    layout->addWidget(m_treeView, 1);

    auto* const hint = new QLabel(tr("双击文件可由系统默认程序打开。资料目录只读浏览。"), this);
    hint->setWordWrap(true);
    hint->setStyleSheet("color:#737C86; background:transparent; font-size:10px;");
    layout->addWidget(hint);

    m_fileModel->setReadOnly(true);
    m_fileModel->setFilter(QDir::AllEntries | QDir::NoDotAndDotDot | QDir::Hidden | QDir::System);
    m_filterModel->setSourceModel(m_fileModel);

    connect(m_searchEdit, &QLineEdit::textChanged, this,
            [this](const QString& text)
            {
                m_filterModel->setFilterFixedString(text.trimmed());
            });
    connect(m_treeView, &QTreeView::doubleClicked, this, &MaterialsPanel::handleDoubleClick);
    connect(m_treeView->selectionModel(), &QItemSelectionModel::currentChanged, this,
            [this](const QModelIndex& current, const QModelIndex&)
            {
                updateSelection(current);
            });
}

auto MaterialsPanel::sizeHint() const -> QSize
{
    return QSize(356, 760);
}

auto MaterialsPanel::setCourseRoot(const QString& path) -> void
{
    const QString cleanedPath = path.trimmed();
    if (cleanedPath.isEmpty())
    {
        return;
    }

    const QDir directory(cleanedPath);
    if (!directory.exists())
    {
        emit statusMessage(tr("目录不存在，请重新选择。"));
        return;
    }

    m_rootPath = directory.absolutePath();
    m_fileModel->setRootPath(m_rootPath);
    const QModelIndex sourceRoot = m_fileModel->index(m_rootPath);
    const QModelIndex proxyRoot = m_filterModel->mapFromSource(sourceRoot);
    m_treeView->setRootIndex(proxyRoot);

    auto* rootLabel = findChild<QLabel*>(QStringLiteral("CourseRootLabel"));
    if (rootLabel != nullptr)
    {
        rootLabel->setText(QDir::toNativeSeparators(m_rootPath));
        rootLabel->setToolTip(m_rootPath);
    }
    emit statusMessage(tr("已加载课程目录；资料以只读方式浏览。"));
}

auto MaterialsPanel::chooseCourseRoot() -> void
{
    const QString startDirectory = m_rootPath.isEmpty() ? QDir::homePath() : m_rootPath;
    const QString path =
        QFileDialog::getExistingDirectory(this, tr("选择课程资料目录"), startDirectory);
    if (!path.isEmpty())
    {
        setCourseRoot(path);
    }
}

auto MaterialsPanel::handleDoubleClick(const QModelIndex& proxyIndex) -> void
{
    if (!proxyIndex.isValid())
    {
        return;
    }

    const QModelIndex sourceIndex = m_filterModel->mapToSource(proxyIndex);
    const QString path = m_fileModel->filePath(sourceIndex);
    if (!QFileInfo(path).isDir())
    {
        emit fileActivated(path);
    }
}

auto MaterialsPanel::updateSelection(const QModelIndex& proxyIndex) -> void
{
    if (!proxyIndex.isValid())
    {
        return;
    }

    const QModelIndex sourceIndex = m_filterModel->mapToSource(proxyIndex);
    const QFileInfo info(m_fileModel->filePath(sourceIndex));
    emit selectionChanged(info.absoluteFilePath(), info.isDir(), info.isDir() ? 0 : info.size());
}
```

注意 `QFileSystemModel` 是 `MaterialsPanel` 的子对象，窗口销毁时模型也会销毁。`setReadOnly(true)` 和禁用 tree edit trigger 避免误改课程材料。目录读取由 Qt 模型异步完成；绘制委托不会自行遍历目录。

## 4. 完整更新：窗口组合与系统打开

`src/presentation/shell/main_window.h` 沿用第三课完整版本。将 `src/presentation/shell/main_window.cpp` 替换为下面的完整文件。窗口只负责把面板信号映射成状态提示或系统打开请求；目录扫描和绘制都不进入窗口类。

```cpp
#include "presentation/shell/main_window.h"

#include "presentation/widgets/composer/composer_widget.h"
#include "presentation/widgets/conversation/message_bubble.h"
#include "presentation/widgets/materials/materials_panel.h"
#include "presentation/widgets/navigation/sidebar_widget.h"

#include <QDesktopServices>
#include <QDir>
#include <QFrame>
#include <QHBoxLayout>
#include <QLabel>
#include <QLayoutItem>
#include <QScrollArea>
#include <QScrollBar>
#include <QSplitter>
#include <QStatusBar>
#include <QString>
#include <QTimer>
#include <QUrl>
#include <QVBoxLayout>
#include <QWidget>

MainWindow::MainWindow(QWidget* parent) : QMainWindow{parent}
{
    setWindowTitle(tr("Qt Learning Studio"));
    setMinimumSize(1100, 700);
    resize(1440, 900);

    auto* const splitter = new QSplitter(Qt::Horizontal, this);
    splitter->setChildrenCollapsible(false);
    splitter->setHandleWidth(1);

    auto* const sidebar = new SidebarWidget(splitter);
    auto* conversationPage = buildConversationPage();
    auto* const materials = new MaterialsPanel(splitter);

    splitter->addWidget(sidebar);
    splitter->addWidget(conversationPage);
    splitter->addWidget(materials);
    splitter->setStretchFactor(0, 0);
    splitter->setStretchFactor(1, 1);
    splitter->setStretchFactor(2, 0);
    splitter->setSizes({236, 848, 356});
    setCentralWidget(splitter);

    connect(sidebar, &SidebarWidget::newConversationRequested, this,
            &MainWindow::clearConversation);
    connect(sidebar, &SidebarWidget::navigationRequested, this,
            [this](SidebarWidget::Destination destination)
            {
                switch (destination)
                {
                case SidebarWidget::Destination::Chat:
                    statusBar()->showMessage(tr("当前是学习对话工作区。"), 3000);
                    break;
                case SidebarWidget::Destination::Courses:
                    statusBar()->showMessage(tr("当前正在浏览课程资料。"), 3000);
                    break;
                case SidebarWidget::Destination::Progress:
                    statusBar()->showMessage(tr("学习进度存储将在第 11 课实现。"), 4000);
                    break;
                }
            });

    connect(materials, &MaterialsPanel::statusMessage, this,
            [this](const QString& message)
            {
                statusBar()->showMessage(message, 5000);
            });
    connect(materials, &MaterialsPanel::fileActivated, this,
            [this](const QString& path)
            {
                if (!QDesktopServices::openUrl(QUrl::fromLocalFile(path)))
                {
                    statusBar()->showMessage(tr("系统没有可用于打开此文件的程序。"), 5000);
                }
            });
    connect(materials, &MaterialsPanel::selectionChanged, this,
            [this](const QString& path, bool isDirectory, qint64 size)
            {
                const QString kind = isDirectory ? tr("文件夹") : tr("文件");
                statusBar()->showMessage(
                    tr("%1 · %2 · %3 字节").arg(kind, QDir::toNativeSeparators(path)).arg(size),
                    6000);
            });

    appendMessage(tr("学习助手"), tr("欢迎回来。当前是离线课程原型，还没有连接模型服务。"), false);
}

auto MainWindow::buildConversationPage() -> QWidget*
{
    auto* const page = new QWidget;
    page->setObjectName(QStringLiteral("ConversationPage"));
    page->setStyleSheet(
        "QWidget#ConversationPage { background:#0D0F12; color:#F0F2F4; "
        "font-family:'Segoe UI','Microsoft YaHei UI',sans-serif; font-size:13px; }"
        "QScrollArea { border:0; background:transparent; }"
        "QScrollArea QWidget#qt_scrollarea_viewport { background:transparent; }"
        "QScrollBar:vertical { width:8px; background:transparent; margin:2px; }"
        "QScrollBar::handle:vertical { background:#343B43; border-radius:4px; min-height:24px; }"
        "QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical { height:0; }");

    auto* const pageLayout = new QVBoxLayout(page);
    pageLayout->setContentsMargins(28, 20, 28, 20);
    pageLayout->setSpacing(16);

    auto* const header = new QWidget(page);
    header->setStyleSheet("background:transparent;");
    auto* const headerLayout = new QHBoxLayout(header);
    headerLayout->setContentsMargins(0, 0, 0, 0);
    auto* const title = new QLabel(tr("学习对话"), header);
    title->setStyleSheet("font-size:18px; font-weight:600; color:#F0F2F4;");
    auto* const mode = new QLabel(tr("●  本地练习模式"), header);
    mode->setStyleSheet("color:#A3ABB4; background:transparent;");
    headerLayout->addWidget(title);
    headerLayout->addStretch();
    headerLayout->addWidget(mode);
    pageLayout->addWidget(header);

    m_messageScroll = new QScrollArea(page);
    m_messageScroll->setWidgetResizable(true);
    m_messageScroll->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    m_messageScroll->setFrameShape(QFrame::NoFrame);
    auto* const messagePage = new QWidget;
    messagePage->setStyleSheet("background:transparent;");
    m_messageLayout = new QVBoxLayout(messagePage);
    m_messageLayout->setContentsMargins(4, 20, 4, 20);
    m_messageLayout->setSpacing(16);
    m_messageLayout->addStretch(1);
    m_messageScroll->setWidget(messagePage);
    pageLayout->addWidget(m_messageScroll, 1);

    auto* const composer = new ComposerWidget(page);
    connect(composer, &ComposerWidget::sendRequested, this,
            [this](const QString& text)
            {
                appendMessage(tr("你"), text, true);
                appendMessage(tr("学习助手（离线原型）"),
                              tr("消息已显示在本地对话中。这一课没有模型 "
                                 "API；后续会通过应用层和异步网络接入你配置的服务。"),
                              false);
            });
    pageLayout->addWidget(composer);
    return page;
}

auto MainWindow::appendMessage(const QString& author, const QString& text, bool fromUser) -> void
{
    auto* const message =
        new MessageBubble(author, text, fromUser, m_messageLayout->parentWidget());
    const Qt::Alignment alignment = fromUser ? Qt::AlignRight : Qt::AlignLeft;
    m_messageLayout->insertWidget(m_messageLayout->count() - 1, message, 0, alignment);
    scrollToBottom();
}

auto MainWindow::clearConversation() -> void
{
    while (m_messageLayout->count() > 0)
    {
        QLayoutItem* item = m_messageLayout->takeAt(0);
        if (QWidget* widget = item->widget())
        {
            widget->deleteLater();
        }
        delete item;
    }

    m_messageLayout->addStretch(1);
    appendMessage(tr("学习助手"), tr("新的练习对话已创建。当前消息只保存在窗口中。"), false);
    statusBar()->showMessage(tr("已开始新的本地练习对话。"), 3000);
}

auto MainWindow::scrollToBottom() -> void
{
    QTimer::singleShot(0, this,
                       [this]
                       {
                           if (m_messageScroll != nullptr)
                           {
                               QScrollBar* bar = m_messageScroll->verticalScrollBar();
                               bar->setValue(bar->maximum());
                           }
                       });
}
```

## 5. 完整更新：CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.21)

project(QtLearningStudio
    VERSION 0.1.0
    DESCRIPTION "A from-scratch Qt Widgets learning project"
    LANGUAGES CXX
)

include("${CMAKE_CURRENT_LIST_DIR}/../common/Utf8.cmake")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

if(MSVC)
    add_compile_options(/utf-8 /W4)
endif()

find_package(Qt6 6.5 REQUIRED COMPONENTS Widgets)

add_executable(qt_learning_studio WIN32
    src/app/main.cpp
    src/presentation/shell/main_window.cpp
    src/presentation/shell/main_window.h
    src/presentation/widgets/controls/painted_button.cpp
    src/presentation/widgets/controls/painted_button.h
    src/presentation/widgets/navigation/sidebar_widget.cpp
    src/presentation/widgets/navigation/sidebar_widget.h
    src/presentation/widgets/conversation/message_bubble.cpp
    src/presentation/widgets/conversation/message_bubble.h
    src/presentation/widgets/composer/composer_widget.cpp
    src/presentation/widgets/composer/composer_widget.h
    src/presentation/widgets/materials/course_filter_model.cpp
    src/presentation/widgets/materials/course_filter_model.h
    src/presentation/widgets/materials/course_item_delegate.cpp
    src/presentation/widgets/materials/course_item_delegate.h
    src/presentation/widgets/materials/materials_panel.cpp
    src/presentation/widgets/materials/materials_panel.h
)

target_include_directories(qt_learning_studio PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/src"
)

target_link_libraries(qt_learning_studio PRIVATE Qt6::Widgets)
```

`QFileSystemModel` 和 `QTreeView` 都由 Qt Widgets 提供。模型與 delegate 沒有自訂 signal，這兩個類不需要 `Q_OBJECT`；`MaterialsPanel` 有 signals，所以 AUTOMOC 會處理它的 header。

## 6. 构建、运行与验收

```powershell
cmake --preset qt-mingw-debug -S .\13-qt-learning-studio
cmake --build --preset qt-mingw-debug
```

- 选择仓库根目录后能递归浏览课程文件，隐藏 `.git` 内部目录但保留 `.github`。
- 搜索 `README`、`thread`、`valid.csv`、`Day1`，大小写不同仍能找到匹配项及其父目录。
- 上下键、展开/折叠、选择和滚动由 `QTreeView` 正常提供。
- 双击文件用系统默认程序打开；不会复制、修改或删除原资料。
- 选择目录时显示完整路径，选择文件时状态栏显示字节数。
- 能解释 `mapToSource()` 为什么必要，以及为什么 delegate 不应访问磁盘。

如果搜索后目录结构看起来消失，检查 proxy 是否启用了递归过滤；如果点击后路径错误，先确认取路径前做了 `mapToSource()`。
