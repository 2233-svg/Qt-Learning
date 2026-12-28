#pragma once

#include <QString>
#include <QUrl>

namespace LocalCredentials
{
bool available();
QString read(const QUrl &endpoint);
bool write(const QUrl &endpoint, const QString &key);
bool remove(const QUrl &endpoint);
}
