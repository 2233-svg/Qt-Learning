#pragma once

#include <QString>
#include <QStringList>
#include <QVariantList>

// Resolves and validates local profile folders without touching an open
// database. The default profile deliberately keeps the historical data path.
class ProfileManager final
{
public:
    static QString validate(const QString &id);
    static QString directory(const QString &root, const QString &id);
    static QStringList list(const QString &root);
    static QVariantList rows(const QString &root, const QString &active);
    static QString create(const QString &root, const QString &id);
    static bool setLast(const QString &root, const QString &id);
    static bool exists(const QString &root, const QString &id);
    static QString last(const QString &root);
};
