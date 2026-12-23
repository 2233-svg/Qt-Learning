#include "code_editor.hpp"

#include <QFont>
#include <QPainter>
#include <QPaintEvent>
#include <QRegularExpression>
#include <QSyntaxHighlighter>
#include <QTextBlock>

namespace {
class CppHighlighter final : public QSyntaxHighlighter {
public:
    explicit CppHighlighter(QTextDocument* document) : QSyntaxHighlighter(document) {}

protected:
    void highlightBlock(const QString& text) override
    {
        static const QRegularExpression tokens(QStringLiteral(
            R"cpp((?<comment>//[^\n]*|/\*)|(?<string>"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')|)cpp"
            R"cpp((?<directive>^\s*#\s*\w+)|(?<number>\b(?:0[xX][0-9A-Fa-f']+|[0-9][0-9']*(?:\.[0-9']+)?)(?:[uUlLfF]*)\b)|)cpp"
            R"cpp((?<type>\b(?:auto|bool|char|double|float|int|long|short|signed|unsigned|void|wchar_t|size_t)\b)|)cpp"
            R"cpp((?<keyword>\b(?:alignas|alignof|break|case|catch|class|co_await|co_return|co_yield|concept|const|consteval|constexpr|constinit|continue|decltype|default|delete|do|else|enum|explicit|export|false|for|friend|if|import|inline|module|mutable|namespace|new|noexcept|nullptr|operator|override|private|protected|public|requires|return|static|static_assert|static_cast|struct|switch|template|this|throw|true|try|typedef|typename|union|using|virtual|volatile|while)\b)|)cpp"
            R"cpp((?<call>\b[A-Za-z_]\w*(?=\s*\()))cpp"));
        static const QColor commentColor("#6a9955");
        setCurrentBlockState(0);

        qsizetype position = 0;
        if (previousBlockState() == 1 && !highlightComment(text, 0, 0, position, commentColor))
            return;

        while (position < text.size()) {
            const auto token = tokens.match(text, position);
            if (!token.hasMatch())
                break;

            const qsizetype start = token.capturedStart();
            position = token.capturedEnd();
            if (token.capturedView(1) == u"/*") {
                if (!highlightComment(text, start, position, position, commentColor))
                    break;
                continue;
            }

            const QColor colors[] = {commentColor, QColor("#ce9178"), QColor("#c586c0"),
                                     QColor("#b5cea8"), QColor("#569cd6"),
                                     QColor("#569cd6"), QColor("#dcdcaa")};
            setFormat(static_cast<int>(start), static_cast<int>(token.capturedLength()),
                      colors[token.lastCapturedIndex() - 1]);
        }
    }

private:
    bool highlightComment(const QString& text, qsizetype start, qsizetype searchFrom,
                          qsizetype& end, const QColor& color)
    {
        const qsizetype close = text.indexOf(QStringLiteral("*/"), searchFrom);
        end = close < 0 ? text.size() : close + 2;
        setFormat(static_cast<int>(start), static_cast<int>(end - start), color);
        if (close < 0)
            setCurrentBlockState(1);
        return close >= 0;
    }
};
}

class CodeEditor::LineNumbers final : public QWidget {
public:
    explicit LineNumbers(CodeEditor* editor) : QWidget(editor), editor_(editor) {}

protected:
    void paintEvent(QPaintEvent* event) override { editor_->paintLineNumbers(event); }

private:
    CodeEditor* editor_;
};

CodeEditor::CodeEditor(QWidget* parent)
    : QPlainTextEdit(parent), lineNumbers_(new LineNumbers(this))
{
    QFont codeFont;
    codeFont.setFamilies({QStringLiteral("Cascadia Mono"), QStringLiteral("Consolas"),
                          QStringLiteral("monospace")});
    codeFont.setStyleHint(QFont::Monospace);
    codeFont.setPointSize(11);
    setFont(codeFont);
    setTabStopDistance(fontMetrics().horizontalAdvance(QLatin1Char(' ')) * 4);
    setLineWrapMode(QPlainTextEdit::NoWrap);
    setObjectName(QStringLiteral("codeEditor"));
    new CppHighlighter(document());

    connect(this, &QPlainTextEdit::blockCountChanged, this, &CodeEditor::updateLineNumbers);
    connect(this, &QPlainTextEdit::updateRequest, this, [this](const QRect& rect, int dy) {
        if (dy)
            lineNumbers_->scroll(0, dy);
        else
            lineNumbers_->update(0, rect.y(), lineNumbers_->width(), rect.height());
    });
    connect(this, &QPlainTextEdit::cursorPositionChanged, lineNumbers_,
            [this] { lineNumbers_->update(); });
    updateLineNumbers();
}

void CodeEditor::resizeEvent(QResizeEvent* event)
{
    QPlainTextEdit::resizeEvent(event);
    updateLineNumbers();
}

int CodeEditor::lineNumberWidth() const
{
    const int digits = qMax(2, static_cast<int>(QString::number(blockCount()).size()));
    return 20 + fontMetrics().horizontalAdvance(QLatin1Char('9')) * digits;
}

void CodeEditor::updateLineNumbers()
{
    const int width = lineNumberWidth();
    setViewportMargins(width, 0, 0, 0);
    const QRect area = contentsRect();
    lineNumbers_->setGeometry(area.x(), area.y(), width, area.height());
}

void CodeEditor::paintLineNumbers(QPaintEvent* event)
{
    QPainter painter(lineNumbers_);
    painter.fillRect(event->rect(), QColor("#1e1e1e"));
    painter.setFont(font());
    const int width = lineNumbers_->width();
    painter.setPen(QColor("#303033"));
    painter.drawLine(width - 1, event->rect().top(), width - 1, event->rect().bottom());

    const int activeBlock = textCursor().blockNumber();
    for (QTextBlock block = firstVisibleBlock(); block.isValid(); block = block.next()) {
        const auto top = qRound(blockBoundingGeometry(block).translated(contentOffset()).top());
        if (top > event->rect().bottom())
            break;
        const auto bottom = top + qRound(blockBoundingRect(block).height());
        if (!block.isVisible() || bottom < event->rect().top())
            continue;

        const bool active = block.blockNumber() == activeBlock && hasFocus();
        if (active)
            painter.fillRect(0, top, 2, bottom - top, QColor("#a78bfa"));
        painter.setPen(active ? QColor("#e0e0e5") : QColor("#85858e"));
        painter.drawText(0, top, width - 9, bottom - top, Qt::AlignRight | Qt::AlignVCenter,
                         QString::number(block.blockNumber() + 1));
    }
}
