#include "documentimport.h"
#include "knowledgestore.h"
#include "ocrproofreading.h"

#include <QCryptographicHash>
#include <QFile>
#include <QImage>
#include <QRegularExpression>
#include <QStandardPaths>
#include <QTemporaryDir>
#include <QTest>

namespace
{
bool writePdf(const QString &path, bool scannedBlank, bool withMark)
{
    // Keep the text layer independent of fonts installed on the test host.
    const auto stream = [](const QByteArray &content, const QByteArray &attributes = {}) {
        return "<< /Length " + QByteArray::number(content.size()) + ' ' + attributes
            + " >>\nstream\n" + content + "\nendstream";
    };
    const QByteArray page = "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 500 700]";
    const QByteArray font = " /Resources << /Font << /F1 9 0 R >> >>";
    const QByteArray middle = scannedBlank ? "q 500 0 0 700 0 0 cm /Scan Do Q\n" : "";
    const QList<QByteArray> objects{
        "<< /Type /Catalog /Pages 2 0 R >>",
        "<< /Type /Pages /Kids [3 0 R 4 0 R 5 0 R] /Count 3 >>",
        page + font + " /Contents 6 0 R >>",
        page + " /Resources << /XObject << /Scan 10 0 R >> >> /Contents 7 0 R >>",
        page + font + " /Contents 8 0 R >>",
        stream("BT /F1 16 Tf 36 620 Td (Original FIRSTPAGE314 phrase.) Tj ET "
               "BT /F1 16 Tf 322 620 Td (Right column) Tj ET"),
        stream(middle + (withMark ? "0.3 g 44 144 14 14 re f" : "")),
        stream("BT /F1 16 Tf 36 620 Td (Original LASTPAGE531 phrase.) Tj ET"),
        "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
        stream(QByteArray(256, char(255)),
            "/Type /XObject /Subtype /Image /Width 16 /Height 16 /ColorSpace /DeviceGray /BitsPerComponent 8")
    };

    QByteArray pdf("%PDF-1.4\n");
    QByteArray xref("xref\n0 11\n0000000000 65535 f \n");
    for (qsizetype i = 0; i < objects.size(); ++i) {
        xref += QByteArray::number(pdf.size()).rightJustified(10, '0') + " 00000 n \n";
        pdf += QByteArray::number(i + 1) + " 0 obj\n" + objects.at(i) + "\nendobj\n";
    }
    const auto offset = QByteArray::number(pdf.size());
    pdf += xref + "trailer\n<< /Size 11 /Root 1 0 R >>\nstartxref\n" + offset + "\n%%EOF\n";
    QFile file(path);
    return file.open(QIODevice::WriteOnly) && file.write(pdf) == pdf.size() && file.flush();
}
}

class DocumentImportTest : public QObject
{
    Q_OBJECT
private slots:
    void initTestCase();
    void preservesPageAfterBlank_data();
    void preservesPageAfterBlank();
    void nonBlankPageIsNotSkipped();
    void previewRequiresTheMatchingPdfAndRendersOriginalPage();
    void retriesOnlyOnePage();
    void aiReviewAcceptsOnlyExactSafeEdits();
};

void DocumentImportTest::initTestCase()
{
    for (const auto &tool : {QStringLiteral("pdfinfo"), QStringLiteral("pdfimages"),
                            QStringLiteral("pdftotext"), QStringLiteral("pdftoppm")}) {
        if (QStandardPaths::findExecutable(tool).isEmpty())
            QSKIP("This test requires the local Poppler tools on PATH.");
    }
}

void DocumentImportTest::preservesPageAfterBlank_data()
{
    QTest::addColumn<bool>("scannedBlank");
    QTest::newRow("native blank") << false;
    QTest::newRow("white scanned page") << true;
}

