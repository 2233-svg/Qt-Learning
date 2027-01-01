#pragma once

#include <QByteArray>
#include <QString>
#include <functional>
#include <memory>

class QTemporaryDir;

namespace DataMigration
{
using Progress = std::function<void(const QString &)>;
struct Result { bool ok = false; QString message; };
struct RestorePreview {
    Result result;
    std::shared_ptr<QTemporaryDir> staging;
};
QString pendingPath(const QString &data);
QString pendingSettings(const QString &data);
Result exportBundle(const QString &data, const QString &chatDatabase, const QByteArray &settings,
                    const QString &destination, const Progress &progress = {});
Result exportEncryptedBundle(const QString &data, const QString &chatDatabase, const QByteArray &settings,
                             const QString &destination, const QString &password, const Progress &progress = {});
RestorePreview previewRestore(const QString &bundle, const QString &data, const Progress &progress = {});
RestorePreview previewEncryptedRestore(const QString &archive, const QString &data, const QString &password,
                                       const Progress &progress = {});
Result rehearseEncryptedRestore(const QString &archive, const QString &data, const QString &password,
                                const Progress &progress = {});
Result scheduleRestore(const std::shared_ptr<QTemporaryDir> &staging, const QString &data);
Result prepareRestore(const QString &bundle, const QString &data, const Progress &progress = {});
Result activateRestore(const QString &data);
}
