#pragma once

#include <QPlainTextEdit>

class CodeEditor final : public QPlainTextEdit {
public:
    explicit CodeEditor(QWidget* parent = nullptr);

protected:
    void resizeEvent(QResizeEvent* event) override;

private:
    class LineNumbers;

    [[nodiscard]] int lineNumberWidth() const;
    void updateLineNumbers();
    void paintLineNumbers(QPaintEvent* event);

    LineNumbers* lineNumbers_;
};