void DocumentImportTest::preservesPageAfterBlank()
{
    QFETCH(bool, scannedBlank);
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const auto pdf = directory.filePath(QStringLiteral("blank-middle.pdf"));
    QVERIFY(writePdf(pdf, scannedBlank, false));
    const auto database = directory.filePath(QStringLiteral("knowledge.sqlite3"));

    const auto result = DocumentImport::run(database, {pdf}, [](int, const QString &) {});
    QVERIFY2(result.imported == 1, qPrintable(result.report));
    QCOMPARE(result.pendingReviews, 0);
    KnowledgeStore store;
    QVERIFY(store.open(database));
    const auto blocks = store.search(QStringLiteral("LASTPAGE531"), 4);
    QVERIFY(!blocks.isEmpty());
    QCOMPARE(blocks.first().page, 3);
    const auto documents = store.keywordDocuments({});
    QCOMPARE(documents.size(), 1);
    const auto id = documents.first().toMap().value(QStringLiteral("id")).toLongLong();
    const auto original = store.keywordDocument(id).value(QStringLiteral("text")).toString().split(u'\f');
    QCOMPARE(original.size(), 3);
    QVERIFY(original.at(1).isEmpty());
    const auto firstPage = store.documentPage(id, 1).value(QStringLiteral("text")).toString();
    QVERIFY2(QRegularExpression(QStringLiteral("phrase[.] {2,}Right column")).match(firstPage).hasMatch(), qPrintable(firstPage));
    const auto sourcePage = store.documentPage(id, 3);
    QCOMPARE(sourcePage.value(QStringLiteral("pageCount")).toInt(), 3);
    QVERIFY(sourcePage.value(QStringLiteral("text")).toString().contains(QStringLiteral("LASTPAGE531")));
    QVERIFY(!sourcePage.value(QStringLiteral("blocks")).toList().isEmpty());
}

void DocumentImportTest::nonBlankPageIsNotSkipped()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const auto pdf = directory.filePath(QStringLiteral("marked-middle.pdf"));
    QVERIFY(writePdf(pdf, true, true));
    const auto database = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    const auto result = DocumentImport::run(database, {pdf}, [](int, const QString &) {});

    QCOMPARE(result.imported, 0);
    QCOMPARE(result.failed, 0);
    QVERIFY2(result.pendingReviews == 1, qPrintable(result.report));
    KnowledgeStore store;
    QVERIFY(store.open(database));
    QVERIFY(store.keywordDocuments({}).isEmpty());
    const auto reviews = store.documentReviews();
    QVERIFY(reviews && reviews->size() == 1);
    QCOMPARE(reviews->first().checks, QList<int>{1});
    QVERIFY(reviews->first().pages.at(1).trimmed().isEmpty());
    QVERIFY(reviews->first().pages.at(2).contains(QStringLiteral("LASTPAGE531")));
    QCOMPARE(DocumentImport::commitReview(database, reviews->first()).imported, 0);

    QVERIFY(QFile::remove(pdf));
    const auto stored = DocumentImport::originalPdf(database, reviews->first().hash);
    QTemporaryDir cache;
    const auto preview = DocumentImport::previewPdf(stored, reviews->first().hash, 2, cache);
    QVERIFY2(preview.error.isEmpty(), qPrintable(preview.error));
}

void DocumentImportTest::previewRequiresTheMatchingPdfAndRendersOriginalPage()
{
    QTemporaryDir directory;
    QTemporaryDir snapshots;
    QVERIFY(directory.isValid() && snapshots.isValid());
    const auto marked = directory.filePath(QStringLiteral("marked.pdf"));
    const auto blank = directory.filePath(QStringLiteral("blank.pdf"));
    QVERIFY(writePdf(marked, true, true));
    QVERIFY(writePdf(blank, true, false));
    QFile input(marked);
    QVERIFY(input.open(QIODevice::ReadOnly));
    const auto hash = QString::fromLatin1(QCryptographicHash::hash(input.readAll(), QCryptographicHash::Sha256).toHex());
    input.close();

    const auto wrong = DocumentImport::previewPdf(blank, hash, 2, snapshots);
    QVERIFY(wrong.image.isEmpty() && !wrong.error.isEmpty());
    QVERIFY(!QFile::exists(snapshots.filePath(QStringLiteral("source.pdf"))));
    const auto page = DocumentImport::previewPdf(marked, hash, 2, snapshots);
    QVERIFY2(page.error.isEmpty(), qPrintable(page.error));
    const QImage image(page.image);
    QVERIFY(!image.isNull());
    QVERIFY(image.pixelColor(image.width() * 51 / 500, image.height() * 549 / 700).red() < 160);
    const auto first = DocumentImport::previewPdf(marked, hash, 1, snapshots);
    QVERIFY(!first.image.isEmpty() && first.image != page.image);
    QVERIFY(!DocumentImport::previewPdf(marked, hash, 4, snapshots).error.isEmpty());
}

