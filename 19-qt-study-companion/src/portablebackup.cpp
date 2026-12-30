#include "studycompanion.h"
#include "projectdata.h"

#include <QDirIterator>
#include <QFile>
#include <QFileDialog>
#include <QFileInfo>
#include <QJsonDocument>
#include <QRegularExpression>
#include <QSaveFile>
#include <QSqlQuery>
#include <QTemporaryDir>

namespace
{
const auto SettingsFormat = QStringLiteral("StudyCompanion-settings-v1");

QStringList portableSettingKeys(const QJsonObject &profiles)
{
    QStringList keys{
        QStringLiteral("model/baseUrl"), QStringLiteral("model/name"),
        QStringLiteral("model/providers"), QStringLiteral("model/reasoningEffort"),
        QStringLiteral("model/showReasoning"), QStringLiteral("pet/preset"),
        QStringLiteral("pet/importedAvatar"), QStringLiteral("pet/alwaysOnTop"),
        QStringLiteral("pet/gameCompanionMode"), QStringLiteral("pet/sizePercent"),
        QStringLiteral("voice/autoSpeak"), QStringLiteral("voice/volume"),
        QStringLiteral("focus/minutes"), QStringLiteral("agent/sandboxMode"),
        QStringLiteral("learning/quiet"), QStringLiteral("learning/localOnly"), QStringLiteral("learning/prompts")};
    for (auto profile = profiles.constBegin(); profile != profiles.constEnd(); ++profile) {
        keys << QStringLiteral("characters/%1/persona").arg(profile.key())
             << QStringLiteral("agent/memory/") + profile.key();
    }
    return keys;
}

QString withoutCredentials(QString value, const QString &key)
{
    if (!key.isEmpty())
        value.replace(key, QStringLiteral("••••"));
    static const QRegularExpression token(QStringLiteral(R"(sk-[A-Za-z0-9_-]{12,})"));
    return value.replace(token, QStringLiteral("••••"));
}

QJsonValue portableSetting(const QString &key, const QJsonValue &value, const QString &apiKey)
{
    if (key == QStringLiteral("model/providers")) {
        if (!value.isArray())
            return QJsonValue::Undefined;
        QJsonArray providers;
        for (const auto &entry : value.toArray()) {
            const auto provider = entry.toObject();
            const auto name = withoutCredentials(provider.value(QStringLiteral("name")).toString(), apiKey);
            const auto address = withoutCredentials(provider.value(QStringLiteral("baseUrl")).toString(), apiKey);
            const auto model = withoutCredentials(provider.value(QStringLiteral("model")).toString(), apiKey);
            if (!name.isEmpty() && !model.isEmpty() && !ModelClient::endpointFor(address).isEmpty())
                providers.append(QJsonObject{{QStringLiteral("name"), name},
                                             {QStringLiteral("baseUrl"), address},
                                             {QStringLiteral("model"), model}});
        }
        return providers;
    }
    if (key.startsWith(QStringLiteral("agent/memory/"))) {
        if (!value.isArray())
            return QJsonValue::Undefined;
        QJsonArray memories;
        for (const auto &entry : value.toArray()) {
            const auto memory = withoutCredentials(entry.toString().left(220), apiKey);
            if (!memory.isEmpty())
                memories.append(memory);
            if (memories.size() == 24)
                break;
        }
        return memories;
    }
    if (key == QStringLiteral("model/showReasoning") || key == QStringLiteral("pet/alwaysOnTop")
        || key == QStringLiteral("pet/gameCompanionMode") || key == QStringLiteral("voice/autoSpeak")
        || key == QStringLiteral("learning/quiet") || key == QStringLiteral("learning/localOnly")
        || key == QStringLiteral("learning/prompts")) {
        if (value.isBool())
            return value;
        const QString text = value.toString().toLower();
        if (text == QStringLiteral("true") || text == QStringLiteral("false"))
            return QJsonValue(text == QStringLiteral("true"));
        return QJsonValue::Undefined;
    }
    if (key == QStringLiteral("pet/sizePercent") || key == QStringLiteral("voice/volume")
        || key == QStringLiteral("focus/minutes")) {
        if (value.isDouble())
            return value;
        bool valid = false;
        const int number = value.toString().toInt(&valid);
        return valid ? QJsonValue(number) : QJsonValue::Undefined;
    }
    if (!value.isString())
        return QJsonValue::Undefined;
    const auto text = withoutCredentials(value.toString(), apiKey);
    if (key == QStringLiteral("model/baseUrl") && ModelClient::endpointFor(text).isEmpty())
        return QJsonValue::Undefined;
    if ((key == QStringLiteral("pet/preset") || key == QStringLiteral("pet/importedAvatar"))
        && QFileInfo(text).fileName() != text)
        return QJsonValue::Undefined;
    return text;
}

QString backupDirectory()
{
    const QString root = ProjectData::persistentDataDirectory();
    const QString path = root.isEmpty() ? QString() : QDir(root).filePath(QStringLiteral("backups"));
    if (!path.isEmpty() && QDir().mkpath(path))
        return path;
    return QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
}

bool copyToSavedFile(const QString &source, const QString &destination)
{
    QFile input(source);
    QSaveFile output(destination);
    if (!input.open(QIODevice::ReadOnly) || !output.open(QIODevice::WriteOnly))
        return false;
    while (!input.atEnd()) {
        const auto chunk = input.read(256 * 1024);
        if (chunk.isEmpty() || output.write(chunk) != chunk.size())
            return false;
    }
    return output.commit();
}

bool saveDatabaseSnapshot(const QSqlDatabase &database, const QString &path)
{
    QTemporaryDir staging;
    if (!staging.isValid())
        return false;
    const QString snapshot = staging.filePath(QStringLiteral("chat.sqlite3"));
    QSqlQuery query(database);
    if (!query.prepare(QStringLiteral("VACUUM INTO ?")))
        return false;
    query.addBindValue(snapshot);
    return query.exec() && copyToSavedFile(snapshot, path);
}
}

