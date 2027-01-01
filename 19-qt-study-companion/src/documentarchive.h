#pragma once

#include <QString>
#include <QList>
#include <functional>

namespace DocumentArchive
{
struct Member {
    QString path;
    qint64 size = -1;
};
struct File {
    QString path;
    QString source;
};

using Read = std::function<qint64(char *, qint64)>;
using Visit = std::function<bool(const Member &, const Read &)>;

// Read regular archive members in order, without extracting paths to the filesystem.
QString visit(const QString &archive, const Visit &visitor);
bool encryptedZipAvailable();
QString writeEncryptedZip(const QString &archive, const QString &password, const QList<File> &files);
QString visitEncryptedZip(const QString &archive, const QString &password, const Visit &visitor);
}
