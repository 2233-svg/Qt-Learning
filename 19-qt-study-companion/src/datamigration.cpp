#include "datamigration.h"
#include "chatdatabasebackup.h"
#include "documentarchive.h"
#include "projectdata.h"

#include <QCryptographicHash>
#include <QDateTime>
#include <QDirIterator>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QMap>
#include <QRegularExpression>
#include <QSet>
#include <QSqlQuery>
#include <QTemporaryDir>
#include <QThread>
#include <QUuid>
#include <optional>

namespace
{
const auto Manifest = QStringLiteral("manifest.json");
const auto Settings = QStringLiteral("migration-settings.json");
const auto Chat = QStringLiteral("studycompanion.sqlite3");
const auto Knowledge = QStringLiteral("knowledge.sqlite3");
const auto Format = QStringLiteral("StudyCompanion-data-v1");
constexpr qint64 ManifestLimit = 64 * 1024 * 1024;

QString tr(const char *message) { return QCoreApplication::translate("DataMigration", message); }
bool canceled() { return QThread::currentThread()->isInterruptionRequested(); }
bool linked(const QFileInfo &file) { return file.isSymLink() || file.isJunction(); }

bool safePath(const QString &relative)
{
    static const QRegularExpression reserved(QStringLiteral(R"(^(?:con|prn|aux|nul|com[0-9¹²³]|lpt[0-9¹²³])(?:\.|$))"),
                                             QRegularExpression::CaseInsensitiveOption);
    static const QRegularExpression invalid(QStringLiteral(R"([<>:"\\|?*\x00-\x1f])"));
    if (relative.isEmpty() || relative.size() > 4096 || relative.contains(invalid))
        return false;
    for (const auto &part : relative.split(u'/')) {
        if (part.isEmpty() || part.endsWith(u'.') || part.endsWith(u' ') || reserved.match(part).hasMatch())
            return false;
    }
    return true;
}

bool inside(const QString &child, const QString &parent)
{
    const QString path = QDir::cleanPath(child);
    const QString root = QDir::cleanPath(parent);
    return path.compare(root, Qt::CaseInsensitive) == 0 || path.startsWith(root + u'/', Qt::CaseInsensitive);
}

QByteArray readLimited(const QString &path, qint64 limit)
{
    QFile file(path);
    if (linked(QFileInfo(path)) || !file.open(QIODevice::ReadOnly) || file.size() > limit)
        return {};
    const auto data = file.read(limit + 1);
    return data.size() <= limit && file.error() == QFileDevice::NoError ? data : QByteArray{};
}

bool writeFile(const QString &path, const QByteArray &bytes)
{
    QSaveFile file(path);
    return file.open(QIODevice::WriteOnly) && file.write(bytes) == bytes.size() && file.commit();
}

struct Connection {
    QString name = QUuid::createUuid().toString();
    QSqlDatabase db = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), name);
    ~Connection() { db = {}; QSqlDatabase::removeDatabase(name); }
    bool open(const QString &file)
    {
        db.setConnectOptions(QStringLiteral("QSQLITE_OPEN_READONLY;QSQLITE_BUSY_TIMEOUT=3000"));
        db.setDatabaseName(file);
        return QFileInfo(file).isFile() && !linked(QFileInfo(file)) && db.open();
    }
};

bool snapshot(const QString &source, const QString &target)
{
    Connection connection;
    return connection.open(source) && ChatDatabaseBackup::save(connection.db, target);
}

bool validDatabase(const QString &path, bool knowledge)
{
    Connection connection;
    if (!connection.open(path))
        return false;
    QSqlQuery query(connection.db);
    if (!query.exec(QStringLiteral("PRAGMA quick_check")) || !query.next()
        || query.value(0).toString() != QStringLiteral("ok") || query.next())
        return false;
    return query.exec(knowledge ? QStringLiteral("SELECT b.id,d.id FROM blocks b,documents d LIMIT 0")
                                : QStringLiteral("SELECT m.text,c.context_json FROM chat_messages m,conversations c LIMIT 0"));
}

