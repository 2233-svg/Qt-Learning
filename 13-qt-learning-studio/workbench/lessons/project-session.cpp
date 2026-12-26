#include "project-session.hpp"
#include <QFile>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSaveFile>

bool StudioSession::send(QString input)
{
    input = input.trimmed();
    if (pending || input.isEmpty())
        return false;
    messages.append("用户：" + input);
    ++generation;
    pending = true;
    return true;
}

void StudioSession::finish(int request)
{
    if (!pending || request != generation)
        return;
    messages.append("练习助手：已收到本地请求");
    pending = false;
}

void StudioSession::cancel()
{
    ++generation;
    pending = false;
}

bool StudioSession::save(const QString& path) const
{
    const QJsonDocument document(QJsonObject{{"version", 1}, {"messages", QJsonArray::fromStringList(messages)}});
    const auto bytes = document.toJson();
    QSaveFile file(path);
    return file.open(QIODevice::WriteOnly) && file.write(bytes) == bytes.size() && file.commit();
}

bool StudioSession::load(const QString& path)
{
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly))
        return false;
    const auto object = QJsonDocument::fromJson(file.readAll()).object();
    if (object.value("version").toInt() != 1 || !object.value("messages").isArray())
        return false;
    QStringList restored;
    for (const auto& value : object.value("messages").toArray()) {
        if (!value.isString())
            return false;
        restored.append(value.toString());
    }
    messages = restored;
    cancel();
    return true;
}
