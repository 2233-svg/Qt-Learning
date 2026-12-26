#pragma once
#include "ranker.h"
#include <QWidget>
#include <memory>
class QLineEdit;
class QListWidget;
class QTextEdit;
class QLabel;
namespace vault {
class SqliteStore;
class MainWindow final : public QWidget {
public:
    explicit MainWindow(QWidget* parent = nullptr);
    explicit MainWindow(const QString& databasePath, QWidget* parent = nullptr);
    ~MainWindow();
    void importFolder(const QString& root);
    void search();
    void exportContextTo(const QString& path);
private:
    void chooseAndImport();
    void showSelected();
    void exportContext();
    void setStatus(const QString& text);
    std::unique_ptr<SqliteStore> m_store;
    QVector<Document> m_documents;
    QVector<SearchResult> m_results;
    QLineEdit* m_query = nullptr;
    QListWidget* m_resultList = nullptr;
    QTextEdit* m_preview = nullptr;
    QLabel* m_status = nullptr;
};
}