QString StudyCompanion::exportSettingsBackup()
{
    const QString suggested = QDir(backupDirectory()).filePath(QStringLiteral("StudyCompanion-settings.json"));
    const QString path = QFileDialog::getSaveFileName(nullptr, tr("导出桌宠设置"), suggested,
                                                      tr("JSON 文件 (*.json)"));
    if (path.isEmpty())
        return {};

    QJsonObject settings;
    for (const QString &key : portableSettingKeys(m_profiles)) {
        const auto value = portableSetting(key, QJsonValue::fromVariant(m_settings.value(key)), m_apiKey);
        if (!value.isUndefined())
            settings.insert(key, value);
    }
    const QJsonObject backup{{QStringLiteral("format"), SettingsFormat}, {QStringLiteral("settings"), settings}};
    const auto data = QJsonDocument(backup).toJson();
    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly) || file.write(data) != data.size() || !file.commit())
        return tr("无法保存设置备份，请检查文件位置。");
    return tr("设置已导出到 %1").arg(QDir::toNativeSeparators(path));
}

QString StudyCompanion::importSettingsBackup()
{
    if (busy())
        return tr("请等当前任务完成后再导入设置。");
    const QString path = QFileDialog::getOpenFileName(nullptr, tr("导入桌宠设置"), backupDirectory(),
                                                      tr("JSON 文件 (*.json)"));
    if (path.isEmpty())
        return {};
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly) || file.size() > 4 * 1024 * 1024)
        return tr("无法读取桌宠设置备份。");
    const auto backup = QJsonDocument::fromJson(file.readAll()).object();
    if (backup.value(QStringLiteral("format")).toString() != SettingsFormat
        || !backup.value(QStringLiteral("settings")).isObject())
        return tr("请选择由桌宠导出的设置文件。");

    const auto settings = backup.value(QStringLiteral("settings")).toObject();
    int imported = 0;
    for (const QString &key : portableSettingKeys(m_profiles)) {
        const auto value = portableSetting(key, settings.value(key), m_apiKey);
        if (value.isUndefined())
            continue;
        m_settings.setValue(key, value.toVariant());
        ++imported;
    }
    if (!imported)
        return tr("备份里没有可导入的设置。");
    m_settings.sync();
    if (m_settings.status() != QSettings::NoError)
        return tr("无法保存导入的设置。");
    return tr("设置已导入。退出并重新打开桌宠后生效。");
}

