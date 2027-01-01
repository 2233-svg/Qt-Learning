#pragma once

#include <QList>
#include <QString>
#include <QVariantList>

// Local library of declarative, markdown-only skills. Each installed skill is a
// folder below <data>/skills holding SKILL.md and meta.json. Skills carry no
// executable code: an enabled skill only contributes instructions to the model.
class SkillLibrary
{
public:
    explicit SkillLibrary(QString directory);

    static constexpr qsizetype MaxSkillBytes = 64 * 1024;
    static constexpr int MaxNameChars = 60;
    static constexpr int MaxDescriptionChars = 200;
    static constexpr int MaxInstructionChars = 6000;

    QString directory() const { return m_directory; }
    bool load();

    // Rows: {id, name, description, enabled, installedAt, size}
    QVariantList skills() const;
    QString lastInstalledId() const { return m_lastInstalledId; }
    QString lastError() const { return m_lastError; }

    // Install a markdown file or a folder that contains SKILL.md. Returns an
    // empty string on success. Identical content is deduplicated.
    QString installFile(const QString &path);
    QString installFolder(const QString &path);
    QString setEnabled(const QString &id, bool enabled);
    QString remove(const QString &id);

    // System-prompt text for all enabled skills, capped at MaxInstructionChars.
    QString enabledInstructions(int maxChars = MaxInstructionChars) const;

private:
    struct Entry {
        QString id;
        QString name;
        QString description;
        QString body;
        QString hash;
        QString installedAt;
        bool enabled = true;
    };

    static bool validId(const QString &id);
    static QString parseFrontMatter(const QString &text, const QString &fallbackName,
                                    QString *name, QString *description, QString *body);
    static QString cleanLine(const QString &value, int maximum);
    static bool writeMetaTo(const QString &directory, const Entry &entry);
    bool writeMeta(const Entry &entry) const;
    int indexOf(const QString &id) const;

    QString m_directory;
    QList<Entry> m_entries;
    QString m_lastInstalledId;
    mutable QString m_lastError;
};
