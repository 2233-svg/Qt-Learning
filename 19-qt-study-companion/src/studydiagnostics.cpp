#include "studycompanion.h"

#include <QCoreApplication>
#include <QDateTime>
#include <QDesktopServices>
#include <QDir>
#include <QFileDialog>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSaveFile>
#include <QStandardPaths>
#include <QSysInfo>
#include <QUrl>

#include <algorithm>

QString StudyCompanion::appVersion() const
{
    return DiagnosticLog::version();
}

QVariantList StudyCompanion::diagnosticLogs() const
{
    if (!m_diagnostics)
        return {};
    QVariantList entries = m_diagnostics->entries();
    std::reverse(entries.begin(), entries.end());
    if (entries.size() > 120)
        entries = entries.mid(0, 120);
    for (auto &value : entries) {
        auto map = value.toMap();
        const auto parsed = QDateTime::fromString(map.value(QStringLiteral("time")).toString(), Qt::ISODate);
        map.insert(QStringLiteral("timeLabel"),
            parsed.isValid() ? parsed.toLocalTime().toString(QStringLiteral("MM-dd HH:mm:ss"))
                             : map.value(QStringLiteral("time")).toString());
        value = map;
    }
    return entries;
}

void StudyCompanion::recordDiagnostic(const QString &level, const QString &category, const QString &message)
{
    if (!m_diagnostics)
        return;
    m_diagnostics->record(level, category, message);
    emit diagnosticsChanged();
}

void StudyCompanion::clearDiagnostics()
{
    if (!m_diagnostics)
        return;
    m_diagnostics->clear();
    m_lastCrashNotice.clear();
    m_diagnosticsStatus = tr("已清空诊断记录。");
    emit diagnosticsChanged();
}

void StudyCompanion::exportDiagnostics()
{
    const QString documents = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    const QString suggested = QDir(documents.isEmpty() ? QDir::homePath() : documents)
        .filePath(QStringLiteral("studycompanion-diagnostics-%1.json")
            .arg(QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss"))));
    const QString path = QFileDialog::getSaveFileName(nullptr, tr("导出诊断包"), suggested, tr("诊断包 (*.json)"));
    if (path.isEmpty()) {
        m_diagnosticsStatus = tr("已取消导出诊断包。");
        emit diagnosticsChanged();
        return;
    }
    QJsonArray events;
    if (m_diagnostics) {
        for (const auto &entry : m_diagnostics->entries())
            events.append(QJsonObject::fromVariantMap(entry.toMap()));
    }
    const QJsonObject bundle{
        {QStringLiteral("application"), QStringLiteral("StudyCompanion")},
        {QStringLiteral("version"), appVersion()},
        {QStringLiteral("capturedAt"), QDateTime::currentDateTimeUtc().toString(Qt::ISODate)},
        {QStringLiteral("platform"), QSysInfo::prettyProductName()},
        {QStringLiteral("qtVersion"), QString::fromLatin1(qVersion())},
        {QStringLiteral("previousSessionUnclean"), m_diagnostics && m_diagnostics->previousSessionUnclean()},
        {QStringLiteral("settings"), QJsonObject{
            {QStringLiteral("character"), m_characterId},
            {QStringLiteral("modelConfigured"), configured()},
            {QStringLiteral("localKnowledgeOnly"), localKnowledgeOnly()},
            {QStringLiteral("knowledgeStaysLocal"), knowledgeStaysLocal()},
            {QStringLiteral("dailyTokenBudget"), dailyTokenBudget()},
            {QStringLiteral("dailyTokensUsed"), dailyTokensUsed()},
            {QStringLiteral("chatMessages"), m_chat.size()},
            {QStringLiteral("modelRouting"), QJsonArray::fromVariantList(modelRouting())}}},
        {QStringLiteral("events"), events}};
    QSaveFile output(path);
    const bool ok = output.open(QIODevice::WriteOnly | QIODevice::Truncate)
        && output.write(QJsonDocument(bundle).toJson(QJsonDocument::Indented)) > 0 && output.commit();
    m_diagnosticsStatus = ok ? tr("诊断包已导出：%1").arg(QDir::toNativeSeparators(path))
                             : tr("无法写入诊断包：%1").arg(QDir::toNativeSeparators(path));
    recordDiagnostic(ok ? QStringLiteral("info") : QStringLiteral("error"), QStringLiteral("diagnostics"),
        ok ? tr("已导出诊断包") : tr("导出诊断包失败"));
    emit diagnosticsChanged();
}

void StudyCompanion::checkForUpdates()
{
    if (m_updateChecker.busy())
        return;
    m_checkingForUpdates = true;
    m_updateStatus = tr("正在检查更新…");
    emit updateChanged();
    recordDiagnostic(QStringLiteral("info"), QStringLiteral("update"), tr("开始检查更新，当前版本 %1").arg(appVersion()));
    m_updateChecker.check(appVersion());
}

void StudyCompanion::handleUpdateCheck(const QVariantMap &result)
{
    m_checkingForUpdates = false;
    if (!result.value(QStringLiteral("ok")).toBool()) {
        m_updateStatus = tr("检查更新失败：%1").arg(result.value(QStringLiteral("error")).toString());
        emit updateChanged();
        recordDiagnostic(QStringLiteral("warn"), QStringLiteral("update"), m_updateStatus);
        return;
    }
    m_updateVersion = result.value(QStringLiteral("version")).toString();
    m_updateUrl = result.value(QStringLiteral("url")).toString();
    m_updateNotes = result.value(QStringLiteral("notes")).toString();
    m_updateAvailable = result.value(QStringLiteral("newer")).toBool();
    m_updateStatus = m_updateAvailable
        ? tr("发现新版本 v%1（当前 v%2）。").arg(m_updateVersion, appVersion())
        : tr("已是最新版本（v%1）。").arg(appVersion());
    emit updateChanged();
    recordDiagnostic(QStringLiteral("info"), QStringLiteral("update"), m_updateStatus);
}

void StudyCompanion::openUpdatePage()
{
    const QUrl url(m_updateUrl.isEmpty()
        ? QStringLiteral("https://github.com/2233-svg/Qt-Learning/releases") : m_updateUrl);
    if (!url.isValid() || !QDesktopServices::openUrl(url))
        m_updateStatus = tr("无法打开浏览器，请手动访问 %1").arg(url.toString());
    else
        m_updateStatus = tr("已在浏览器打开发布页面。");
    emit updateChanged();
}