std::optional<QJsonObject> fileEntry(const QString &source, const QString &relative, const QString &target = {})
{
    const QFileInfo before(source);
    QFile input(source);
    QSaveFile output(target);
    if (!before.isFile() || linked(before) || !input.open(QIODevice::ReadOnly))
        return std::nullopt;
    if (!target.isEmpty() && (!QDir().mkpath(QFileInfo(target).absolutePath()) || !output.open(QIODevice::WriteOnly)))
        return std::nullopt;
    QCryptographicHash digest(QCryptographicHash::Sha256);
    qint64 copied = 0;
    while (!input.atEnd() && !canceled()) {
        const auto bytes = input.read(1024 * 1024);
        if (bytes.isEmpty() || (!target.isEmpty() && output.write(bytes) != bytes.size()))
            return std::nullopt;
        digest.addData(bytes);
        copied += bytes.size();
    }
    const QFileInfo after(source);
    if (canceled() || input.error() != QFileDevice::NoError || copied != before.size()
        || after.size() != before.size() || after.lastModified() != before.lastModified()
        || (!target.isEmpty() && !output.commit()))
        return std::nullopt;
    return QJsonObject{{QStringLiteral("path"), relative}, {QStringLiteral("bytes"), QString::number(copied)},
                       {QStringLiteral("sha256"), QString::fromLatin1(digest.result().toHex())}};
}

bool regularPath(const QDir &root, const QString &relative)
{
    QDir path = root;
    const auto parts = relative.split(u'/');
    for (qsizetype index = 0; index < parts.size(); ++index) {
        const QFileInfo part(path.filePath(parts.at(index)));
        if (linked(part) || (index + 1 == parts.size() ? !part.isFile() : !part.isDir()))
            return false;
        path.setPath(part.absoluteFilePath());
    }
    return true;
}

QString previousPath(const QString &data) { return data + QStringLiteral(".before-migration"); }
bool exists(const QString &path) { const QFileInfo info(path); return info.exists() || linked(info); }

DataMigration::Result verifyBundle(const QDir &source, const QDir &destination)
{
    const auto manifest = QJsonDocument::fromJson(readLimited(source.filePath(Manifest), ManifestLimit)).object();
    const auto files = manifest.value(QStringLiteral("files")).toArray();
    if (manifest.value(QStringLiteral("format")).toString() != Format || files.size() < 3)
        return {false, tr("迁移清单无效，请选择完整的桌宠迁移备份目录。")};
    QSet<QString> seen;
    QMap<QString, int> assets;
    for (const auto &item : files) {
        const auto entry = item.toObject();
        const auto relative = entry.value(QStringLiteral("path")).toString();
        const auto key = relative.toCaseFolded();
        if (canceled() || !safePath(relative) || seen.contains(key) || key == Manifest.toCaseFolded()
            || key.startsWith(Chat + u'-') || key.startsWith(Knowledge + u'-')
            || !regularPath(source, relative))
            return {false, tr("备份路径无效、重名或已取消：%1").arg(relative)};
        const auto copied = fileEntry(source.filePath(relative), relative,
                                      source == destination ? QString() : destination.filePath(relative));
        if (!copied || *copied != entry)
            return {false, tr("备份校验未通过，文件缺失、内容不符或无法写入：%1").arg(relative)};
        seen.insert(key);
        if (key != Chat && key != Knowledge && key != Settings)
            ++assets[relative.section(u'/', 0, 0)];
    }
    const auto settings = QJsonDocument::fromJson(readLimited(destination.filePath(Settings), 4 * 1024 * 1024)).object();
    if (!seen.contains(Chat) || !seen.contains(Knowledge) || !seen.contains(Settings)
        || !settings.value(QStringLiteral("settings")).isObject()
        || settings.value(QStringLiteral("format")).toString() != QStringLiteral("StudyCompanion-settings-v1")
        || !validDatabase(destination.filePath(Chat), false) || !validDatabase(destination.filePath(Knowledge), true))
        return {false, tr("备份中的设置或数据库校验失败，当前数据未更换。")};
    const auto created = QDateTime::fromString(manifest.value(QStringLiteral("created_at")).toString(), Qt::ISODate);
    QStringList sections;
    for (auto item = assets.cbegin(); item != assets.cend(); ++item)
        sections.append(tr("%1（%2 个文件）").arg(item.key().left(120)).arg(item.value()));
    const auto timestamp = created.isValid() ? created.toLocalTime().toString(QStringLiteral("yyyy-MM-dd HH:mm"))
        : tr("旧版备份，未记录");
    const QString assetsSummary = sections.isEmpty() ? QString()
        : tr("\n其他数据（%1 个文件）\n%2").arg(files.size() - 3)
            .arg(sections.mid(0, 8).join(QStringLiteral("、"))
                 + (sections.size() > 8 ? tr("等 %1 项").arg(sections.size()) : QString()));
    return {true, tr("备份时间  %1\n已校验 %2 个文件，含聊天、知识库和设置。%3")
        .arg(timestamp).arg(files.size()).arg(assetsSummary)};
}
}

