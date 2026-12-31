#include "ocrproofreading.h"

#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <algorithm>

namespace
{
bool validFragment(const QString &text)
{
    return text.size() <= 120 && std::none_of(text.cbegin(), text.cend(), [](QChar ch) {
        return ch.category() == QChar::Other_Control || ch == QChar::ReplacementCharacter
            || ch == QChar::LineSeparator || ch == QChar::ParagraphSeparator;
    });
}

QString digits(const QString &text)
{
    QString result;
    for (const auto ch : text) {
        if (ch.isDigit())
            result += ch;
    }
    return result;
}
}

std::optional<OcrProofreading::PageChanges> OcrProofreading::parse(const QString &response,
                                                                  const QList<Page> &pages, bool usedPdfImage)
{
    if (response.size() > 100'000 || pages.isEmpty())
        return std::nullopt;
    auto json = response.trimmed();
    if (json.startsWith(QStringLiteral("```")) && json.endsWith(QStringLiteral("```"))) {
        const auto line = json.indexOf(u'\n');
        if (line < 0)
            return std::nullopt;
        json = json.mid(line + 1, json.size() - line - 4).trimmed();
    }
    const auto value = QJsonDocument::fromJson(json.toUtf8()).object().value(QStringLiteral("pages"));
    if (!value.isArray() || value.toArray().size() != pages.size())
        return std::nullopt;

    PageChanges results;
    for (const auto &item : value.toArray()) {
        const auto row = item.toObject();
        const int number = row.value(QStringLiteral("page")).toInt();
        const auto page = std::find_if(pages.cbegin(), pages.cend(), [number](const Page &entry) {
            return entry.number == number;
        });
        const auto changes = row.value(QStringLiteral("changes"));
        if (page == pages.cend() || results.contains(number) || !changes.isArray() || changes.toArray().size() > 32)
            return std::nullopt;

        QList<Change> edits;
        qsizetype changedCharacters = 0;
        for (const auto &candidate : changes.toArray()) {
            const auto fields = candidate.toObject();
            const auto before = fields.value(QStringLiteral("before")).toString();
            const auto after = fields.value(QStringLiteral("after")).toString();
            if (!fields.value(QStringLiteral("after")).isString() || before.trimmed().isEmpty()
                || before == after || !validFragment(before) || !validFragment(after)
                || (!usedPdfImage && page->reference.trimmed().isEmpty() && digits(before) != digits(after)))
                continue;
            const auto offset = page->text.indexOf(before);
            if (offset < 0 || page->text.indexOf(before, offset + 1) >= 0)
                continue;
            changedCharacters += qMax(before.size(), after.size());
            edits.append({offset, before, after});
        }
        std::sort(edits.begin(), edits.end(), [](const Change &a, const Change &b) { return a.position < b.position; });
        const auto overlap = std::adjacent_find(edits.cbegin(), edits.cend(), [](const Change &a, const Change &b) {
            return a.position + a.before.size() > b.position;
        });
        if (overlap != edits.cend() || changedCharacters > qMin<qsizetype>(500, qMax<qsizetype>(32, page->text.size() / 4))
            || apply(page->text, edits).trimmed().isEmpty())
            edits.clear();
        results.insert(number, edits);
    }
    return results;
}

QString OcrProofreading::apply(const QString &text, const QList<Change> &changes)
{
    auto result = text;
    for (auto it = changes.crbegin(); it != changes.crend(); ++it)
        result.replace(it->position, it->before.size(), it->after);
    return result;
}
