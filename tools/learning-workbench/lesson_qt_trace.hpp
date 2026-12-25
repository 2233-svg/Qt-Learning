#pragma once

#include "lesson_trace.hpp"

#include <QBuffer>
#include <QImage>
#include <QPainter>
#include <QJsonDocument>
#include <QJsonObject>
#include <QWidget>

namespace lesson {
// Render this lesson's widget into an image directly. The widget need not be shown.
inline void widget(const std::string& description, QWidget& content,
                   std::source_location source = std::source_location::current())
{
    content.ensurePolished();
    const auto size = content.size().boundedTo(QSize(480, 300));
    QImage image(size, QImage::Format_ARGB32_Premultiplied);
    image.fill(Qt::transparent);
    QPainter painter(&image);
    painter.scale(qreal(size.width()) / content.width(), qreal(size.height()) / content.height());
    content.render(&painter);
    painter.end();

    QByteArray bytes;
    QBuffer buffer(&bytes);
    buffer.open(QIODevice::WriteOnly);
    if (!image.save(&buffer, "PNG"))
        return;
    QJsonObject metadata{{"class", QString::fromLatin1(content.metaObject()->className())},
                         {"name", content.objectName()}, {"width", content.width()},
                         {"height", content.height()}, {"enabled", content.isEnabled()}};
    const auto text = content.property("text");
    if (text.isValid())
        metadata.insert("text", text.toString());
    trace::writeFrame("{\"kind\":\"picture\",\"message\":\"" + trace::escapeJson(description)
                + "\",\"line\":" + std::to_string(source.line())
                + ",\"widget\":" + QJsonDocument(metadata).toJson(QJsonDocument::Compact).toStdString()
                + ",\"png\":\"" + bytes.toBase64().toStdString() + "\"}");
}
} // namespace lesson
