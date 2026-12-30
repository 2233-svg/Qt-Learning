#pragma once

#include <QString>
#include <QVariantList>

namespace KeywordExtractor
{
constexpr qsizetype TextLimit = 2 * 1024 * 1024;
struct Result { QVariantList keywords; QString message; bool error = false; };
Result extract(const QString &text, bool paged = false);
}
