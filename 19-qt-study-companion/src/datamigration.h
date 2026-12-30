#pragma once

#include <QByteArray>
#include <QString>
#include <functional>

namespace DataMigration
{
using Progress = std::function<void(const QString &)>;
struct Result { bool ok = false; QString message; };
QString pendingPath(const QString &data);
QString pendingSettings(const QString &data);
Result exportBundle(const QString &data, const QString &chatDatabase, const QByteArray &settings,
                    const QString &destination, const Progress &progress = {});
Result prepareRestore(const QString &bundle, const QString &data, const Progress &progress = {});
Result activateRestore(const QString &data);
}
