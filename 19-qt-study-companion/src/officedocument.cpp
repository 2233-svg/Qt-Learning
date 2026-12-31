#include "officedocument.h"
#include "documentarchive.h"
#include "documentimport.h"

#include <QCoreApplication>
#include <QDir>
#include <QHash>
#include <QStringDecoder>
#include <QTextDocument>
#include <QUrl>
#include <QXmlStreamReader>
#include <lexbor/html/html.h>
#include <memory>

namespace
{
using OfficeDocument::Result;
using Parts = QHash<QString, QByteArray>;

QString tr(const char *message) { return QCoreApplication::translate("OfficeDocument", message); }

bool xmlOk(const QXmlStreamReader &reader)
{
    return !reader.hasError() && reader.atEnd();
}

Result readEpub(const Parts &parts)
{
    if (parts.contains(QStringLiteral("META-INF/encryption.xml")))
        return {{}, tr("EPUB 含有加密内容，请提供可直接读取的版本。")};
    QXmlStreamReader container(parts.value(QStringLiteral("META-INF/container.xml")));
    QString package;
    while (!container.atEnd()) {
        container.readNext();
        if (container.isStartElement() && container.name() == u"rootfile" && package.isEmpty())
            package = container.attributes().value(u"full-path").toString();
    }
    const QString invalid = tr("EPUB 的包清单、章节顺序或正文不完整。");
    if (!xmlOk(container) || !parts.contains(package))
        return {{}, invalid};
    const QString base = package.left(package.lastIndexOf(u'/') + 1);
    QXmlStreamReader manifest(parts.value(package));
    QHash<QString, QString> chapterPaths;
    QStringList readingOrder;
    while (!manifest.atEnd()) {
        manifest.readNext();
        if (!manifest.isStartElement())
            continue;
        const auto attrs = manifest.attributes();
        if (manifest.name() == u"item") {
            const QString id = attrs.value(u"id").toString();
            const QUrl url(attrs.value(u"href").toString(), QUrl::StrictMode);
            if (id.isEmpty() || chapterPaths.contains(id))
                return {{}, invalid};
            const QString path = QDir::cleanPath(base + url.path());
            if (url.isRelative() && url.isValid() && !url.path().startsWith(u'/') && !path.startsWith(QStringLiteral("../")))
                chapterPaths.insert(id, path);
        } else if (manifest.name() == u"itemref") {
            readingOrder.append(attrs.value(u"idref").toString());
        }
    }
    if (!xmlOk(manifest) || readingOrder.isEmpty() || readingOrder.size() > 10000)
        return {{}, invalid};
    QStringList chapters;
    qsizetype characters = 0;
    bool hasContent = false;
    for (const auto &id : readingOrder) {
        const auto path = chapterPaths.value(id);
        if (!parts.contains(path))
            return {{}, invalid};
        const auto bytes = parts.value(path);
        QStringDecoder decoder(QStringConverter::encodingForHtml(bytes).value_or(QStringConverter::Utf8),
                               QStringConverter::Flag::Stateless);
        const QString html = decoder.decode(bytes);
        if (decoder.hasError() || html.contains(QChar::Null) || html.contains(QChar::ReplacementCharacter))
            return {{}, invalid};
        const auto chapter = OfficeDocument::htmlText(html);
        if (chapter.contains(u'\f'))
            return {{}, invalid};
        hasContent |= !chapter.trimmed().isEmpty();
        characters += chapter.size() + 1;
        if (characters > DocumentImport::TextLimit)
            return {{}, tr("提取文字超过安全上限。")};
        chapters.append(chapter);
    }
    return hasContent ? Result{chapters.join(u'\f'), {}, int(chapters.size())} : Result{{}, invalid};
}

struct PartRef {
    QString id;
    QString name;
};

QString relationId(const QXmlStreamAttributes &attributes)
{
    for (const auto &attribute : attributes) {
        if (attribute.name() == u"id" && attribute.namespaceUri().endsWith(u"/relationships"))
            return attribute.value().toString();
    }
    return {};
}

QList<PartRef> order(const QByteArray &manifest, QStringView element)
{
    QXmlStreamReader reader(manifest);
    QList<PartRef> result;
    while (!reader.atEnd()) {
        reader.readNext();
        if (!reader.isStartElement() || reader.name() != element)
            continue;
        const QString name = reader.attributes().value(u"Name").toString().isEmpty()
            ? reader.attributes().value(u"name").toString() : reader.attributes().value(u"Name").toString();
        if (element == u"Page") {
            QString id;
            while (!(reader.isEndElement() && reader.name() == element) && !reader.atEnd()) {
                reader.readNext();
                if (reader.isStartElement() && reader.name() == u"Rel")
                    id = relationId(reader.attributes());
            }
            result.append({id, name});
        } else {
            result.append({relationId(reader.attributes()), name});
        }
    }
    return xmlOk(reader) ? result : QList<PartRef>{};
}

QHash<QString, QString> relationships(const QByteArray &bytes, const QString &base)
{
    QXmlStreamReader reader(bytes);
    QHash<QString, QString> result;
    while (!reader.atEnd()) {
        reader.readNext();
        if (!reader.isStartElement() || reader.name() != u"Relationship"
            || reader.attributes().value(u"TargetMode") == u"External")
            continue;
        const QString id = reader.attributes().value(u"Id").toString();
        const QString target = reader.attributes().value(u"Target").toString();
        if (id.isEmpty() || target.isEmpty() || result.contains(id) || target.contains(u':') || target.contains(u'\\'))
            return {};
        const QString path = QDir::cleanPath(target.startsWith(u'/') ? target.mid(1) : base + target);
        if (!path.startsWith(QStringView(base).left(base.indexOf(u'/') + 1)))
            return {};
        result.insert(id, path);
        if (reader.attributes().value(u"Type").endsWith(u"/sharedStrings"))
            result.insert(QStringLiteral("#sharedStrings"), path);
    }
    return xmlOk(reader) ? result : QHash<QString, QString>{};
}

QString markName(QString name)
{
    name.replace(u'\r', u' ');
    name.replace(u'\n', u' ');
    return QStringLiteral("# ") + name.left(160) + u'\n';
}

bool appendOdfParagraph(QXmlStreamReader &reader, QString &text)
{
    const QString tag = reader.name().toString();
    while (!reader.atEnd()) {
        reader.readNext();
        if (reader.isEndElement() && reader.name() == tag && reader.namespaceUri().contains(u":text:")) {
            text += u'\n';
            return true;
        }
        if (reader.isCharacters()) {
            text += reader.text();
        } else if (reader.isStartElement() && reader.namespaceUri().contains(u":text:")) {
            if (reader.name() == u"tab") {
                text += u'\t';
            } else if (reader.name() == u"line-break") {
                text += u'\n';
            } else if (reader.name() == u"s") {
                const auto count = reader.attributes().value(reader.namespaceUri(), u"c");
                bool valid = true;
                const auto spaces = count.isEmpty() ? 1 : count.toLongLong(&valid);
                if (!valid || spaces < 1 || spaces > DocumentImport::TextLimit - text.size())
                    return false;
                text += QString(spaces, u' ');
            }
        }
        if (text.size() > DocumentImport::TextLimit)
            return false;
    }
    return false;
}

QString textParts(const QByteArray &bytes, const QString &kind)
{
    QXmlStreamReader reader(bytes);
    QString text = QStringLiteral("");
    const bool drawing = kind == QStringLiteral("vsdx");
    const bool odf = kind.startsWith(QStringLiteral("od"));
    while (!reader.atEnd()) {
        reader.readNext();
        if (drawing && reader.isStartElement() && reader.name() == u"Text") {
            text += reader.readElementText(QXmlStreamReader::IncludeChildElements) + u'\n';
        } else if (!drawing && reader.isStartElement() && reader.name() == u"t") {
            // Read actual text nodes; style or field metadata is not document text.
            if (reader.namespaceUri().contains(u"wordprocessingml") || reader.namespaceUri().contains(u"drawingml"))
                text += reader.readElementText();
        } else if (odf && reader.isStartElement() && (reader.name() == u"p" || reader.name() == u"h")
                   && reader.namespaceUri().contains(u":text:")) {
            if (!appendOdfParagraph(reader, text))
                return {};
        } else if (!drawing && reader.isStartElement() && reader.name() == u"tab") {
            text += u'\t';
        } else if (!drawing && ((reader.isStartElement() && (reader.name() == u"br" || reader.name() == u"cr"))
                               || (reader.isEndElement() && reader.name() == u"p"))) {
            text += u'\n';
        }
        if (text.size() > DocumentImport::TextLimit)
            return {};
    }
    return xmlOk(reader) ? text : QString();
}

bool readSharedStrings(const QByteArray &bytes, QStringList &strings)
{
    QXmlStreamReader reader(bytes);
    while (!reader.atEnd()) {
        reader.readNext();
        if (!reader.isStartElement() || reader.name() != u"si")
            continue;
        QString item;
        while (!(reader.isEndElement() && reader.name() == u"si") && !reader.atEnd()) {
            reader.readNext();
            if (reader.isStartElement() && reader.name() == u"t")
                item += reader.readElementText();
            else if (reader.isStartElement() && reader.name() == u"rPh")
                reader.skipCurrentElement();
        }
        strings.append(item);
    }
    return xmlOk(reader);
}

QString sheet(const QByteArray &bytes, const QStringList &shared, bool &valid)
{
    QXmlStreamReader reader(bytes);
    QString text;
    while (!reader.atEnd()) {
        reader.readNext();
        if (!reader.isStartElement() || reader.name() != u"c")
            continue;
        const auto attributes = reader.attributes();
        const QString address = attributes.value(u"r").toString();
        const QString type = attributes.value(u"t").toString();
        QString value, inlineText, formula;
        bool hasFormula = false;
        while (!(reader.isEndElement() && reader.name() == u"c") && !reader.atEnd()) {
            reader.readNext();
            if (!reader.isStartElement())
                continue;
            if (reader.name() == u"v")
                value = reader.readElementText();
            else if (reader.name() == u"f") {
                hasFormula = true;
                formula = reader.readElementText();
            } else if (reader.name() == u"t") {
                inlineText += reader.readElementText();
            }
        }
        if (value.isNull() && inlineText.isNull() && !hasFormula)
            continue;
        if (address.isEmpty())
            return {};
        if (type == QStringLiteral("s")) {
            bool ok = false;
            const auto index = value.toLongLong(&ok);
            if (!ok || index < 0 || index >= shared.size())
                return {};
            value = shared.at(index);
        } else if (type == QStringLiteral("inlineStr")) {
            value = inlineText;
        }
        text += address + u'\t';
        if (hasFormula) {
            text += formula.isEmpty() ? tr("共享或派生公式（请查看原表）") : u'=' + formula;
            if (!value.isEmpty())
                text += u'\t' + tr("缓存值（未重算）") + u' ' + value;
        } else {
            text += value;
        }
        text += u'\n';
        if (text.size() > DocumentImport::TextLimit)
            return {};
    }
    valid = xmlOk(reader);
    return text;
}
}

