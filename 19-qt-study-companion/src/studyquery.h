#pragma once

#include <QRegularExpression>
#include <QString>
#include <QStringList>

// Heuristics for the two ways users refer to local documents without typing
// a precise keyword question: asking what the library contains, and asking
// the companion to read or summarize a document that is already in scope.
namespace StudyQuery
{
inline QString compact(const QString &input)
{
    static const QRegularExpression separators(QStringLiteral(
        R"([\s\x{3000}，。！？!?、；;：:,.~～…—\-_'“”‘’（）()【】\[\]《》<>]+)"));
    return input.toLower().remove(separators);
}

inline QString stripAffixes(QString text)
{
    static const QStringList prefixes{
        QStringLiteral("麻烦你"), QStringLiteral("麻烦"), QStringLiteral("请你"), QStringLiteral("请"),
        QStringLiteral("能不能"), QStringLiteral("可不可以"), QStringLiteral("可以"), QStringLiteral("你能"),
        QStringLiteral("您能"), QStringLiteral("能"), QStringLiteral("帮我"), QStringLiteral("帮忙"),
        QStringLiteral("给我"), QStringLiteral("你"), QStringLiteral("您"), QStringLiteral("再"), QStringLiteral("先")};
    static const QStringList suffixes{
        QStringLiteral("可以吗"), QStringLiteral("可不可以"), QStringLiteral("好不好"), QStringLiteral("行不行"),
        QStringLiteral("好吗"), QStringLiteral("行吗"), QStringLiteral("谢谢"), QStringLiteral("吗"),
        QStringLiteral("吧"), QStringLiteral("呢"), QStringLiteral("呀"), QStringLiteral("啊"),
        QStringLiteral("嘛"), QStringLiteral("哦")};
    static const QStringList subjects{
        QStringLiteral("这份文档"), QStringLiteral("这份文件"), QStringLiteral("这份资料"),
        QStringLiteral("这个文档"), QStringLiteral("这个文件"), QStringLiteral("这个资料"),
        QStringLiteral("这篇文档"), QStringLiteral("这篇文件"), QStringLiteral("这篇资料"),
        QStringLiteral("该文档"), QStringLiteral("该文件"), QStringLiteral("该资料"),
        QStringLiteral("文档"), QStringLiteral("文件"), QStringLiteral("资料"), QStringLiteral("附件"),
        QStringLiteral("里头"), QStringLiteral("里面"), QStringLiteral("里"), QStringLiteral("中"),
        QStringLiteral("这个"), QStringLiteral("这份"), QStringLiteral("这篇"), QStringLiteral("它"),
        QStringLiteral("他"), QStringLiteral("她")};
    bool changed = true;
    while (changed) {
        changed = false;
        for (const auto &prefix : prefixes) {
            if (text.size() > prefix.size() && text.startsWith(prefix)) {
                text.remove(0, prefix.size());
                changed = true;
                break;
            }
        }
        for (const auto &suffix : suffixes) {
            if (text.size() > suffix.size() && text.endsWith(suffix)) {
                text.chop(suffix.size());
                changed = true;
                break;
            }
        }
        if (text.startsWith(u'的') && text.size() > 1) {
            text.remove(0, 1);
            changed = true;
            continue;
        }
        for (const auto &subject : subjects) {
            if (text.size() > subject.size() && text.startsWith(subject)) {
                text.remove(0, subject.size());
                changed = true;
                break;
            }
        }
    }
    return text;
}

inline bool matchesDocumentOverviewShape(const QString &text)
{
    static const QRegularExpression direct(QStringLiteral(
        "^(?:把|将)?(?:这|那)?(?:个|份|篇)?(?:文档|文件|资料|附件|内容|全文|正文)?(?:里|中|的)?"
        "(?:主要|简单|大概|大致|仔细|你|您)?(?:帮我|给我)?"
        "(?:读|念|看|讲|说|介绍|总结|概括|梳理|提炼|分析|整理|浏览|通读|解读|复述)(?:了|读|看|讲|说)?"
        "(?:一下|一读|一看|一讲|一说|一遍|下|遍|看)?"
        "(?:这|那)?(?:个|份|篇)?(?:文档|文件|资料|附件|内容|全文|正文)?(?:里|中|的)?"
        "(?:主要|核心|大概|大致)?"
        "(?:内容|要点|重点|大意|摘要|什么|啥|讲什么|讲了?什么|讲的是什么|说什么|说了?什么|说的是什么|"
        "写什么|写了?什么|写的是什么|是什么内容|内容是什么|什么内容|是什么)?$"));
    static const QRegularExpression tailOnly(QStringLiteral(
        "^(?:它|这|那)?(?:个|份|篇)?(?:文档|文件|资料|附件|内容|全文|正文)?(?:里|中|的)?"
        "(?:主要|核心|大概|大致)?"
        "(?:内容|要点|重点|大意|摘要|讲了?什么|讲什么|讲的是什么|说了?什么|说的是什么|写了?什么|"
        "写的是什么|是什么内容|内容是什么|什么内容|是什么)$"));
    return direct.match(text).hasMatch() || tailOnly.match(text).hasMatch();
}

inline bool isDocumentOverviewRequest(const QString &input)
{
    const QString compactInput = compact(input);
    if (compactInput.isEmpty() || compactInput.size() > 60)
        return false;
    return matchesDocumentOverviewShape(stripAffixes(compactInput));
}

inline bool mentionsLibrary(const QString &input)
{
    const QString compactInput = compact(input);
    static const QRegularExpression library(QStringLiteral(
        "知识库|资料库|文档库|资料夹|资料里|文档里|已入库|入库的|入库过|我入库|我上传|上传的|"
        "发你的文档|发给你的|学过的资料|学习过的|本地资料|收录的"));
    return library.match(compactInput).hasMatch();
}

inline bool isLibraryCatalogRequest(const QString &input)
{
    const QString compactInput = compact(input);
    if (compactInput.isEmpty() || compactInput.size() > 80 || !mentionsLibrary(input))
        return false;
    static const QRegularExpression availability(QStringLiteral(
        "有没有|有哪些|有什么|哪些|几份|几篇|几本|几个|多少|能看到|能看的到|看得到|读得到|读的到|读不到|"
        "存在|收录|存了|保存了|在不在|有吗|有么|能找到|找得到|能读吗|读到|看到"));
    if (!availability.match(compactInput).hasMatch())
        return false;
    static const QRegularExpression contentQuestion(QStringLiteral(
        "讲了?什么|讲的是什么|说的是什么|写了什么|写的是什么|主要内容|内容是什么|是什么内容|总结|概括|摘要|"
        "提炼|复述|是什么|为什么|怎么回事|怎么|如何|原理|定义|区别|步骤|方法|作用|意思|翻译|解释|"
        "多少字|多少页|第[一二三四五六七八九十百\\d]+(?:章|节|页|段|部分)|开头|结尾|列举|列出"));
    return !contentQuestion.match(compactInput).hasMatch();
}

struct DocumentFormat
{
    QString token;
    QString label;
    QStringList suffixes;
};

inline QList<DocumentFormat> documentFormats()
{
    return {
        {QStringLiteral("html"), QStringLiteral("HTML"), {QStringLiteral(".html"), QStringLiteral(".htm")}},
        {QStringLiteral("htm"), QStringLiteral("HTML"), {QStringLiteral(".html"), QStringLiteral(".htm")}},
        {QStringLiteral("网页"), QStringLiteral("HTML"), {QStringLiteral(".html"), QStringLiteral(".htm")}},
        {QStringLiteral("pdf"), QStringLiteral("PDF"), {QStringLiteral(".pdf")}},
        {QStringLiteral("word"), QStringLiteral("Word"), {QStringLiteral(".doc"), QStringLiteral(".docx")}},
        {QStringLiteral("docx"), QStringLiteral("Word"), {QStringLiteral(".docx")}},
        {QStringLiteral("doc"), QStringLiteral("Word"), {QStringLiteral(".doc")}},
        {QStringLiteral("excel"), QStringLiteral("Excel"), {QStringLiteral(".xls"), QStringLiteral(".xlsx"), QStringLiteral(".csv")}},
        {QStringLiteral("xlsx"), QStringLiteral("Excel"), {QStringLiteral(".xlsx")}},
        {QStringLiteral("xls"), QStringLiteral("Excel"), {QStringLiteral(".xls")}},
        {QStringLiteral("ppt"), QStringLiteral("PowerPoint"), {QStringLiteral(".ppt"), QStringLiteral(".pptx")}},
        {QStringLiteral("pptx"), QStringLiteral("PowerPoint"), {QStringLiteral(".pptx")}},
        {QStringLiteral("markdown"), QStringLiteral("Markdown"), {QStringLiteral(".md"), QStringLiteral(".markdown")}},
        {QStringLiteral("md"), QStringLiteral("Markdown"), {QStringLiteral(".md")}},
        {QStringLiteral("txt"), QStringLiteral("文本"), {QStringLiteral(".txt")}},
    };
}

inline bool mentionsFormat(const QString &lowerText, const QString &token)
{
    const QRegularExpression word(QStringLiteral("(?<![a-z])%1(?![a-z])")
                                      .arg(QRegularExpression::escape(token)));
    return word.match(lowerText).hasMatch();
}

inline QStringList requestedDocumentSuffixes(const QString &input)
{
    const QString text = input.toLower();
    QStringList suffixes;
    for (const auto &format : documentFormats()) {
        if (mentionsFormat(text, format.token))
            suffixes += format.suffixes;
    }
    suffixes.removeDuplicates();
    return suffixes;
}

inline QString documentFormatLabel(const QString &input)
{
    const QString text = input.toLower();
    for (const auto &format : documentFormats()) {
        if (mentionsFormat(text, format.token))
            return format.label;
    }
    return {};
}

inline QStringList quotedTitles(const QString &input)
{
    static const QRegularExpression quoted(QStringLiteral(
        "《([^》]{1,120})》|“([^”]{1,120})”|「([^」]{1,120})」|\"([^\"]{1,120})\""));
    QStringList titles;
    auto matches = quoted.globalMatch(input);
    while (matches.hasNext()) {
        const auto match = matches.next();
        for (int group = 1; group <= 4; ++group) {
            const QString value = match.captured(group).trimmed();
            if (!value.isEmpty()) {
                titles.append(value);
                break;
            }
        }
    }
    titles.removeDuplicates();
    return titles;
}
}
