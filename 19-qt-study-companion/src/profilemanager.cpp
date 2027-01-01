#include "profilemanager.h"
#include "projectdata.h"

#include <QDir>
#include <QFileInfo>
#include <QSaveFile>

#include <algorithm>

QString ProfileManager::validate(const QString &id)
{
    const QString clean = id.trimmed();
    if (!ProjectData::validProfileId(clean))
        return {};
    return clean;
}

QString ProfileManager::directory(const QString &root, const QString &id)
{
    const QString clean = validate(id);
    return clean.isEmpty() ? QString() : ProjectData::profileDataDirectory(root, clean);
}

bool ProfileManager::exists(const QString &root, const QString &id)
{
    const QString clean = validate(id);
    if (clean.isEmpty())
        return false;
    if (clean == QStringLiteral("default"))
        return QDir(root).exists();
    return QFileInfo(directory(root, clean)).isDir();
}

QStringList ProfileManager::list(const QString &root)
{
    QStringList profiles{QStringLiteral("default")};
    const QDir parent(QDir(root).filePath(QStringLiteral("profiles")));
    const auto entries = parent.entryList(QDir::Dirs | QDir::NoDotAndDotDot, QDir::Name | QDir::IgnoreCase);
    for (const QString &entry : entries) {
        const QString clean = validate(entry);
        if (!clean.isEmpty() && clean != QStringLiteral("default") && !profiles.contains(clean, Qt::CaseInsensitive))
            profiles.append(clean);
    }
    std::sort(profiles.begin() + 1, profiles.end(), [](const QString &left, const QString &right) {
        return left.compare(right, Qt::CaseInsensitive) < 0;
    });
    return profiles;
}

QVariantList ProfileManager::rows(const QString &root, const QString &active)
{
    QVariantList result;
    for (const QString &id : list(root)) {
        result.append(QVariantMap{{QStringLiteral("id"), id},
            {QStringLiteral("label"), id == QStringLiteral("default") ? QStringLiteral("默认用户") : id},
            {QStringLiteral("active"), id == active}});
    }
    return result;
}

QString ProfileManager::create(const QString &root, const QString &id)
{
    const QString clean = validate(id);
    if (clean.isEmpty())
        return QStringLiteral("配置名称只能使用 1–32 位英文字母、数字、下划线或连字符，且不能使用系统保留名称。");
    if (clean == QStringLiteral("default") || exists(root, clean))
        return QStringLiteral("这个配置已经存在。");
    if (!QDir().mkpath(directory(root, clean)))
        return QStringLiteral("无法创建配置目录，请检查数据目录权限。");
    return {};
}

bool ProfileManager::setLast(const QString &root, const QString &id)
{
    const QString clean = validate(id);
    if (clean.isEmpty() || !exists(root, clean))
        return false;
    QSaveFile marker(QDir(root).filePath(QStringLiteral(".active-profile")));
    return marker.open(QIODevice::WriteOnly | QIODevice::Truncate)
        && marker.write(clean.toUtf8()) == clean.size() && marker.commit();
}

QString ProfileManager::last(const QString &root)
{
    const QString value = ProjectData::lastProfile(root);
    return exists(root, value) ? value : QStringLiteral("default");
}
