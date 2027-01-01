#pragma once

#include <QString>
#include <QUrl>

namespace LocalCredentials
{
bool available();
QString read(const QUrl &endpoint);
bool write(const QUrl &endpoint, const QString &key);
bool remove(const QUrl &endpoint);
QString backupPassword(const QString &profile);
bool saveBackupPassword(const QString &profile, const QString &password);
}
