#include "code_editor.hpp"

#include <QAbstractItemView>
#include <QCompleter>
#include <QFont>
#include <QHash>
#include <QKeyEvent>
#include <QList>
#include <QMouseEvent>
#include <QPainter>
#include <QPaintEvent>
#include <QRegularExpression>
#include <QScrollBar>
#include <QStringList>
#include <QStringListModel>
#include <QSyntaxHighlighter>
#include <QToolTip>
#include <QTextBlock>

#include <algorithm>

namespace {
struct MemberField {
    QString type;
    QString name;
};

qsizetype matchingBrace(const QString& source, qsizetype openingBrace)
{
    enum class State { Code, LineComment, BlockComment, String, Character };

    State state = State::Code;
    qsizetype depth = 0;
    for (qsizetype index = openingBrace; index < source.size(); ++index) {
        const QChar character = source.at(index);
        const QChar next = index + 1 < source.size() ? source.at(index + 1) : QChar{};
        if (state == State::LineComment) {
            if (character == QLatin1Char('\n'))
                state = State::Code;
            continue;
        }
        if (state == State::BlockComment) {
            if (character == QLatin1Char('*') && next == QLatin1Char('/')) {
                state = State::Code;
                ++index;
            }
            continue;
        }
        if (state == State::String || state == State::Character) {
            if (character == QLatin1Char('\\')) {
                ++index;
            } else if ((state == State::String && character == QLatin1Char('"'))
                       || (state == State::Character && character == QLatin1Char('\''))) {
                state = State::Code;
            }
            continue;
        }

        if (character == QLatin1Char('/') && next == QLatin1Char('/')) {
            state = State::LineComment;
            ++index;
        } else if (character == QLatin1Char('/') && next == QLatin1Char('*')) {
            state = State::BlockComment;
            ++index;
        } else if (character == QLatin1Char('"')) {
            state = State::String;
        } else if (character == QLatin1Char('\'')) {
            state = State::Character;
        } else if (character == QLatin1Char('{')) {
            ++depth;
        } else if (character == QLatin1Char('}') && --depth == 0) {
            return index;
        }
    }
    return -1;
}

const QRegularExpression& memberDeclarationPattern()
{
    static const QRegularExpression pattern(QStringLiteral(
        R"(^\s*(?<type>(?:const\s+|volatile\s+)?[A-Za-z_]\w*(?:(?:\s+|::)[A-Za-z_]\w*)*(?:\s*<[^;{}]+>)?(?:\s*[*&]+)?)(?:\s+|(?<=[*&]))(?<name>[A-Za-z_]\w*)\s*(?:\[[^\]]*\])?\s*(?:=.*)?$)"));
    return pattern;
}

const QRegularExpression& accessLabelPattern()
{
    static const QRegularExpression pattern(QStringLiteral(R"(^\s*(public|protected|private)\s*:\s*)"));
    return pattern;
}

QStringList topLevelStatements(const QString& body)
{
    enum class State { Code, LineComment, BlockComment, String, Character };

    QStringList statements;
    State state = State::Code;
    qsizetype statementStart = 0;
    qsizetype initializerStart = -1;
    qsizetype depth = 0;
    for (qsizetype index = 0; index < body.size(); ++index) {
        const QChar character = body.at(index);
        const QChar next = index + 1 < body.size() ? body.at(index + 1) : QChar{};
        if (state == State::LineComment) {
            if (character == QLatin1Char('\n'))
                state = State::Code;
            continue;
        }
        if (state == State::BlockComment) {
            if (character == QLatin1Char('*') && next == QLatin1Char('/')) {
                state = State::Code;
                ++index;
            }
            continue;
        }
        if (state == State::String || state == State::Character) {
            if (character == QLatin1Char('\\')) {
                ++index;
            } else if ((state == State::String && character == QLatin1Char('"'))
                       || (state == State::Character && character == QLatin1Char('\''))) {
                state = State::Code;
            }
            continue;
        }

        if (character == QLatin1Char('/') && next == QLatin1Char('/')) {
            state = State::LineComment;
            ++index;
        } else if (character == QLatin1Char('/') && next == QLatin1Char('*')) {
            state = State::BlockComment;
            ++index;
        } else if (character == QLatin1Char('"')) {
            state = State::String;
        } else if (character == QLatin1Char('\'')) {
            state = State::Character;
        } else if (character == QLatin1Char('{')) {
            if (depth == 0 && initializerStart < 0) {
                const QString header = body.mid(statementStart, index - statementStart);
                const QString prefix = QString(header).remove(accessLabelPattern());
                if (memberDeclarationPattern().match(prefix).hasMatch())
                    initializerStart = index;
                else {
                    statements.append(header.trimmed());
                    statementStart = index + 1;
                }
            }
            ++depth;
        } else if (character == QLatin1Char('}')) {
            if (depth > 0 && --depth == 0 && initializerStart < 0)
                statementStart = index + 1;
        } else if (character == QLatin1Char(';') && depth == 0) {
            const auto statementEnd = initializerStart < 0 ? index : initializerStart;
            statements.append(body.mid(statementStart, statementEnd - statementStart).trimmed());
            statementStart = index + 1;
            initializerStart = -1;
        }
    }
    return statements;
}

QList<MemberField> fieldsForBody(const QString& body)
{
    QList<MemberField> fields;
    for (const QString& statement : topLevelStatements(body)) {
        const auto match = memberDeclarationPattern().match(
            QString(statement).remove(accessLabelPattern()));
        if (match.hasMatch()) {
            fields.append({match.captured(QStringLiteral("type")).simplified(),
                           match.captured(QStringLiteral("name"))});
        }
    }
    return fields;
}

QString fieldExplanation(const MemberField& field)
{
    if (field.name == QStringLiteral("next")) {
        if (field.type.contains(QStringLiteral("unique_ptr")))
            return QStringLiteral("独占拥有下一个节点，尾节点没有后继时为空。");
        if (field.type.contains(QLatin1Char('*')))
            return QStringLiteral("保存下一个节点的地址，尾节点通常指向 nullptr。");
        return QStringLiteral("记录下一个节点的位置或连接关系。");
    }
    if (field.name == QStringLiteral("left") || field.name == QStringLiteral("right")) {
        const QString side = field.name == QStringLiteral("left")
            ? QStringLiteral("左") : QStringLiteral("右");
        if (field.type.contains(QStringLiteral("unique_ptr")))
            return QStringLiteral("独占拥有%1子节点，空指针表示这一侧没有孩子。").arg(side);
        if (field.type.contains(QLatin1Char('*')))
            return QStringLiteral("保存%1子节点的地址，空指针表示这一侧没有孩子。").arg(side);
        if (field.type == QStringLiteral("int"))
            return QStringLiteral("保存%1子节点在节点数组中的下标，-1 表示没有孩子。").arg(side);
        return QStringLiteral("指向或标记%1子节点。").arg(side);
    }
    if (field.name == QStringLiteral("parent"))
        return QStringLiteral("指向或标记父节点。");
    if (field.name == QStringLiteral("height"))
        return QStringLiteral("记录以当前节点为根的子树高度。");
    if (field.name == QStringLiteral("value") || field.name == QStringLiteral("data"))
        return QStringLiteral("保存这个节点或对象承载的实际数据。");
    if (field.name.startsWith(QStringLiteral("head")))
        return QStringLiteral("记录环形队列队头槽位的下标。");
    if (field.name.startsWith(QStringLiteral("size")))
        return QStringLiteral("记录当前容器里已有的元素数量。");
    if (field.name.startsWith(QStringLiteral("slots")))
        return QStringLiteral("保存环形队列的槽位；optional 有值表示该槽位已占用。");
    if (field.type.contains(QStringLiteral("unique_ptr")))
        return QStringLiteral("独占拥有对象，离开作用域时会自动释放对象。");
    if (field.type.contains(QLatin1Char('*')))
        return QStringLiteral("裸指针，保存另一个对象的地址，也可以为空。");
    if (field.type.contains(QLatin1Char('&')))
        return QStringLiteral("引用另一个对象，本身不拥有该对象。");
    if (field.name == QStringLiteral("key"))
        return QStringLiteral("保存用于排序、比较或查找的键值。");
    if (field.name == QStringLiteral("label"))
        return QStringLiteral("保存用于显示或区分记录的文字。");
    return QStringLiteral("保存这个数据结构的一项状态或数据。");
}

QString structureHelp(const QString& source, const QString& typeName)
{
    const QRegularExpression declarationPattern(
        QStringLiteral("\\b(?<kind>struct|class)\\s+%1\\b[^;{]*\\{")
            .arg(QRegularExpression::escape(typeName)));
    const auto match = declarationPattern.match(source);
    if (!match.hasMatch())
        return {};

    const qsizetype openingBrace = match.capturedEnd() - 1;
    const qsizetype closingBrace = matchingBrace(source, openingBrace);
    if (closingBrace < 0)
        return {};

    const QList<MemberField> fields = fieldsForBody(
        source.mid(openingBrace + 1, closingBrace - openingBrace - 1));
    if (fields.isEmpty())
        return {};

    QString help = QStringLiteral("<b>%1 %2</b><br>成员组成").arg(
        match.captured(QStringLiteral("kind")), typeName.toHtmlEscaped());
    for (const MemberField& field : fields) {
        help += QStringLiteral("<br><code>%1 %2</code> · %3")
                    .arg(field.type.toHtmlEscaped(), field.name.toHtmlEscaped(),
                         fieldExplanation(field));
    }
    return help;
}

QString memberHelp(const QString& source, const QString& memberName, qsizetype sourcePosition)
{
    static const QRegularExpression typePattern(
        QStringLiteral("\\b(?:struct|class)\\s+(?<name>[A-Za-z_]\\w*)\\b[^;{]*\\{"));
    auto declarations = typePattern.globalMatch(source);
    QString fallback;
    while (declarations.hasNext()) {
        const auto declaration = declarations.next();
        const qsizetype openingBrace = declaration.capturedEnd() - 1;
        const qsizetype closingBrace = matchingBrace(source, openingBrace);
        if (closingBrace < 0)
            continue;

        const QString body = source.mid(openingBrace + 1, closingBrace - openingBrace - 1);
        for (const MemberField& field : fieldsForBody(body)) {
            if (field.name == memberName) {
                const QString typeName = declaration.captured(QStringLiteral("name"));
                const QString help = QStringLiteral("<b>%1::%2</b><br><code>%3</code><br>%4")
                    .arg(typeName.toHtmlEscaped(), field.name.toHtmlEscaped(),
                         field.type.toHtmlEscaped(), fieldExplanation(field));
                if (sourcePosition > openingBrace && sourcePosition < closingBrace)
                    return help;
                if (fallback.isEmpty())
                    fallback = help;
            }
        }
    }
    return fallback;
}

bool isIdentifierCharacter(QChar character)
{
    return character.isLetterOrNumber() || character == QLatin1Char('_');
}

int identifierStart(const QString& line, int end)
{
    while (end > 0 && isIdentifierCharacter(line.at(end - 1)))
        --end;
    return end;
}

QString sourceForCompletion(QString source, int caret)
{
    // Keep character offsets so declarations can be looked up before the caret.
    static const QRegularExpression nonCode(QStringLiteral(
        R"cpp(//[^\n]*|/\*[\s\S]*?(?:\*/|\z)|"(?:\\.|[^"\\\n])*(?:"|(?=\n|\z))|(?<!\d)'(?:\\.|[^'\\\n])*(?:'|(?=\n|\z)))cpp"));
    auto tokens = nonCode.globalMatch(source);
    while (tokens.hasNext()) {
        const auto match = tokens.next();
        const auto start = match.capturedStart();
        const auto end = match.capturedEnd();
        if (caret > start && caret <= end)
            return {};
        for (qsizetype index = start; index < end; ++index) {
            if (source.at(index) != QLatin1Char('\n'))
                source[index] = QLatin1Char(' ');
        }
    }
    return source;
}

QString firstTemplateArgument(const QString& type)
{
    const auto start = type.indexOf(QLatin1Char('<'));
    if (start < 0)
        return {};

    int nested = 0;
    for (auto index = start + 1; index < type.size(); ++index) {
        const auto character = type.at(index);
        if (nested == 0 && (character == QLatin1Char(',') || character == QLatin1Char('>')))
            return type.mid(start + 1, index - start - 1).trimmed();
        if (character == QLatin1Char('<'))
            ++nested;
        else if (character == QLatin1Char('>'))
            --nested;
    }
    return {};
}

QString declaredType(const QString& precedingCode, const QString& name, bool resolveAuto = true)
{
    const QRegularExpression declaration(QStringLiteral(
        R"cpp(\b(?!return\b|co_return\b|throw\b|else\b|delete\b)(?<type>[A-Za-z_]\w*(?:::\w+)*(?:\s*<[^;\n{}=]+?>)?)\s*[*&]*\s*\b%1\b(?=\s*[\[\];=({,):]))cpp")
        .arg(QRegularExpression::escape(name)));
    auto matches = declaration.globalMatch(precedingCode);
    QRegularExpressionMatch last;
    while (matches.hasNext())
        last = matches.next();

    QString type = last.captured(QStringLiteral("type")).simplified();
    if (type != QStringLiteral("auto") || !resolveAuto)
        return type;

    // A common teaching pattern is: const auto& node = nodes[index];
    static const QRegularExpression initializer(QStringLiteral(
        R"(^\s*=\s*(?<object>[A-Za-z_]\w*)\s*(?<index>\[[^\]\n]*\])?\s*;)"));
    const auto alias = initializer.match(precedingCode.mid(last.capturedEnd()));
    if (!alias.hasMatch())
        return {};

    type = declaredType(precedingCode.left(last.capturedStart()), alias.captured(QStringLiteral("object")), false);
    return alias.capturedLength(QStringLiteral("index")) > 0 ? firstTemplateArgument(type) : type;
}

QStringList memberCompletions(const QString& source, int caret, const QRegularExpressionMatch& access)
{
    QString type = declaredType(source.left(caret), access.captured(QStringLiteral("object")));
    if (access.capturedLength(QStringLiteral("index")) > 0
        || (access.captured(QStringLiteral("operator")) == QStringLiteral("->")
            && (type.startsWith(QStringLiteral("std::unique_ptr"))
                || type.startsWith(QStringLiteral("std::shared_ptr"))
                || type.startsWith(QStringLiteral("std::optional"))))) {
        type = firstTemplateArgument(type);
    }
    const QString base = type.section(QLatin1Char('<'), 0, 0).trimmed();
    static const QHash<QString, QStringList> members{
        {QStringLiteral("trace::TreeNode"), QStringLiteral("key left right height").split(QLatin1Char(' '))},
        {QStringLiteral("trace::PointerTreeNode"), QStringLiteral("key left right").split(QLatin1Char(' '))},
        {QStringLiteral("trace::Edge"), QStringLiteral("to weight").split(QLatin1Char(' '))},
        {QStringLiteral("trace::Record"), QStringLiteral("key label").split(QLatin1Char(' '))},
        {QStringLiteral("trace::Tree"), QStringLiteral("insert find").split(QLatin1Char(' '))},
        {QStringLiteral("trace::Array"), {QStringLiteral("insertionSort")}},
        {QStringLiteral("trace::Graph"), {QStringLiteral("breadthFirstSearch")}},
        {QStringLiteral("std::vector"), QStringLiteral(
            "at back begin clear data emplace_back empty end erase front insert pop_back push_back reserve resize size").split(QLatin1Char(' '))},
        {QStringLiteral("std::string"), QStringLiteral(
            "append at back begin c_str clear empty end find front length push_back size substr").split(QLatin1Char(' '))},
        {QStringLiteral("std::queue"), QStringLiteral("back empty front pop push size").split(QLatin1Char(' '))},
        {QStringLiteral("std::stack"), QStringLiteral("empty pop push size top").split(QLatin1Char(' '))},
        {QStringLiteral("std::optional"), QStringLiteral("emplace has_value reset value value_or").split(QLatin1Char(' '))},
        {QStringLiteral("std::unique_ptr"), QStringLiteral("get release reset swap").split(QLatin1Char(' '))},
        {QStringLiteral("std::pair"), {QStringLiteral("first"), QStringLiteral("second")}}
    };
    const auto known = members.constFind(base);
    if (known != members.cend())
        return *known;
    if (base.isEmpty())
        return {};

    const QString localName = base.section(QStringLiteral("::"), -1);
    const QRegularExpression declaration(
        QStringLiteral("\\b(struct|class)\\s+%1\\b[^;{]*\\{")
            .arg(QRegularExpression::escape(localName)));
    const auto match = declaration.match(source);
    if (!match.hasMatch())
        return {};
    const auto open = match.capturedEnd() - 1;
    const auto close = matchingBrace(source, open);
    if (close < 0)
        return {};
    static const QRegularExpression methodName(QStringLiteral(R"(\b([A-Za-z_]\w*)\s*\()"));
    bool publicMember = match.captured(1) == QStringLiteral("struct");
    QStringList result;
    for (QString statement : topLevelStatements(source.mid(open + 1, close - open - 1))) {
        const auto accessLabel = accessLabelPattern().match(statement);
        if (accessLabel.hasMatch()) {
            publicMember = accessLabel.captured(1) == QStringLiteral("public");
            statement.remove(0, accessLabel.capturedLength());
        }
        if (!publicMember)
            continue;
        const auto field = memberDeclarationPattern().match(statement);
        if (field.hasMatch()) {
            result.append(field.captured(QStringLiteral("name")));
        } else {
            const QString method = methodName.match(statement).captured(1);
            if (!method.isEmpty() && method != localName)
                result.append(method);
        }
    }
    return result;
}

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
            // Capture 1 is optional, so validate it before checking the comment marker.
            const bool beginsBlockComment = token.capturedStart(1) == start
                && token.capturedLength(1) >= 2
                && text.at(start) == QLatin1Char('/')
                && text.at(start + 1) == QLatin1Char('*');
            if (beginsBlockComment) {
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
    : QPlainTextEdit(parent), lineNumbers_(new LineNumbers(this)),
      completer_(new QCompleter(this)), completionModel_(new QStringListModel(completer_))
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
    setMouseTracking(true);
    viewport()->setMouseTracking(true);
    new CppHighlighter(document());

    completer_->setModel(completionModel_);
    completer_->setWidget(this);
    completer_->setCaseSensitivity(Qt::CaseInsensitive);
    completer_->setMaxVisibleItems(8);
    completer_->popup()->setAccessibleName(QStringLiteral("代码补全候选"));
    completer_->popup()->setStyleSheet(QStringLiteral(
        "QAbstractItemView { background: #252526; color: #e7e7ed; border: 1px solid #565660;"
        " selection-background-color: #463761; selection-color: #ffffff; }"
        "QAbstractItemView::item { padding: 4px 8px; }"));
    connect(completer_, qOverload<const QString&>(&QCompleter::activated),
            this, &CodeEditor::insertCompletion);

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

void CodeEditor::addCompletionNamespace(const QString& name, const QStringList& symbols)
{
    if (symbols.isEmpty())
        namespaceCompletions_.remove(name);
    else
        namespaceCompletions_.insert(name, symbols);
}

void CodeEditor::setExtraCompletionWords(const QStringList& words)
{
    extraCompletionWords_ = words;
}

void CodeEditor::setTraceCompletionsEnabled(bool enabled)
{
    traceCompletionsEnabled_ = enabled;
}

void CodeEditor::keyPressEvent(QKeyEvent* event)
{
    const bool popupVisible = completer_->popup()->isVisible();
    if (popupVisible) {
        switch (event->key()) {
        case Qt::Key_Enter:
        case Qt::Key_Return:
        case Qt::Key_Tab:
        case Qt::Key_Backtab:
        case Qt::Key_Escape:
            event->ignore(); // The completer handles these while its popup is open.
            return;
        default:
            break;
        }
    }

    const bool explicitRequest = event->key() == Qt::Key_Space
        && event->modifiers() == Qt::ControlModifier;
    if (explicitRequest)
        event->accept();
    else
        QPlainTextEdit::keyPressEvent(event);

    const QString typed = event->text();
    const auto character = typed.isEmpty() ? QChar{} : typed.back();
    if (explicitRequest || (popupVisible && event->key() == Qt::Key_Backspace)
        || isIdentifierCharacter(character) || QStringLiteral(".:>").contains(character)) {
        showCompletions(explicitRequest);
    } else {
        completer_->popup()->hide();
    }
}

void CodeEditor::showCompletions(bool explicitRequest)
{
    auto* popup = completer_->popup();
    if (isReadOnly()) {
        popup->hide();
        return;
    }
    const auto cursor = textCursor();
    const QString line = cursor.block().text();
    const int prefixStart = identifierStart(line, cursor.positionInBlock());
    const QString prefix = line.mid(prefixStart, cursor.positionInBlock() - prefixStart);
    const QString left = line.left(prefixStart).trimmed();

    const bool afterScope = left.endsWith(QStringLiteral("::"));
    const bool afterMember = left.endsWith(QLatin1Char('.')) || left.endsWith(QStringLiteral("->"));
    if (cursor.hasSelection() || (!explicitRequest && !afterScope && !afterMember && prefix.size() < 2)) {
        popup->hide();
        return;
    }

    const QString source = sourceForCompletion(toPlainText(), cursor.position());
    if (source.isNull() && cursor.position() != 0) {
        popup->hide();
        return;
    }

    static const QStringList traceNames = QStringLiteral(
        "Array Edge Graph PointerTreeNode Record Tree TreeNode array emitMessage graph hashTable heap linkedList matrix records ringQueue stack tree")
        .split(QLatin1Char(' '));
    static const QStringList standardNames = QStringLiteral(
        "array begin cout deque end find find_if function lower_bound make_shared make_unique max min move nullopt optional pair "
        "priority_queue queue shared_ptr size_t sort stable_sort stack string string_view swap to_string unique_ptr upper_bound vector")
        .split(QLatin1Char(' '));
    static const QStringList keywords = QStringLiteral(
        "auto bool break case char class const constexpr continue double else enum explicit false float for if int long namespace "
        "new nullptr private public return short sizeof static static_cast std struct template true using void while")
        .split(QLatin1Char(' '));
    static const QRegularExpression scope(QStringLiteral(R"(\b([A-Za-z_]\w*)\s*::\s*$)"));
    static const QRegularExpression memberAccess(QStringLiteral(
        R"(\b(?<object>[A-Za-z_]\w*)\s*(?<index>\[[^\]\n]*\])?\s*(?<operator>\.|->)\s*$)"));
    static const QRegularExpression identifier(QStringLiteral(R"(\b[A-Za-z_]\w*\b)"));

    QStringList candidates;
    if (afterScope) {
        const QString name = scope.match(left).captured(1);
        if (name == QStringLiteral("trace") && traceCompletionsEnabled_)
            candidates = traceNames;
        else if (name == QStringLiteral("std"))
            candidates = standardNames;
        else
            candidates = namespaceCompletions_.value(name);
    } else if (afterMember) {
        const auto match = memberAccess.match(left);
        if (match.hasMatch())
            candidates = memberCompletions(source, cursor.block().position() + prefixStart, match);
    } else {
        candidates = keywords + namespaceCompletions_.keys() + extraCompletionWords_;
        if (traceCompletionsEnabled_)
            candidates.append(QStringLiteral("trace"));
        auto names = identifier.globalMatch(source);
        while (names.hasNext()) {
            const QString name = names.next().captured();
            if (name.startsWith(prefix, Qt::CaseInsensitive))
                candidates.append(name);
        }
    }

    if (candidates.removeAll(prefix) > 0) {
        candidates.removeIf([&prefix](const QString& candidate) {
            return candidate.compare(prefix, Qt::CaseInsensitive) == 0;
        });
    }
    candidates.removeDuplicates();
    std::stable_partition(candidates.begin(), candidates.end(), [&prefix](const QString& candidate) {
        return candidate.startsWith(prefix, Qt::CaseSensitive);
    });
    if (completionModel_->stringList() != candidates)
        completionModel_->setStringList(candidates);
    completer_->setCompletionPrefix(prefix);
    const QModelIndex first = completer_->completionModel()->index(0, 0);
    if (!first.isValid()) {
        popup->hide();
        return;
    }

    if (!hoveredHelp_.isEmpty()) {
        QToolTip::hideText();
        hoveredHelp_.clear();
    }
    popup->setCurrentIndex(first);
    QRect position = cursorRect();
    position.moveTopLeft(viewport()->mapTo(this, position.topLeft()));
    position.setWidth(qMax(180, popup->sizeHintForColumn(0) + popup->verticalScrollBar()->sizeHint().width() + 12));
    completer_->complete(position);
}

void CodeEditor::insertCompletion(const QString& completion)
{
    if (isReadOnly())
        return;
    auto cursor = textCursor();
    const QString line = cursor.block().text();
    const int blockStart = cursor.block().position();
    const int first = identifierStart(line, cursor.positionInBlock());
    auto last = cursor.positionInBlock();
    while (last < line.size() && isIdentifierCharacter(line.at(last)))
        ++last;

    cursor.setPosition(blockStart + first);
    cursor.setPosition(blockStart + last, QTextCursor::KeepAnchor);
    cursor.insertText(completion);
    setTextCursor(cursor);
}

void CodeEditor::mouseMoveEvent(QMouseEvent* event)
{
    QPlainTextEdit::mouseMoveEvent(event);

    QTextCursor tokenCursor = cursorForPosition(event->pos());
    tokenCursor.select(QTextCursor::WordUnderCursor);
    const QString word = tokenCursor.selectedText();
    if (word.isEmpty()) {
        if (!hoveredHelp_.isEmpty())
            QToolTip::hideText();
        hoveredHelp_.clear();
        return;
    }

    const QTextBlock block = tokenCursor.block();
    const int blockOffset = tokenCursor.selectionStart() - block.position();
    const QString line = block.text();
    const QString prefix = line.left(blockOffset).trimmed();
    const QString suffix = line.mid(tokenCursor.selectionEnd() - block.position()).trimmed();
    const bool namespaceName = word == QStringLiteral("trace")
        && suffix.startsWith(QStringLiteral("::"));
    const bool qualifiedName = prefix.endsWith(QStringLiteral("trace::"));
    const bool standardName = prefix.endsWith(QStringLiteral("std::"));
    const QString help = hoverHelp(word, namespaceName || qualifiedName, standardName,
                                   line, tokenCursor.selectionStart());

    if (help.isEmpty()) {
        if (!hoveredHelp_.isEmpty())
            QToolTip::hideText();
        hoveredHelp_.clear();
        return;
    }

    if (help != hoveredHelp_) {
        hoveredHelp_ = help;
        const QPoint position = viewport()->mapToGlobal(cursorRect(tokenCursor).bottomLeft());
        QToolTip::showText(position, help, this);
    }
}

void CodeEditor::leaveEvent(QEvent* event)
{
    QToolTip::hideText();
    hoveredHelp_.clear();
    QPlainTextEdit::leaveEvent(event);
}

QString CodeEditor::hoverHelp(const QString& word, bool inTraceNamespace,
                              bool inStandardNamespace, const QString& line,
                              qsizetype sourcePosition) const
{
    if (word == QStringLiteral("trace")) {
        return QStringLiteral(
            "<b>trace</b><br>工作台提供的可视化名字空间，定义在 "
            "<code>trace_api.hpp</code>。里面的类型保存算法数据，函数把状态快照发送到右侧画布。");
    }

    if (inTraceNamespace) {
        if (word == QStringLiteral("PointerTreeNode")) {
            return QStringLiteral(
                "<b>trace::PointerTreeNode</b><br><code>key</code> 保存键值。"
                "<code>left</code> 和 <code>right</code> 保存孩子节点的地址，默认为 <code>nullptr</code>。");
        }
        if (word == QStringLiteral("TreeNode")) {
            return QStringLiteral(
                "<b>trace::TreeNode</b><br>二叉树节点由这些成员组成<br>"
                "<code>int key</code> · 节点保存的值。<br>"
                "<code>int left</code> · 左孩子在 nodes 向量里的下标，-1 表示没有。<br>"
                "<code>int right</code> · 右孩子在 nodes 向量里的下标，-1 表示没有。<br>"
                "<code>int height</code> · 以这个节点为根的子树高度。左右连接保存的是下标，不是指针。");
        }
        if (word == QStringLiteral("Edge")) {
            return QStringLiteral(
                "<b>trace::Edge</b><br>图的一条边由这些成员组成<br>"
                "<code>int to</code> · 边连接到的目标顶点编号。<br>"
                "<code>int weight</code> · 边的权重，默认是 1。");
        }
        if (word == QStringLiteral("Record")) {
            return QStringLiteral(
                "<b>trace::Record</b><br>排序记录由这些成员组成<br>"
                "<code>int key</code> · 排序时比较的键值。<br>"
                "<code>std::string label</code> · 用于区分或显示记录的文字。");
        }
        if (word == QStringLiteral("Tree")) {
            return QStringLiteral(
                "<b>trace::Tree</b><br>二叉搜索树的内部成员<br>"
                "<code>std::vector&lt;TreeNode&gt; nodes_</code> · 连续保存所有节点。"
                "每个节点的 left/right 保存其他节点在这个向量里的下标。");
        }
        if (word == QStringLiteral("Array")) {
            return QStringLiteral(
                "<b>trace::Array</b><br>内部由 <code>std::vector&lt;int&gt; values_</code> 保存整数。"
                "vector 按连续顺序保存元素，并记录当前数量和容量。");
        }
        if (word == QStringLiteral("Graph")) {
            return QStringLiteral(
                "<b>trace::Graph</b><br>内部成员 <code>std::vector&lt;std::vector&lt;int&gt;&gt; edges_</code>"
                " 是邻接表。外层下标代表起点，每个内层向量保存它相邻的顶点编号。");
        }
        if (word == QStringLiteral("tree")) {
            return QStringLiteral(
                "<b>trace::tree(root, active, message)</b><br>"
                "从根指针读取每个可达节点的地址和 <code>left</code>、<code>right</code>。"
                "<code>active</code> 是本步要高亮的节点指针，可传 <code>nullptr</code>。"
                "旧草稿仍可用 <code>trace::tree(nodes, root, active, message)</code> 绘制索引树。");
        }

        static const QHash<QString, QString> functions{
            {QStringLiteral("array"), QStringLiteral(
                "显示数组内容，并标出当前比较位置。")},
            {QStringLiteral("graph"), QStringLiteral(
                "显示图、当前顶点、已访问状态、待处理队列和距离数据。")},
            {QStringLiteral("matrix"), QStringLiteral(
                "显示二维动态规划表和当前正在计算的单元格。")},
            {QStringLiteral("records"), QStringLiteral(
                "显示记录数组、比较位置和比较次数。")},
            {QStringLiteral("hashTable"), QStringLiteral(
                "显示开放寻址哈希表的槽位和当前探测位置。")},
            {QStringLiteral("heap"), QStringLiteral(
                "显示堆数组及当前上浮或下沉位置。")},
            {QStringLiteral("stack"), QStringLiteral(
                "显示栈中的元素和当前操作说明。")},
            {QStringLiteral("linkedList"), QStringLiteral(
                "从 head 沿 next 逐个读取节点，在画布上显示连接方向和链表末尾。")},
            {QStringLiteral("ringQueue"), QStringLiteral(
                "显示环形队列槽位、队头、元素数量和当前操作。")},
            {QStringLiteral("emitMessage"), QStringLiteral(
                "向执行步骤列表发送一条文字说明。")}
        };
        const auto function = functions.constFind(word);
        if (function != functions.cend())
            return QStringLiteral("<b>trace::%1</b><br>%2").arg(word, *function);
    }

    if (inStandardNamespace) {
        static const QHash<QString, QString> standardTypes{
            {QStringLiteral("vector"), QStringLiteral(
                "<b>std::vector&lt;T&gt;</b><br>连续存放元素的动态数组。"
                "概念上包含数据位置、元素数量和已分配容量，标准库没有规定实际成员名称。")},
            {QStringLiteral("queue"), QStringLiteral(
                "<b>std::queue&lt;T&gt;</b><br>先进先出的容器适配器。"
                "默认由 std::deque 保存元素，实际成员布局由标准库实现决定。")},
            {QStringLiteral("stack"), QStringLiteral(
                "<b>std::stack&lt;T&gt;</b><br>后进先出的容器适配器。"
                "默认由 std::deque 保存元素，实际成员布局由标准库实现决定。")},
            {QStringLiteral("optional"), QStringLiteral(
                "<b>std::optional&lt;T&gt;</b><br>表示“有一个 T 值”或“当前没有值”。"
                "值由 optional 自身承载，是否有值可用 has_value() 判断。")},
            {QStringLiteral("unique_ptr"), QStringLiteral(
                "<b>std::unique_ptr&lt;T&gt;</b><br>独占拥有一个动态创建的 T 对象。"
                "它负责自动释放对象，不能复制所有权，可以移动所有权。")},
            {QStringLiteral("pair"), QStringLiteral(
                "<b>std::pair&lt;A, B&gt;</b><br>由两个成员值组成，名称分别是 <code>first</code> 和 "
                "<code>second</code>，可用来组合两个相关数据。")},
            {QStringLiteral("array"), QStringLiteral(
                "<b>std::array&lt;T, N&gt;</b><br>对象内部固定保存 N 个连续的 T 元素。"
                "长度在编译期确定，不需要单独动态分配元素存储。")},
            {QStringLiteral("deque"), QStringLiteral(
                "<b>std::deque&lt;T&gt;</b><br>可在两端高效插入和删除的序列容器。"
                "标准库通常用分段存储管理元素，具体成员布局由实现决定。")},
            {QStringLiteral("string"), QStringLiteral(
                "<b>std::string</b><br>连续字符序列，逻辑上记录字符内容、长度和容量。"
                "实际成员名称由标准库实现决定。")},
            {QStringLiteral("function"), QStringLiteral(
                "<b>std::function&lt;签名&gt;</b><br>保存可调用对象的类型擦除包装器。"
                "它可以包装函数指针、lambda 或函数对象，内部布局由实现决定。")}
        };
        const auto standardType = standardTypes.constFind(word);
        if (standardType != standardTypes.cend())
            return *standardType;
    }

    const QString source = toPlainText();
    if (!word.isEmpty() && word.front().isUpper()) {
        const QString help = structureHelp(source, word);
        if (!help.isEmpty())
            return help;
    }

    QString declaration = line.trimmed();
    if (declaration.endsWith(QLatin1Char(';')))
        declaration.chop(1);
    const auto fieldDeclaration = memberDeclarationPattern().match(declaration);
    const bool declaredField = fieldDeclaration.hasMatch()
        && fieldDeclaration.captured(QStringLiteral("name")) == word;
    const QRegularExpression memberAccess(
        QStringLiteral("(?:\\.|->)\\s*%1\\b").arg(QRegularExpression::escape(word)));
    if (declaredField || memberAccess.match(line).hasMatch())
        return memberHelp(source, word, sourcePosition);
    return {};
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