QString StudyCompanion::backupChatDatabase()
{
    if (!m_chatDatabase.isOpen())
        return tr("聊天数据库未打开。");
    const QString name = QStringLiteral("StudyCompanion-chat-%1.sqlite3")
        .arg(QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss")));
    const QString path = QFileDialog::getSaveFileName(nullptr, tr("备份聊天数据库"),
        QDir(backupDirectory()).filePath(name), tr("SQLite 数据库 (*.sqlite3)"));
    if (path.isEmpty())
        return {};
    if (QFileInfo(path) == QFileInfo(m_chatDatabaseFilePath))
        return tr("请选择聊天数据库以外的备份文件。");
    return saveDatabaseSnapshot(m_chatDatabase, path)
        ? tr("聊天数据库已备份到 %1").arg(QDir::toNativeSeparators(path))
        : tr("聊天数据库备份失败。");
}

QString StudyCompanion::restoreChatDatabase()
{
    if (busy() || !m_chatDatabase.isOpen())
        return tr("请等当前任务完成并确认聊天数据库可用。");
    const QString path = QFileDialog::getOpenFileName(nullptr, tr("恢复聊天数据库"), backupDirectory(),
                                                      tr("SQLite 数据库 (*.sqlite3)"));
    if (path.isEmpty())
        return {};
    if (QFileInfo(path) == QFileInfo(m_chatDatabaseFilePath))
        return tr("请选择聊天数据库的备份文件。");

    QSqlQuery query(m_chatDatabase);
    if (!query.prepare(QStringLiteral("ATTACH DATABASE ? AS chat_backup")))
        return tr("无法打开聊天备份。");
    query.addBindValue(path);
    if (!query.exec())
        return tr("无法打开聊天备份。");
    query.finish();

    const bool valid = query.exec(QStringLiteral("PRAGMA chat_backup.quick_check"))
        && query.next() && query.value(0).toString() == QStringLiteral("ok");
    query.finish();
    const QString previous = QDir(backupDirectory()).filePath(QStringLiteral("chat-before-restore-%1.sqlite3")
        .arg(QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss-zzz"))));
    bool restored = false;
    if (valid && saveDatabaseSnapshot(m_chatDatabase, previous) && m_chatDatabase.transaction()) {
        restored = query.exec(QStringLiteral("DELETE FROM main.chat_messages"))
            && query.exec(QStringLiteral("DELETE FROM main.conversations"))
            && query.exec(QStringLiteral("INSERT INTO main.conversations "
                "(character_id, context_json, request_context_json, updated_at) "
                "SELECT character_id, context_json, request_context_json, updated_at FROM chat_backup.conversations"))
            && query.exec(QStringLiteral("INSERT INTO main.chat_messages "
                "(character_id, sequence, kind, text, reasoning, created_at) "
                "SELECT character_id, sequence, kind, text, reasoning, created_at FROM chat_backup.chat_messages"))
            && m_chatDatabase.commit();
        if (!restored)
            m_chatDatabase.rollback();
    }
    query.finish();
    query.exec(QStringLiteral("DETACH DATABASE chat_backup"));
    if (!restored)
        return tr("无法恢复聊天数据库，已保留当前记录。");

    m_settings.remove(QStringLiteral("conversations"));
    m_conversations.clear();
    m_retryInput.clear();
    setError({});
    clearLiveReasoning();
    setReplyFeedback(NoReply);
    if (!restoreConversation(m_characterId)) {
        greet();
        emit contextChanged();
        emit usageChanged();
    }
    return tr("聊天已恢复。原记录已备份到 %1").arg(QDir::toNativeSeparators(previous));
}

QString StudyCompanion::migratePersonalAssets()
{
    if (busy() || importingAvatar() || officialVoiceBuildBusy() || voiceTrainerBusy())
        return tr("请等当前任务完成后再迁移素材。");
    const QString project = ProjectData::projectDirectory();
    if (project.isEmpty())
        return tr("请从项目里的安装目录运行桌宠。");
    const QString local = QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation);
    if (local.isEmpty())
        return tr("找不到旧版应用数据目录。");
    const QDir oldRoot(local);
    const QDir data(ProjectData::persistentDataDirectory());
    int copied = 0;
    for (const QString &name : {QStringLiteral("avatars"), QStringLiteral("voice-training"),
                               QStringLiteral("voice-library"), QStringLiteral("gpt-sovits")}) {
        QDirIterator files(oldRoot.filePath(name), QDir::Files | QDir::NoSymLinks | QDir::Hidden,
                           QDirIterator::Subdirectories);
        while (files.hasNext()) {
            const QString source = files.next();
            const QString destination = data.filePath(oldRoot.relativeFilePath(source));
            if (QFileInfo::exists(destination))
                continue;
            if (!QDir().mkpath(QFileInfo(destination).absolutePath()) || !copyToSavedFile(source, destination))
                return tr("有素材无法复制。已复制的文件已保存在项目 data 目录，可重新运行迁移。");
            ++copied;
        }
    }
    return copied > 0 ? tr("已将 %1 个个人素材文件复制到项目 data 目录。").arg(copied)
                      : tr("应用数据目录中没有待迁移的个人素材。");
}
