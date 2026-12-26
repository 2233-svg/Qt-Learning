#pragma once

#include "lesson_trace.hpp"

#include <QBuffer>
#include <QImage>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QLayout>
#include <QMetaProperty>
#include <QPainter>
#include <QWidget>
#include <utility>

namespace lesson::detail {
inline QString previewSize(const QSize& size)
{
    return QStringLiteral("%1 × %2").arg(size.width()).arg(size.height());
}

inline void previewObjects(QJsonArray& objects, QObject& object, QWidget& root, int parent = -1)
{
    if (objects.size() >= 80)
        return;
    auto* widget = qobject_cast<QWidget*>(&object);
    auto* layout = qobject_cast<QLayout*>(&object);
    if ((!widget && !layout) || (widget && widget != &root && widget->isWindow()))
        return;

    const auto name = object.objectName().left(120);
    if (widget && widget != &root && name.startsWith(QStringLiteral("qt_"))) {
        for (auto* child : object.children())
            previewObjects(objects, *child, root, parent);
        return;
    }
    const auto type = QString::fromLatin1(object.metaObject()->className());
    const QRect geometry = widget ? widget->geometry() : layout->geometry();
    QPoint position;
    if (widget && widget != &root)
        position = widget->mapTo(&root, QPoint());
    if (layout && layout->parentWidget())
        position = layout->parentWidget()->mapTo(&root, geometry.topLeft());
    const bool visible = widget ? widget->isVisibleTo(&root)
        : layout->parentWidget() && layout->parentWidget()->isVisibleTo(&root);

    QJsonArray properties;
    const auto property = [&properties](const QString& key, const QString& value) {
        properties.append(QJsonArray{key, value.left(180)});
    };
    property("geometry", QStringLiteral("%1, %2 · %3").arg(geometry.x()).arg(geometry.y())
                             .arg(previewSize(geometry.size())));
    property("sizeHint", previewSize(widget ? widget->sizeHint() : layout->sizeHint()));
    if (widget) {
        property("visible", widget->isVisible() ? "true" : "false");
        property("minimumSize", previewSize(widget->minimumSize()));
        property("maximumSize", previewSize(widget->maximumSize()));
        const auto policy = QMetaEnum::fromType<QSizePolicy::Policy>();
        const auto sizePolicy = widget->sizePolicy();
        property("sizePolicy", QStringLiteral("%1 / %2")
                     .arg(QString::fromLatin1(policy.valueToKey(sizePolicy.horizontalPolicy())),
                          QString::fromLatin1(policy.valueToKey(sizePolicy.verticalPolicy()))));
        for (const auto* key : {"windowTitle", "enabled", "text", "plainText", "placeholderText",
                                "checked", "checkable", "down", "readOnly", "value", "minimum", "maximum",
                                "currentIndex", "currentText", "count", "orientation", "alignment",
                                "wordWrap", "focusPolicy", "toolTip", "styleSheet"}) {
            const auto index = object.metaObject()->indexOfProperty(key);
            if (index < 0)
                continue;
            const auto meta = object.metaObject()->property(index);
            const auto value = meta.read(&object);
            const auto text = meta.isFlagType() ? QString::fromLatin1(meta.enumerator().valueToKeys(value.toInt()))
                : meta.isEnumType() ? QString::fromLatin1(meta.enumerator().valueToKey(value.toInt()))
                                    : value.toString();
            if (value.isValid() && (meta.isEnumType() || !text.isEmpty()
                || QByteArrayView(key) == "text" || QByteArrayView(key) == "plainText"))
                property(QString::fromLatin1(key), text);
        }
    } else {
        const auto margins = layout->contentsMargins();
        property("contentsMargins", QStringLiteral("%1, %2, %3, %4").arg(margins.left()).arg(margins.top())
                                         .arg(margins.right()).arg(margins.bottom()));
        property("spacing", QString::number(layout->spacing()));
        property("count", QString::number(layout->count()));
    }

    const int index = static_cast<int>(objects.size());
    objects.append(QJsonObject{{"class", type}, {"name", name}, {"parent", parent},
        {"rect", QJsonArray{position.x(), position.y(), geometry.width(), geometry.height()}},
        {"visible", visible}, {"layout", layout != nullptr}, {"properties", properties}});
    for (auto* child : object.children()) {
        if (objects.size() >= 80)
            break;
        previewObjects(objects, *child, root, index);
    }
}

inline QJsonObject imageFrame(QImage image, QJsonObject frame)
{
    if (image.isNull())
        return {};
    for (;;) {
        QByteArray bytes;
        QBuffer buffer(&bytes);
        if (!buffer.open(QIODevice::WriteOnly) || !image.save(&buffer, "PNG"))
            return {};
        frame.insert("png", QString::fromLatin1(bytes.toBase64()));
        if (QJsonDocument(frame).toJson(QJsonDocument::Compact).size() < 950'000)
            return frame;
        image = image.scaled((image.size() / 2).expandedTo(QSize(1, 1)), Qt::KeepAspectRatio);
        if (image.width() <= 1 || image.height() <= 1)
            return {};
    }
}

inline QJsonObject widgetFrame(QWidget& content, const QString& description, int line = 0)
{
    content.ensurePolished();
    const auto size = content.size();
    if (size.isEmpty())
        return {};
    const QSize maximum(800, 540);
    const auto imageSize = size.expandedTo(maximum) == maximum ? size : size.scaled(maximum, Qt::KeepAspectRatio);
    QImage image(imageSize.expandedTo(QSize(1, 1)), QImage::Format_ARGB32_Premultiplied);
    image.fill(Qt::transparent);
    QPainter painter(&image);
    painter.scale(qreal(image.width()) / size.width(), qreal(image.height()) / size.height());
    content.render(&painter);
    painter.end();

    QJsonArray objects;
    previewObjects(objects, content, content);
    const auto root = objects.first().toObject();
    QJsonObject metadata{{"class", root.value("class")}, {"name", root.value("name")},
        {"width", size.width()}, {"height", size.height()}, {"title", content.windowTitle().left(120)},
        {"enabled", content.isEnabled()}};
    if (const auto value = content.property("text"); value.isValid())
        metadata.insert("text", value.toString().left(180));

    return imageFrame(std::move(image), {{"kind", "picture"}, {"message", description}, {"line", line},
        {"widget", metadata}, {"objects", objects}});
}
} // namespace lesson::detail

namespace lesson {
inline void renderedImage(const QString& description, QImage image, const QString& renderer,
                          QJsonArray properties = {},
                          std::source_location source = std::source_location::current())
{
    const QSize size = image.size();
    properties.prepend(QJsonArray{"renderer", renderer});
    properties.append(QJsonArray{"framebuffer", detail::previewSize(size)});
    auto frame = detail::imageFrame(std::move(image),
        {{"kind", "picture"}, {"message", description}, {"line", int(source.line())},
         {"widget", QJsonObject{{"title", description}, {"width", size.width()}, {"height", size.height()}}},
         {"objects", QJsonArray{QJsonObject{{"class", renderer}, {"name", "framebuffer"}, {"parent", -1},
            {"rect", QJsonArray{0, 0, size.width(), size.height()}}, {"visible", true}, {"properties", properties}}}}});
    if (!frame.isEmpty())
        trace::writeFrame(QJsonDocument(frame).toJson(QJsonDocument::Compact).toStdString());
}

// Record the actual widget and its properties at a particular line of the exercise.
inline void widget(const std::string& description, QWidget& content,
                   std::source_location source = std::source_location::current())
{
    const auto frame = detail::widgetFrame(content, QString::fromStdString(description), source.line());
    if (!frame.isEmpty())
        trace::writeFrame(QJsonDocument(frame).toJson(QJsonDocument::Compact).toStdString());
}
} // namespace lesson