QString OfficeDocument::htmlText(const QString &html)
{
    using HtmlDocument = std::unique_ptr<lxb_html_document_t, decltype(&lxb_html_document_destroy)>;
    HtmlDocument document(lxb_html_document_create(), lxb_html_document_destroy);
    const QByteArray utf8 = html.toUtf8();
    if (!document || lxb_html_document_parse(document.get(),
            reinterpret_cast<const lxb_char_t *>(utf8.constData()), size_t(utf8.size())) != LXB_STATUS_OK)
        return {};
    auto *body = lxb_html_document_body_element(document.get());
    if (!body)
        return {};
    QByteArray normalized;
    const auto append = [](const lxb_char_t *data, size_t length, void *context) -> lxb_status_t {
        auto &output = *static_cast<QByteArray *>(context);
        constexpr qsizetype ByteLimit = DocumentImport::TextLimit * 4;
        if (length > size_t(ByteLimit - output.size()))
            return LXB_STATUS_ERROR_OVERFLOW;
        output.append(reinterpret_cast<const char *>(data), qsizetype(length));
        return LXB_STATUS_OK;
    };
    if (lxb_html_serialize_tree_cb(lxb_dom_interface_node(body), append, &normalized) != LXB_STATUS_OK)
        return {};
    class LocalHtml final : public QTextDocument
    {
        QVariant loadResource(int, const QUrl &) override { return {}; }
    } converted;
    converted.setHtml(QString::fromUtf8(normalized));
    return converted.toPlainText().remove(QChar::ObjectReplacementCharacter);
}

