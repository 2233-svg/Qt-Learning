#include "studycompanion.h"
#include "chatdatabasebackup.h"
#include "datamigration.h"
#include "projectdata.h"

#include <QDirIterator>
#include <QFile>
#include <QFileDialog>
#include <QFileInfo>
#include <QJsonDocument>
#include <QRegularExpression>
#include <QSaveFile>
#include <QThread>
#include <QUuid>
#include <memory>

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

}

bool StudyCompanion::applyMigratedSettings(const QString &path)
{
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly) || file.size() > 4 * 1024 * 1024)
        return false;
    const auto payload = QJsonDocument::fromJson(file.readAll()).object();
    if (payload.value(QStringLiteral("format")).toString() != SettingsFormat
        || !payload.value(QStringLiteral("settings")).isObject())
        return false;
    QFile profilesFile(QStringLiteral(":/assets/character-profiles.json"));
    if (!profilesFile.open(QIODevice::ReadOnly))
        return false;
    const auto profiles = QJsonDocument::fromJson(profilesFile.readAll()).object();
    if (profiles.isEmpty())
        return false;
    QSettings settings(ProjectData::settingsFile(), QSettings::IniFormat);
    settings.setValue(QStringLiteral("storage/version"), 1);
    const auto values = payload.value(QStringLiteral("settings")).toObject();
    for (const auto &key : portableSettingKeys(profiles)) {
        const auto value = portableSetting(key, values.value(key), {});
        if (value.isUndefined())
            settings.remove(key);
        else
            settings.setValue(key, value.toVariant());
    }
    settings.remove(QStringLiteral("conversations"));
    settings.remove(QStringLiteral("agent/threadId"));
    settings.remove(QStringLiteral("agent/workspace"));
    settings.sync();
    file.close();
    return settings.status() == QSettings::NoError && QFile::remove(path);
}

QString StudyCompanion::dataMigrationStatus() const { return m_dataMigrationStatus; }
bool StudyCompanion::dataRestorePending() const { return m_dataRestorePending; }

void StudyCompanion::quitForDataRestore()
{
    if (m_dataRestorePending)
        QCoreApplication::quit();
}

void StudyCompanion::exportDataBundle()
{
    const QString parent = QFileDialog::getExistingDirectory(nullptr, tr("选择迁移备份的保存位置"),
        QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation));
    if (!parent.isEmpty()) {
        const auto name = QStringLiteral("StudyCompanion-backup-%1-%2").arg(QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss")),
            QUuid::createUuid().toString(QUuid::Id128).left(8));
        startDataMigration(QDir(parent).filePath(name), false);
    }
}

void StudyCompanion::restoreDataBundle()
{
    const QString bundle = QFileDialog::getExistingDirectory(nullptr, tr("选择带 manifest.json 的迁移备份目录"),
        QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation));
    if (!bundle.isEmpty())
        startDataMigration(bundle, true);
}

void StudyCompanion::discardDataRestorePreview()
{
    m_dataRestoreStaging.reset();
    m_dataRestorePreview.clear();
    m_dataRestoreTarget.clear();
    if (!m_dataRestorePending)
        m_dataMigrationStatus = tr("已取消恢复，当前数据已保留。");
    emit dataMigrationChanged();
}

void StudyCompanion::confirmDataRestore()
{
    if (!m_dataRestoreStaging || busy() || importingAvatar() || voiceBusy() || voiceBuildBusy()
        || officialVoiceBuildBusy() || voiceTrainerBusy())
        return;
    const auto result = DataMigration::scheduleRestore(m_dataRestoreStaging, m_dataRestoreTarget);
    if (result.ok) {
        m_dataRestoreStaging.reset();
        m_dataRestorePreview.clear();
        m_dataRestoreTarget.clear();
        m_dataRestorePending = true;
    }
    m_dataMigrationStatus = result.message;
    emit dataMigrationChanged();
    emit busyChanged();
}

