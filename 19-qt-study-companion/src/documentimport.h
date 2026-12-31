#pragma once

#include <QHash>
#include <QStringList>
#include <QList>
#include <functional>

class QTemporaryDir;

namespace DocumentImport
{
constexpr qsizetype TextLimit = 32 * 1024 * 1024;
using Progress = std::function<void(int percent, const QString &status)>;

struct ReviewEdit {
    QString text;
    bool deferred = false;
};

struct Review {
    QString label;
    QString hash;
    QStringList pages;
    QList<int> checks;
    int pagesInSource = 0;
    QHash<int, QString> selectableText;
    bool pdfImagesChecked = false;
    qint64 id = 0;
    QString sourcePath;
    QHash<int, ReviewEdit> edits;
    qint64 replaces = 0;
};

struct PagePreview { QString image; QString error; };
struct PageRecognition { QString text; QString error; };

struct Result {
    QString report;
    int imported = 0;
    int duplicates = 0;
    int failed = 0;
    bool canceled = false;
    int pendingReviews = 0;
    QList<qint64> documentIds;
};

Result run(const QString &database, const QStringList &paths, const Progress &progress, qint64 replaces = 0);
Result commitReview(const QString &database, const Review &review);
QString originalPdf(const QString &database, const QString &hash);
PageRecognition retryPdfOcr(const QString &source, const QString &hash, int page, const QTemporaryDir &directory);
PagePreview previewPdf(const QString &source, const QString &hash, int page, const QTemporaryDir &directory);
}
