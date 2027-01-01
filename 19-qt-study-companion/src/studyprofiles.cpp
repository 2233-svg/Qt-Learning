#include "studycompanion.h"

#include "profilemanager.h"
#include "projectdata.h"

#include <QCoreApplication>
#include <QProcess>

QVariantList StudyCompanion::profiles() const
{
    return ProfileManager::rows(ProjectData::baseDataDirectory(), ProjectData::activeProfile());
}

QString StudyCompanion::activeProfile() const
{
    return ProjectData::activeProfile();
}

QString StudyCompanion::profileStatus() const
{
    return m_profileStatus;
}

bool StudyCompanion::createProfile(const QString &id)
{
    const QString root = ProjectData::baseDataDirectory();
    const QString error = ProfileManager::create(root, id.trimmed());
    if (!error.isEmpty()) {
        m_profileStatus = error;
        emit profileChanged();
        return false;
    }
    m_profileStatus = tr("已创建用户配置「%1」，可以切换到该配置开始使用。").arg(id.trimmed());
    emit profileChanged();
    return true;
}

void StudyCompanion::switchProfile(const QString &id)
{
    const QString clean = ProfileManager::validate(id);
    const QString root = ProjectData::baseDataDirectory();
    if (clean.isEmpty() || !ProfileManager::exists(root, clean)) {
        m_profileStatus = tr("找不到要切换的用户配置。");
        emit profileChanged();
        return;
    }
    if (clean == ProjectData::activeProfile()) {
        m_profileStatus = tr("当前已经在这个用户配置中。");
        emit profileChanged();
        return;
    }
    if (busy() || chatBusy() || importingDocuments()) {
        m_profileStatus = tr("请等待当前聊天、导入或后台任务结束后再切换用户配置。");
        emit profileChanged();
        return;
    }
    if (!ProfileManager::setLast(root, clean)) {
        m_profileStatus = tr("无法保存用户配置选择，请检查数据目录权限。");
        emit profileChanged();
        return;
    }
    const bool started = QProcess::startDetached(QCoreApplication::applicationFilePath(),
        {QStringLiteral("--profile=") + clean}, QCoreApplication::applicationDirPath());
    if (!started) {
        m_profileStatus = tr("无法启动新用户配置的桌宠实例。请重新打开程序后重试。");
        emit profileChanged();
        return;
    }
    m_profileStatus = tr("正在进入用户配置「%1」…").arg(clean);
    emit profileChanged();
    QTimer::singleShot(80, QCoreApplication::instance(), &QCoreApplication::quit);
}
