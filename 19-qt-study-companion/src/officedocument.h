#pragma once

#include <QString>

namespace OfficeDocument
{
struct Result {
    QString text;
    QString error;
    int pages = 0;
};

Result read(const QString &snapshot, const QString &suffix);
QString htmlText(const QString &html);
}
