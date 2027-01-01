#include "studycompanion.h"
#include "projectdata.h"
#include "skilllibrary.h"

#include <QDir>
#include <QFileDialog>

void StudyCompanion::initializeSkills()
{
    m_skills = std::make_unique<SkillLibrary>(QDir(ProjectData::persistentDataDirectory()).filePath(QStringLiteral("skills")));
    m_skills->load();
}

QVariantList StudyCompanion::skills() const
{
    return m_skills ? m_skills->skills() : QVariantList();
}

QString StudyCompanion::skillStatus() const
{
    return m_skillStatus;
}

void StudyCompanion::installSkillFile()
{
    if (!m_skills)
        return;
    const QString path = QFileDialog::getOpenFileName(nullptr, tr("选择技能文件"), {},
        tr("技能文件 (*.md *.txt);;所有文件 (*.*)"));
    if (path.isEmpty())
        return;
    const QString error = m_skills->installFile(path);
    QString name;
    for (const auto &row : m_skills->skills()) {
        if (row.toMap().value(QStringLiteral("id")).toString() == m_skills->lastInstalledId())
            name = row.toMap().value(QStringLiteral("name")).toString();
    }
    if (!error.isEmpty()) {
        m_skillStatus = tr("安装失败：%1").arg(error);
        recordDiagnostic(QStringLiteral("warn"), QStringLiteral("skills"), m_skillStatus);
    } else {
        m_skillStatus = name.isEmpty() ? tr("已安装技能。") : tr("已安装技能「%1」。").arg(name);
        recordDiagnostic(QStringLiteral("info"), QStringLiteral("skills"), m_skillStatus);
    }
    emit skillsChanged();
}

void StudyCompanion::installSkillFolder()
{
    if (!m_skills)
        return;
    const QString path = QFileDialog::getExistingDirectory(nullptr, tr("选择包含 SKILL.md 的文件夹"));
    if (path.isEmpty())
        return;
    const QString error = m_skills->installFolder(path);
    QString name;
    for (const auto &row : m_skills->skills()) {
        if (row.toMap().value(QStringLiteral("id")).toString() == m_skills->lastInstalledId())
            name = row.toMap().value(QStringLiteral("name")).toString();
    }
    if (!error.isEmpty()) {
        m_skillStatus = tr("安装失败：%1").arg(error);
        recordDiagnostic(QStringLiteral("warn"), QStringLiteral("skills"), m_skillStatus);
    } else {
        m_skillStatus = name.isEmpty() ? tr("已安装技能。") : tr("已安装技能「%1」。").arg(name);
        recordDiagnostic(QStringLiteral("info"), QStringLiteral("skills"), m_skillStatus);
    }
    emit skillsChanged();
}

void StudyCompanion::setSkillEnabled(const QString &id, bool enabled)
{
    if (!m_skills)
        return;
    const QString error = m_skills->setEnabled(id, enabled);
    m_skillStatus = error.isEmpty() ? (enabled ? tr("已启用技能。") : tr("已停用技能。")) : tr("操作失败：%1").arg(error);
    emit skillsChanged();
}

void StudyCompanion::removeSkill(const QString &id)
{
    if (!m_skills)
        return;
    const QString error = m_skills->remove(id);
    m_skillStatus = error.isEmpty() ? tr("已移除技能。") : tr("操作失败：%1").arg(error);
    emit skillsChanged();
}