void DocumentImportTest::retriesOnlyOnePage()
{
#ifdef Q_OS_WIN
    QTemporaryDir directory;
    QTemporaryDir cache;
    QVERIFY(directory.isValid() && cache.isValid());
    const auto pdf = directory.filePath(QStringLiteral("retry.pdf"));
    QVERIFY(writePdf(pdf, true, true));
    QFile input(pdf);
    QVERIFY(input.open(QIODevice::ReadOnly));
    const auto hash = QString::fromLatin1(QCryptographicHash::hash(input.readAll(), QCryptographicHash::Sha256).toHex());
    input.close();

    const auto checked = DocumentImport::retryPdfOcr(pdf, hash, 1, cache);
    if (checked.error.contains(QStringLiteral("Windows 本机 OCR 不可用")))
        QSKIP("Windows OCR language component not installed.");
    QVERIFY2(checked.error.isEmpty(), qPrintable(checked.error));
    QVERIFY2(checked.text.contains(QStringLiteral("314 phrase"), Qt::CaseInsensitive), qPrintable(checked.text));
    QVERIFY(checked.text.contains(QStringLiteral("Right column"), Qt::CaseInsensitive));
    QVERIFY(!checked.text.contains(QStringLiteral("LASTPAGE531"), Qt::CaseInsensitive));
    const auto unreadable = DocumentImport::retryPdfOcr(pdf, hash, 2, cache);
    QVERIFY(unreadable.text.isEmpty());
    QVERIFY(!unreadable.error.isEmpty());
#else
    QSKIP("Windows OCR runtime only.");
#endif
}

void DocumentImportTest::aiReviewAcceptsOnlyExactSafeEdits()
{
    using OcrProofreading::Page;
    const QList<Page> pages{{12, QStringLiteral("The documemt says 42 units. x x.\nKeep this line."), {}},
                             {13, QStringLiteral("One reference code: 77A."), QStringLiteral("One reference code: 78A.")}};
    const auto response = QStringLiteral(R"({
        "pages":[
            {"page":12,"changes":[{"before":"documemt","after":"document"},{"before":"42","after":"43"},
                {"before":"x","after":"y"},{"before":"imagined text","after":"new text"},
                {"before":"Keep","after":"Keep\n"}]},
            {"page":13,"changes":[{"before":"77A","after":"78A"}]}
        ]
    })");
    const auto parsed = OcrProofreading::parse(response, pages, false);
    QVERIFY(parsed);
    QCOMPARE(parsed->value(12).size(), 1);
    QCOMPARE(OcrProofreading::apply(pages.first().text, parsed->value(12)),
        QStringLiteral("The document says 42 units. x x.\nKeep this line."));
    QCOMPARE(OcrProofreading::apply(pages.last().text, parsed->value(13)), QStringLiteral("One reference code: 78A."));
    QVERIFY(!OcrProofreading::parse(QStringLiteral(R"({"pages":[{"page":12,"changes":[]},{"page":12,"changes":[]}]})"), pages, false));
    QVERIFY(!OcrProofreading::parse(QStringLiteral(R"({"pages":[{"page":12,"changes":[]}]})"), pages, false));
    const QList<Page> single{pages.first()};
    const auto overlapping = OcrProofreading::parse(QStringLiteral(
        R"({"pages":[{"page":12,"changes":[{"before":"documemt","after":"document"},{"before":"docu","after":"DOCU"}]}]})"),
        single, false);
    QVERIFY(overlapping && overlapping->value(12).isEmpty());
}

QTEST_MAIN(DocumentImportTest)
#include "document_import_test.moc"