QString DataMigration::pendingPath(const QString &data) { return data + QStringLiteral(".migration-pending"); }
QString DataMigration::pendingSettings(const QString &data) { return QDir(data).filePath(Settings); }

DataMigration::Result DataMigration::exportBundle(const QString &data, const QString &chatDatabase,
                                                  const QByteArray &settings, const QString &destination,
                                                  const Progress &progress)
{
    const QFileInfo dest(destination), root(data);
    const QString parent = QFileInfo(dest.absolutePath()).canonicalFilePath();
    const QString canonicalRoot = root.canonicalFilePath();
    if (data.isEmpty() || canonicalRoot.isEmpty() || linked(root) || parent.isEmpty() || exists(destination)
        || inside(QDir(parent).filePath(dest.fileName()), canonicalRoot))
        return {false, tr("请选择数据目录之外的新备份位置。")};
    QTemporaryDir stage(QDir(parent).filePath(QStringLiteral("StudyCompanion-backup-XXXXXX")));
    if (!stage.isValid())
        return {false, tr("无法在目标位置创建备份目录。")};
    if (progress)
        progress(tr("正在生成聊天与知识库快照…"));
    const QDir source(canonicalRoot);
    if (!snapshot(chatDatabase, stage.filePath(Chat)) || !snapshot(source.filePath(Knowledge), stage.filePath(Knowledge))
        || !validDatabase(stage.filePath(Chat), false) || !validDatabase(stage.filePath(Knowledge), true)
        || !writeFile(stage.filePath(Settings), settings))
        return {false, tr("无法生成或校验数据库快照，本次备份未发布。")};

    QJsonArray entries;
    QSet<QString> paths;
    for (const auto &name : {Chat, Knowledge, Settings}) {
        const auto entry = fileEntry(stage.filePath(name), name);
        if (!entry)
            return {false, tr("无法校验备份文件 %1。").arg(name)};
        entries.append(*entry);
        paths.insert(name);
    }
    if (progress)
        progress(tr("正在复制并校验个人素材、训练文件和会话…"));
    QDirIterator files(canonicalRoot, QDir::AllEntries | QDir::Hidden | QDir::System | QDir::NoDotAndDotDot,
                       QDirIterator::Subdirectories);
    while (!canceled() && files.hasNext()) {
        files.next();
        const QFileInfo file = files.fileInfo();
        const QString relative = source.relativeFilePath(file.absoluteFilePath());
        const auto key = relative.toCaseFolded();
        const bool ideTransient = key == QStringLiteral("cpp-ide/profile/coder.json")
            || key.startsWith(QStringLiteral("cpp-ide/profile/logs/"))
            || key.startsWith(QStringLiteral("cpp-ide/profile/cachedprofilesdata/"));
        if (key.section(u'/', 0, 0) == QStringLiteral("backups") || key == Settings || key == Manifest
            || key == QStringLiteral("studycompanion.ini") || key == QStringLiteral("studycompanion.ini.lock")
            || key == Chat || key == Knowledge || key.startsWith(Chat + u'-') || key.startsWith(Knowledge + u'-')
            || ideTransient)
            continue;
        if (linked(file) || !file.isReadable() || !safePath(relative) || (!file.isDir() && !file.isFile()))
            return {false, tr("无法安全迁移此路径：%1").arg(relative)};
        if (file.isDir())
            continue;
        if (paths.contains(key))
            return {false, tr("备份内存在重名路径：%1").arg(relative)};
        const auto copied = fileEntry(file.absoluteFilePath(), relative, stage.filePath(relative));
        if (!copied)
            return {false, tr("读取中断、文件发生变化或无法写入：%1").arg(relative)};
        paths.insert(key);
        entries.append(*copied);
    }
    const auto manifest = QJsonDocument(QJsonObject{{QStringLiteral("format"), Format},
                                                    {QStringLiteral("created_at"), QDateTime::currentDateTimeUtc().toString(Qt::ISODate)},
                                                    {QStringLiteral("files"), entries}}).toJson(QJsonDocument::Compact);
    if (canceled() || manifest.size() > ManifestLimit || !writeFile(stage.filePath(Manifest), manifest)
        || !QDir().rename(stage.path(), dest.absoluteFilePath()))
        return {false, tr("备份未完成，目标目录未发布。")};
    stage.setAutoRemove(false);
    return {true, tr("已导出并校验 %1 个文件。将整个目录复制到新电脑：%2")
                      .arg(entries.size()).arg(QDir::toNativeSeparators(dest.absoluteFilePath()))};
}

