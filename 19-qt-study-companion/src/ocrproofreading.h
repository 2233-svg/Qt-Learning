#pragma once

#include <QHash>
#include <QList>
#include <QString>
#include <optional>

namespace OcrProofreading
{
struct Page { int number; QString text; QString reference; };
struct Change { qsizetype position; QString before; QString after; };
using PageChanges = QHash<int, QList<Change>>;

std::optional<PageChanges> parse(const QString &response, const QList<Page> &pages, bool usedPdfImage);
QString apply(const QString &text, const QList<Change> &changes);
}
