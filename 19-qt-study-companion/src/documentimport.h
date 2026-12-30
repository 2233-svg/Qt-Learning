#pragma once

#include <QHash>
#include <QStringList>
#include <QList>
#include <functional>

namespace DocumentImport
{
constexpr qsizetype TextLimit = 32 * 1024 * 1024;

struct Review {
    QString label;
    QString hash;
    QStringList pages;
    QList<int> checks;
    int pagesInSource = 0;
    QHash<int, QString> selectableText;
    bool pdfImagesChecked = false;
};

struct Result {
    QString report;
    int imported = 0;
    int duplicates = 0;
    int failed = 0;
    bool canceled = false;
    QList<Review> reviews;
};

Result run(const QString &database, const QStringList &paths,
           const std::function<void(const QString &)> &progress);
Result commitReview(const QString &database, const Review &review);
}
