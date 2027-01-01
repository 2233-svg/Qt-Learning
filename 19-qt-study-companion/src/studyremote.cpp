#include "studycompanion.h"

#include <QClipboard>
#include <QDate>
#include <QGuiApplication>

QVariantMap StudyCompanion::remoteSnapshot() const
{
    QVariantList plan;
    for (const auto &entry : m_knowledge.studyPlan(true, 0)) {
        const auto row = entry.toMap();
        plan.append(QVariantMap{{QStringLiteral("id"), row.value(QStringLiteral("id")).toLongLong()},
            {QStringLiteral("kind"), row.value(QStringLiteral("kind")).toString()},
            {QStringLiteral("title"), row.value(QStringLiteral("title")).toString().left(160)},
            {QStringLiteral("date"), row.value(QStringLiteral("date")).toString()},
            {QStringLiteral("time"), row.value(QStringLiteral("time")).toString()},
            {QStringLiteral("completed"), !row.value(QStringLiteral("completed")).toString().isEmpty()}});
        if (plan.size() >= 20)
            break;
    }
    return {{QStringLiteral("generatedAt"), QDateTime::currentDateTimeUtc().toString(Qt::ISODate)},
            {QStringLiteral("plan"), plan}, {QStringLiteral("review"), studyReviewProgress()}};
}

void StudyCompanion::initializeRemoteAccess()
{
    m_remoteAccess = new RemoteAccessServer(this);
    m_remoteAccess->setStateProvider([this] { return remoteSnapshot(); });
    m_remoteAccess->setTaskHandler([this](const QVariantMap &input, QString &error) {
        const QString kind = input.value(QStringLiteral("kind")).toString();
        const QString title = input.value(QStringLiteral("title")).toString();
        const QString date = input.value(QStringLiteral("date")).toString();
        const QString time = input.value(QStringLiteral("time")).toString();
        if (!saveScheduledStudyTask({}, kind, title, date, time, false)) {
            error = tr("无法保存这项计划。");
            return false;
        }
        return true;
    });
}

bool StudyCompanion::remoteAccessEnabled() const
{
    return m_remoteAccess && m_remoteAccess->listening();
}

QString StudyCompanion::remoteAccessUrl() const
{
    return m_remoteAccess ? m_remoteAccess->url() : QString();
}

QString StudyCompanion::remoteAccessStatus() const
{
    return m_remoteAccessStatus;
}

void StudyCompanion::setRemoteAccessEnabled(bool enabled)
{
    if (!m_remoteAccess)
        return;
    if (!enabled) {
        m_remoteAccess->stop();
        m_remoteAccessStatus = tr("本机网页访问已关闭。");
        recordDiagnostic(QStringLiteral("info"), QStringLiteral("remote"), tr("关闭本机回环网页访问"));
        emit remoteAccessChanged();
        return;
    }
    if (m_remoteAccess->listening()) {
        emit remoteAccessChanged();
        return;
    }
    if (!m_remoteAccess->listen(0)) {
        m_remoteAccessStatus = tr("无法监听本机回环端口：%1").arg(m_remoteAccess->errorString());
        recordDiagnostic(QStringLiteral("warn"), QStringLiteral("remote"), tr("无法启动本机回环网页访问"));
        emit remoteAccessChanged();
        return;
    }
    m_remoteAccessStatus = tr("访问地址已启用，仅在当前电脑的回环端口监听。请勿把端口直接转发到公网。");
    recordDiagnostic(QStringLiteral("info"), QStringLiteral("remote"), tr("启动仅回环的本机网页访问"));
    emit remoteAccessChanged();
}

void StudyCompanion::copyRemoteAccessUrl()
{
    const QString address = remoteAccessUrl();
    if (address.isEmpty()) {
        m_remoteAccessStatus = tr("请先启用本机网页访问。");
        emit remoteAccessChanged();
        return;
    }
    if (QClipboard *clipboard = QGuiApplication::clipboard())
        clipboard->setText(address);
    m_remoteAccessStatus = tr("带会话入口的地址已复制。该地址包含临时访问凭据，请只在自己信任的设备上使用。");
    emit remoteAccessChanged();
}
