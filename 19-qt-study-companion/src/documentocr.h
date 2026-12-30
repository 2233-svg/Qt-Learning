#pragma once

#include <QStringList>

namespace DocumentOcr
{
struct Result { QStringList pages; QString error; };
Result read(const QString &file);
}