Result OfficeDocument::read(const QString &snapshot, const QString &suffix)
{
    const bool word = suffix == QStringLiteral("docx") || suffix == QStringLiteral("docm");
    const bool odf = suffix == QStringLiteral("odt") || suffix == QStringLiteral("ods") || suffix == QStringLiteral("odp");
    const bool epub = suffix == QStringLiteral("epub");
    const bool slides = suffix.startsWith(QStringLiteral("ppt"));
    const bool sheets = suffix.startsWith(QStringLiteral("xls"));
    const QString base = slides ? QStringLiteral("ppt/") : sheets ? QStringLiteral("xl/") : QStringLiteral("visio/pages/");
    Parts parts;
    qint64 total = 0;
    const QString archiveError = DocumentArchive::visit(snapshot, [&](const DocumentArchive::Member &member,
                                                                    const DocumentArchive::Read &next) {
        const bool epubPart = member.path.startsWith(QStringLiteral("META-INF/")) || member.path.endsWith(QStringLiteral(".opf"))
            || member.path.endsWith(QStringLiteral(".html")) || member.path.endsWith(QStringLiteral(".xhtml"))
            || member.path.endsWith(QStringLiteral(".htm"));
        if ((epub && !epubPart) || (word && member.path != QStringLiteral("word/document.xml"))
            || (odf && member.path != QStringLiteral("content.xml"))
            || (!epub && !word && !odf && (!member.path.startsWith(base)
                || (!member.path.endsWith(QStringLiteral(".xml")) && !member.path.endsWith(QStringLiteral(".rels"))))))
            return true;
        constexpr qint64 limit = 96 * 1024 * 1024;
        if (member.size > limit - total)
            return false;
        QByteArray buffer;
        QByteArray chunk(64 * 1024, Qt::Uninitialized);
        qint64 count = 0;
        while ((count = next(chunk.data(), chunk.size())) > 0) {
            total += count;
            if (total > limit)
                return false;
            buffer.append(chunk.constData(), count);
        }
        if (count < 0 || (member.size >= 0 && buffer.size() != member.size))
            return false;
        parts.insert(member.path, buffer);
        return true;
    });
    if (!archiveError.isEmpty())
        return {{}, archiveError};
    if (epub)
        return readEpub(parts);
    const QString invalid = tr("Office 文件的正文、页序或引用不完整。");
    if (word || odf) {
        const QString content = textParts(parts.value(word ? QStringLiteral("word/document.xml") : QStringLiteral("content.xml")), suffix);
        return content.trimmed().isEmpty() ? Result{{}, invalid} : Result{content, {}};
    }
    const QString manifest = slides ? QStringLiteral("presentation.xml") : sheets ? QStringLiteral("workbook.xml") : QStringLiteral("pages.xml");
    const auto mapping = relationships(parts.value(base + QStringLiteral("_rels/") + manifest + QStringLiteral(".rels")), base);
    const auto refs = order(parts.value(base + manifest), slides ? u"sldId" : sheets ? u"sheet" : u"Page");
    if (refs.isEmpty() || refs.size() > 10000 || mapping.isEmpty())
        return {{}, invalid};
    QStringList shared;
    if (sheets && mapping.contains(QStringLiteral("#sharedStrings"))
        && !readSharedStrings(parts.value(mapping.value(QStringLiteral("#sharedStrings"))), shared))
        return {{}, invalid};
    QString text;
    bool hasContent = false;
    for (const auto &ref : refs) {
        const QString target = mapping.value(ref.id);
        if (target.isEmpty() || !parts.contains(target))
            return {{}, invalid};
        bool parsed = true;
        const auto bytes = parts.value(target);
        QString body;
        if (sheets) {
            parsed = false;
            body = sheet(bytes, shared, parsed);
        } else {
            body = textParts(bytes, suffix);
            parsed = !body.isNull();
        }
        if (!parsed || body.contains(u'\f') || body.contains(QChar::ReplacementCharacter))
            return {{}, invalid};
        hasContent |= !body.trimmed().isEmpty();
        if (!text.isEmpty())
            text += u'\f';
        if (!ref.name.isEmpty())
            text += markName(ref.name);
        text += body.trimmed().isEmpty() ? tr("（此页没有可提取文字）") : body;
        if (text.size() > DocumentImport::TextLimit)
            return {{}, tr("提取文字超过安全上限。")};
    }
    if (!hasContent)
        return {{}, tr("文件中没有可提取的正文文字。")};
    return {text, {}, int(refs.size())};
}
