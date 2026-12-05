#pragma once

#include <QMainWindow>
#include <QSortFilterProxyModel>

class QFileSystemModel;
class QLineEdit;
class QPlainTextEdit;
class QScrollArea;
class QTreeView;
class QVBoxLayout;

class CourseFileFilter final : public QSortFilterProxyModel
{
    Q_OBJECT

public:
    explicit CourseFileFilter(QObject *parent = nullptr);

protected:
    bool filterAcceptsRow(int sourceRow, const QModelIndex &sourceParent) const override;
};

class MainWindow final : public QMainWindow
{
    Q_OBJECT

public:
    explicit MainWindow(const QString &courseRoot = {}, QWidget *parent = nullptr);

private slots:
    void chooseCourseRoot();
    void sendMessage();
    void openSelectedFile(const QModelIndex &index);
    void updateSelectedFile(const QModelIndex &index);
    void openCourseReadme();
    void clearConversation();

private:
    void buildInterface();
    QWidget *buildSidebar();
    QWidget *buildConversationPanel();
    QWidget *buildMaterialsPanel();
    void addWelcomeCard();
    void addMessage(const QString &speaker, const QString &message, bool fromUser);
    void setCourseRoot(const QString &path);
    void scrollConversationToBottom();

    QString m_courseRoot;
    QFileSystemModel *m_fileSystemModel = nullptr;
    CourseFileFilter *m_fileFilter = nullptr;
    QTreeView *m_fileTree = nullptr;
    QLineEdit *m_searchEdit = nullptr;
    QPlainTextEdit *m_composer = nullptr;
    QScrollArea *m_conversationScroll = nullptr;
    QVBoxLayout *m_messageLayout = nullptr;
};