DataMigration::Result DataMigration::exportEncryptedBundle(const QString &data, const QString &chatDatabase,
    const QByteArray &settings, const QString &destination, const QString &password, const Progress &progress)
{
    const QFileInfo target(destination);
    const auto parent = QFileInfo(target.absolutePath()).canonicalFilePath();
    const auto root = QFileInfo(data).canonicalFilePath();
    if (destination.isEmpty() || exists(destination) || parent.isEmpty() || root.isEmpty()
        || inside(QDir(parent).filePath(target.fileName()), root) || password.isEmpty()
        || !DocumentArchive::encryptedZipAvailable())
        return {false, tr("请选择数据目录之外的新备份文件，并确认系统支持加密备份。")};
    QTemporaryDir scratch(QDir(QFileInfo(data).absolutePath()).filePath(QStringLiteral("StudyCompanion-backup-XXXXXX")));
    if (!scratch.isValid())
        return {false, tr("无法在数据磁盘创建加密备份暂存目录。")};
    const QString bundle = scratch.filePath(QStringLiteral("bundle"));
    const auto snapshot = exportBundle(data, chatDatabase, settings, bundle, progress);
    if (!snapshot.ok)
        return snapshot;
    const QDir source(bundle);
    const auto manifestPath = source.filePath(Manifest);
    const auto manifest = QJsonDocument::fromJson(readLimited(manifestPath, ManifestLimit)).object();
    const auto entries = manifest.value(QStringLiteral("files")).toArray();
    if (entries.size() < 3 || entries.size() >= 199999)
        return {false, tr("备份清单为空或超过最大文件数。")};
    QList<DocumentArchive::File> files{{Manifest, manifestPath}};
    files.reserve(entries.size() + 1);
    for (qsizetype i = 0; i < entries.size(); ++i)
        files.append({QString::number(i), source.filePath(entries.at(i).toObject().value(QStringLiteral("path")).toString())});
    if (progress)
        progress(tr("正在加密聊天、资料与设置备份…"));
    const auto error = DocumentArchive::writeEncryptedZip(destination, password, files);
    return error.isEmpty() ? Result{true, tr("加密备份已保存到 %1").arg(QDir::toNativeSeparators(destination))}
                           : Result{false, error};
}

