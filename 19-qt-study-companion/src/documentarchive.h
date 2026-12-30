#pragma once

#include <QString>
#include <functional>

namespace DocumentArchive
{
struct Member {
    QString path;
    qint64 size = -1;
};

using Read = std::function<qint64(char *, qint64)>;
using Visit = std::function<bool(const Member &, const Read &)>;

// Read regular archive members in order, without extracting paths to the filesystem.
QString visit(const QString &archive, const Visit &visitor);
}