void StudyCompanion::startDataMigration(const QString &path, bool restore)
{
    if (busy() || importingAvatar() || voiceBusy() || voiceBuildBusy() || officialVoiceBuildBusy() || voiceTrainerBusy()) {
        m_dataMigrationStatus = tr("请等当前任务完成，并退出在桌宠外运行的训练器，再迁移数据。");
        emit dataMigrationChanged();
        return;
    }
    const QString directory = ProjectData::persistentDataDirectory();
    if (directory.isEmpty()) {
        m_dataMigrationStatus = tr("找不到桌宠的数据目录。");
        emit dataMigrationChanged();
        return;
    }
    QByteArray settings;
    if (!restore) {
        saveConversation(m_characterId);
        if (!m_conversations.isEmpty()) {
            m_dataMigrationStatus = tr("有聊天修改尚未写入数据库，已暂停导出。请先解决聊天保存错误。");
            emit dataMigrationChanged();
            return;
        }
        QJsonObject values;
        for (const auto &key : portableSettingKeys(m_profiles)) {
            const auto value = portableSetting(key, QJsonValue::fromVariant(m_settings.value(key)), m_apiKey);
            if (!value.isUndefined())
                values.insert(key, value);
        }
        settings = QJsonDocument(QJsonObject{{QStringLiteral("format"), SettingsFormat},
            {QStringLiteral("settings"), values}}).toJson(QJsonDocument::Compact);
    }
    if (restore && m_dataRestoreStaging)
        discardDataRestorePreview();
    const auto result = std::make_shared<DataMigration::RestorePreview>();
    auto *worker = QThread::create([this, directory, path, restore, settings, chat = m_chatDatabaseFilePath, result] {
        auto *thread = QThread::currentThread();
        const auto progress = [this, thread](const QString &status) {
            QMetaObject::invokeMethod(this, [this, thread, status] {
                if (m_dataMigrationThread == thread && !thread->isInterruptionRequested()) {
                    m_dataMigrationStatus = status;
                    emit dataMigrationChanged();
                }
            }, Qt::QueuedConnection);
        };
        if (restore)
            *result = DataMigration::previewRestore(path, directory, progress);
        else
            result->result = DataMigration::exportBundle(directory, chat, settings, path, progress);
    });
    worker->setParent(this);
    m_dataMigrationThread = worker;
    m_dataMigrationStatus = tr("正在准备数据迁移…");
    connect(worker, &QThread::finished, this, [this, worker, result, restore, directory] {
        m_dataMigrationThread = nullptr;
        worker->deleteLater();
        m_dataMigrationStatus = result->result.message;
        if (restore && result->result.ok) {
            m_dataRestoreStaging = std::move(result->staging);
            m_dataRestoreTarget = directory;
            m_dataRestorePreview = result->result.message;
            m_dataMigrationStatus = tr("备份校验通过，等待确认。");
        }
        emit dataMigrationChanged();
        emit busyChanged();
        indexMoreEmbeddings();
    });
    emit dataMigrationChanged();
    emit busyChanged();
    worker->start();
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
    return ChatDatabaseBackup::save(m_chatDatabase, path)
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

    const QString previous = QDir(backupDirectory()).filePath(QStringLiteral("chat-before-restore-%1.sqlite3")
        .arg(QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss-zzz"))));
    if (!ChatDatabaseBackup::restore(m_chatDatabase, path, previous))
        return tr("无法恢复聊天数据库，已保留当前记录。");

    m_settings.remove(QStringLiteral("conversations"));
    m_conversations.clear();
    loadActiveChatBranch();
    searchChatHistory({}, false, 0);
    emit chatPinsChanged();
    emit chatBranchesChanged();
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
            if (!QDir().mkpath(QFileInfo(destination).absolutePath()) || !ProjectData::copyFileAtomically(source, destination))
                return tr("有素材无法复制。已复制的文件已保存在项目 data 目录，可重新运行迁移。");
            ++copied;
        }
    }
    return copied > 0 ? tr("已将 %1 个个人素材文件复制到项目 data 目录。").arg(copied)
                      : tr("应用数据目录中没有待迁移的个人素材。");
}