DataMigration::RestorePreview DataMigration::previewRestore(const QString &bundle, const QString &data,
                                                            const Progress &progress)
{
    const QFileInfo input(bundle), target(data);
    if (bundle.isEmpty() || data.isEmpty() || !input.isDir() || linked(input) || linked(target)
        || inside(input.canonicalFilePath(), target.absoluteFilePath()) || exists(pendingPath(data)))
        return {{false, tr("请选择数据目录之外的迁移备份，并先完成已有的恢复任务。")}, {}};
    auto stage = std::make_shared<QTemporaryDir>(
        QDir(target.absolutePath()).filePath(QStringLiteral("StudyCompanion-restore-XXXXXX")));
    if (!stage->isValid())
        return {{false, tr("无法在数据目录所在磁盘创建恢复暂存目录。")}, {}};
    if (progress)
        progress(tr("正在逐文件校验迁移备份…"));
    const auto checked = verifyBundle(QDir(input.canonicalFilePath()), QDir(stage->path()));
    if (!checked.ok)
        return {checked, {}};
    if (canceled())
        return {{false, tr("已取消迁移校验。")}, {}};
    return {{true, checked.message + tr("\n备份位置  %1\n恢复前的数据将保存在 %2")
        .arg(QDir::toNativeSeparators(input.absoluteFilePath()), QDir::toNativeSeparators(previousPath(data)))}, stage};
}

DataMigration::RestorePreview DataMigration::previewEncryptedRestore(const QString &archive, const QString &data,
    const QString &password, const Progress &progress)
{
    const QFileInfo input(archive), target(data);
    if (archive.isEmpty() || data.isEmpty() || !input.isFile() || linked(input) || linked(target) || password.isEmpty()
        || inside(input.canonicalFilePath(), target.absoluteFilePath()) || exists(pendingPath(data)))
        return {{false, tr("加密备份文件或密码无效，或已有待完成的恢复任务。")}, {}};
    auto stage = std::make_shared<QTemporaryDir>(
        QDir(target.absolutePath()).filePath(QStringLiteral("StudyCompanion-restore-XXXXXX")));
    if (!stage->isValid())
        return {{false, tr("无法创建解密恢复暂存目录。")}, {}};
    if (progress)
        progress(tr("正在解密备份并逐文件校验…"));

    QJsonArray entries;
    QSet<QString> paths;
    qsizetype index = -1;
    const auto error = DocumentArchive::visitEncryptedZip(archive, password,
        [&](const DocumentArchive::Member &member, const DocumentArchive::Read &read) {
        QString relative = Manifest;
        if (index < 0) {
            if (member.path != Manifest || member.size < 1 || member.size > ManifestLimit)
                return false;
        } else {
            if (index >= entries.size() || member.path != QString::number(index))
                return false;
            const auto entry = entries.at(index).toObject();
            relative = entry.value(QStringLiteral("path")).toString();
            const auto key = relative.toCaseFolded();
            bool valid = false;
            const auto expected = entry.value(QStringLiteral("bytes")).toString().toLongLong(&valid);
            if (!safePath(relative) || key == Manifest || paths.contains(key) || !valid || expected < 0 || expected != member.size)
                return false;
            paths.insert(key);
        }
        const QString file = stage->filePath(relative);
        QSaveFile output(file);
        if (!QDir().mkpath(QFileInfo(file).absolutePath()) || !output.open(QIODevice::WriteOnly))
            return false;
        QByteArray buffer(1024 * 1024, Qt::Uninitialized);
        qint64 remaining = member.size;
        while (remaining > 0 && !canceled()) {
            const auto count = read(buffer.data(), qMin<qint64>(buffer.size(), remaining));
            if (count <= 0 || output.write(buffer.constData(), count) != count)
                return false;
            remaining -= count;
        }
        if (remaining || read(buffer.data(), 1) != 0 || !output.commit())
            return false;
        if (index < 0) {
            const auto manifest = QJsonDocument::fromJson(readLimited(file, ManifestLimit)).object();
            entries = manifest.value(QStringLiteral("files")).toArray();
            if (manifest.value(QStringLiteral("format")).toString() != Format || entries.size() < 3)
                return false;
        }
        ++index;
        return true;
    });
    if (!error.isEmpty() || index != entries.size())
        return {{false, tr("无法解密或校验加密备份。请检查密码、备份文件和可用磁盘空间。")}, {}};
    const QDir extracted(stage->path());
    const auto checked = verifyBundle(extracted, extracted);
    if (!checked.ok || !QFile::remove(stage->filePath(Manifest)))
        return {checked.ok ? Result{false, tr("无法完成备份校验。")}: checked, {}};
    return {{true, checked.message + tr("\n备份位置  %1\n恢复前的数据将保存在 %2")
        .arg(QDir::toNativeSeparators(input.absoluteFilePath()), QDir::toNativeSeparators(previousPath(data)))}, stage};
}

