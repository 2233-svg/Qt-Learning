#pragma once

#include <QHash>
#include <QPlainTextEdit>
#include <QStringList>

class QCompleter;
class QStringListModel;

class CodeEditor final : public QPlainTextEdit {
public:
    explicit CodeEditor(QWidget* parent = nullptr);
    void addCompletionNamespace(const QString& name, const QStringList& symbols);
    void setExtraCompletionWords(const QStringList& words);
    void setTraceCompletionsEnabled(bool enabled);

protected:
    void keyPressEvent(QKeyEvent* event) override;
    void mouseMoveEvent(QMouseEvent* event) override;
    void leaveEvent(QEvent* event) override;
    void resizeEvent(QResizeEvent* event) override;

private:
    class LineNumbers;

    [[nodiscard]] int lineNumberWidth() const;
    [[nodiscard]] QString hoverHelp(const QString& word, bool inTraceNamespace,
                                    bool inStandardNamespace, const QString& line,
                                    qsizetype sourcePosition) const;
    void showCompletions(bool explicitRequest);
    void insertCompletion(const QString& completion);
    void updateLineNumbers();
    void paintLineNumbers(QPaintEvent* event);

    LineNumbers* lineNumbers_;
    QCompleter* completer_;
    QStringListModel* completionModel_;
    QHash<QString, QStringList> namespaceCompletions_;
    QStringList extraCompletionWords_;
    bool traceCompletionsEnabled_ = true;
    QString hoveredHelp_;
};