DataMigration::Result DataMigration::rehearseEncryptedRestore(const QString &archive, const QString &data,
    const QString &password, const Progress &progress)
{
    QTemporaryDir sandbox(QDir(QFileInfo(data).absolutePath()).filePath(QStringLiteral("StudyCompanion-restore-XXXXXX")));
    if (!sandbox.isValid())
        return {false, tr("无法创建恢复演练目录。")};
    const auto recoveryData = sandbox.filePath(QStringLiteral("data"));
    const auto preview = previewEncryptedRestore(archive, recoveryData, password, progress);
    if (!preview.result.ok)
        return preview.result;
    const auto scheduled = scheduleRestore(preview.staging, recoveryData);
    if (!scheduled.ok)
        return scheduled;
    const auto restored = activateRestore(recoveryData);
    if (!restored.ok)
        return restored;
    const QDir recovered(recoveryData);
    if (!validDatabase(recovered.filePath(Chat), false) || !validDatabase(recovered.filePath(Knowledge), true))
        return {false, tr("恢复演练未通过，隔离副本中的数据库无法正常打开。")};
    return {true, tr("恢复演练完成。已在隔离目录验证备份、恢复聊天与知识库并打开两份数据库。")};
}

DataMigration::Result DataMigration::scheduleRestore(const std::shared_ptr<QTemporaryDir> &staging, const QString &data)
{
    if (!staging || canceled() || exists(pendingPath(data)) || linked(QFileInfo(data))
        || !QDir().rename(staging->path(), pendingPath(data)))
        return {false, tr("无法登记恢复任务，当前数据未更换。")};
    staging->setAutoRemove(false);
    return {true, tr("恢复已确认。退出并重新打开桌宠即可启用备份。")};
}

DataMigration::Result DataMigration::prepareRestore(const QString &bundle, const QString &data, const Progress &progress)
{
    const auto preview = previewRestore(bundle, data, progress);
    return preview.result.ok ? scheduleRestore(preview.staging, data) : preview.result;
}

DataMigration::Result DataMigration::activateRestore(const QString &data)
{
    const QString pending = pendingPath(data);
    const QString previous = previousPath(data);
    if (!exists(pending)) {
        if (!exists(data) && QFileInfo(previous).isDir() && !linked(QFileInfo(previous))
            && !QDir().rename(previous, data))
            return {false, tr("无法恢复原数据目录，请检查磁盘权限后重试。")};
        return {true, {}};
    }
    if (!QFileInfo(pending).isDir() || linked(QFileInfo(pending)) || linked(QFileInfo(data)))
        return {false, tr("待恢复目录无效，程序已停止启动以保护当前数据。")};
    // The bundle was fully verified as it was copied to this local staging directory.
    if (!QFileInfo(pendingSettings(pending)).isFile())
        return {false, tr("待恢复目录缺少设置文件，原数据已保留。")};
    const bool hasData = exists(data);
    if (hasData && exists(previous)) {
        const QString archive = previous + u'-' + QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss"))
            + u'-' + QUuid::createUuid().toString(QUuid::Id128).left(8);
        if (!QFileInfo(previous).isDir() || linked(QFileInfo(previous)) || !QDir().rename(previous, archive))
            return {false, tr("无法保留上一次迁移前的数据目录，当前数据未被更换。")};
    }
    if (hasData && (!QFileInfo(data).isDir() || !QDir().rename(data, previous)))
        return {false, tr("无法保留原数据目录，请确认旧桌宠实例已退出且磁盘可写。")};
    if (QDir().rename(pending, data))
        return {true, tr("迁移数据已恢复。原数据目录（如有）：%1").arg(QDir::toNativeSeparators(previous))};
    if (hasData && !QDir().rename(previous, data))
        return {false, tr("恢复未完成，原数据保存在 %1。请检查目录权限。").arg(QDir::toNativeSeparators(previous))};
    return {false, tr("无法启用已校验的迁移数据，原数据目录已保留。")};
}
