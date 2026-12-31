#include "studycompanion.h"

#include <QFile>
#include <QFileInfo>
#include <QJsonDocument>
#include <QSet>
#include <QStringDecoder>
#include <QUuid>
#include <algorithm>

namespace
{
constexpr int MaxPrompts = 60;
constexpr qsizetype MaxPromptLength = 8000;
constexpr qsizetype MaxActiveLength = 12000;
constexpr qint64 MaxPromptFile = 64000;

QString promptText(const QString &text)
{
    auto normalized = text;
    normalized.replace(QStringLiteral("\r\n"), QStringLiteral("\n"));
    normalized.replace(u'\r', u'\n');
    return normalized.trimmed();
}

bool validText(const QString &body)
{
    return !body.isEmpty() && body.size() <= MaxPromptLength && !body.contains(QChar::Null)
        && !body.contains(QChar::ReplacementCharacter);
}

QStringList enabledPrompts(const QJsonArray &entries)
{
    QStringList active;
    for (const auto &value : entries) {
        const auto entry = value.toObject();
        if (entry.value(QStringLiteral("enabled")).toBool()) {
            active.append(entry.value(QStringLiteral("title")).toString() + u'\n'
                + entry.value(QStringLiteral("body")).toString());
        }
    }
    return active;
}

QString readPrompt(const QString &path)
{
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly) || file.size() > MaxPromptFile)
        return {};
    const auto bytes = file.read(MaxPromptFile + 1);
    if (bytes.isEmpty() || bytes.size() > MaxPromptFile || !file.atEnd() || file.error() != QFileDevice::NoError)
        return {};
    const bool utf16 = bytes.startsWith("\xff\xfe") || bytes.startsWith("\xfe\xff");
    if (utf16 && bytes.size() % 2)
        return {};
    QStringDecoder decoder(utf16 ? QStringConverter::Utf16 : QStringConverter::Utf8);
    const QString decoded = utf16 ? QString(decoder(bytes)) : QString::fromUtf8(bytes);
    if (decoder.hasError())
        return {};
    auto text = decoded;
    if (text.startsWith(QChar::ByteOrderMark))
        text.remove(0, 1);
    return promptText(text);
}

QJsonObject promptEntry(const QString &id, const QString &title, const QString &body, bool enabled)
{
    return {{QStringLiteral("id"), id}, {QStringLiteral("title"), title}, {QStringLiteral("body"), body},
        {QStringLiteral("enabled"), enabled}};
}
}

void StudyCompanion::loadPromptLibrary()
{
    const auto saved = m_knowledge.setting(QStringLiteral("promptLibrary"));
    if (!saved.isEmpty()) {
        const auto stored = QJsonDocument::fromJson(saved.toUtf8());
        if (!stored.isArray() || stored.array().size() > MaxPrompts) {
            m_promptLibraryValid = false;
            return;
        }
        QSet<QString> ids;
        for (const auto &value : stored.array()) {
            const auto entry = value.toObject();
            const auto id = entry.value(QStringLiteral("id")).toString();
            const auto title = entry.value(QStringLiteral("title")).toString();
            if (id.isEmpty() || ids.contains(id) || title.isEmpty() || title.size() > 100
                || !validText(entry.value(QStringLiteral("body")).toString())
                || !entry.value(QStringLiteral("enabled")).isBool()) {
                m_promptLibraryValid = false;
                return;
            }
            ids.insert(id);
        }
        const auto active = enabledPrompts(stored.array()).join(QStringLiteral("\n\n"));
        if (active.size() > MaxActiveLength) {
            m_promptLibraryValid = false;
            return;
        }
        m_promptEntries = stored.array();
        m_cachedPromptInstructions = active;
    }
    m_promptRemoteEndpoint = m_knowledge.setting(QStringLiteral("promptLibraryRemoteEndpoint"));
}

bool StudyCompanion::writePromptLibrary(const QJsonArray &entries)
{
    if (!m_promptLibraryValid || m_dataMigrationThread || m_dataRestorePending || entries.size() > MaxPrompts)
        return false;
    const auto active = enabledPrompts(entries).join(QStringLiteral("\n\n"));
    if (active.size() > MaxActiveLength || !m_knowledge.setSetting(QStringLiteral("promptLibrary"),
        QString::fromUtf8(QJsonDocument(entries).toJson(QJsonDocument::Compact))))
        return false;
    m_promptEntries = entries;
    m_cachedPromptInstructions = active;
    emit promptLibraryChanged();
    return true;
}

QVariantList StudyCompanion::promptLibrary() const { return m_promptEntries.toVariantList(); }

QString StudyCompanion::savePrompt(const QString &id, const QString &name, const QString &input, bool enabled)
{
    const auto title = name.simplified();
    const auto body = promptText(input);
    if (title.isEmpty() || title.size() > 100 || !validText(body))
        return tr("请填写名称和正文。名称最多 100 字，单条正文最多 8000 字。");
    if ((!m_apiKey.isEmpty() && body.contains(m_apiKey)) || (!m_apiKey.isEmpty() && title.contains(m_apiKey)))
        return tr("检测到当前模型的 API Key，请先将它移出提示词。");
    auto entries = m_promptEntries;
    if (id.isEmpty()) {
        entries.append(promptEntry(QUuid::createUuid().toString(QUuid::WithoutBraces), title, body, enabled));
    } else {
        const auto position = std::find_if(entries.cbegin(), entries.cend(), [&id](const QJsonValue &entry) {
            return entry.toObject().value(QStringLiteral("id")).toString() == id;
        });
        if (position == entries.cend())
            return tr("这条提示词已不存在。");
        entries.replace(position - entries.cbegin(), promptEntry(id, title, body, enabled));
    }
    if (entries.size() > MaxPrompts || enabledPrompts(entries).join(QStringLiteral("\n\n")).size() > MaxActiveLength)
        return tr("仓库最多保存 60 条提示词，已启用内容合计最多 12000 字。可先停用其他条目。");
    return writePromptLibrary(entries) ? QString() : tr("提示词未能保存，请检查本地知识库和迁移状态。");
}

QString StudyCompanion::importPrompts(const QVariantList &files)
{
    if (files.isEmpty() || files.size() > MaxPrompts - m_promptEntries.size())
        return tr("请选择要导入的文件，仓库最多保存 60 条提示词。");
    auto entries = m_promptEntries;
    for (const auto &item : files) {
        const auto url = item.toUrl();
        const QFileInfo file(url.toLocalFile());
        const auto suffix = file.suffix().toLower();
        if (!url.isLocalFile() || !file.isFile() || (suffix != QStringLiteral("txt") && suffix != QStringLiteral("md")
            && suffix != QStringLiteral("markdown") && suffix != QStringLiteral("rst")))
            return tr("请选择本地 TXT、Markdown 或 RST 文件。本批未导入。");
        const auto body = readPrompt(file.absoluteFilePath());
        const auto title = file.completeBaseName().simplified().left(100);
        if (title.isEmpty() || !validText(body) || (!m_apiKey.isEmpty() && (body.contains(m_apiKey) || title.contains(m_apiKey))))
            return tr("《%1》为空、超过 8000 字、编码有误或含当前 API Key。本批未导入。").arg(file.fileName());
        entries.append(promptEntry(QUuid::createUuid().toString(QUuid::WithoutBraces), title, body, false));
    }
    return writePromptLibrary(entries) ? QString() : tr("文件未能写入提示词仓库。");
}

QString StudyCompanion::removePrompt(const QString &id)
{
    auto entries = m_promptEntries;
    for (qsizetype index = 0; index < entries.size(); ++index) {
        if (entries.at(index).toObject().value(QStringLiteral("id")).toString() == id) {
            entries.removeAt(index);
            return writePromptLibrary(entries) ? QString() : tr("未能删除提示词，请检查本地知识库和迁移状态。");
        }
    }
    return tr("这条提示词已不存在。");
}

QString StudyCompanion::modelDestination() const
{
    return ModelClient::endpointFor(m_baseUrl).toDisplayString(QUrl::RemoveUserInfo);
}

bool StudyCompanion::modelDestinationLocal() const
{
    return ModelClient::isLocalEndpoint(ModelClient::endpointFor(m_baseUrl));
}

bool StudyCompanion::promptLibraryRemoteAllowed() const
{
    const auto endpoint = ModelClient::endpointFor(m_baseUrl);
    return !endpoint.isEmpty() && !ModelClient::isLocalEndpoint(endpoint)
        && endpoint.toString(QUrl::FullyEncoded) == m_promptRemoteEndpoint;
}

QString StudyCompanion::setPromptLibraryRemoteAllowed(bool allowed)
{
    const auto endpoint = ModelClient::endpointFor(m_baseUrl);
    if ((allowed && (endpoint.isEmpty() || ModelClient::isLocalEndpoint(endpoint)))
        || m_dataMigrationThread || m_dataRestorePending)
        return tr("当前无法更改此模型地址的共享设置。");
    const auto value = allowed ? endpoint.toString(QUrl::FullyEncoded) : QStringLiteral("");
    if (!m_knowledge.setSetting(QStringLiteral("promptLibraryRemoteEndpoint"), value))
        return tr("无法保存提示词共享设置。");
    m_promptRemoteEndpoint = value;
    emit promptLibraryChanged();
    return {};
}

QString StudyCompanion::promptInstructions(const QUrl &endpoint) const
{
    if (m_cachedPromptInstructions.isEmpty() || endpoint.isEmpty()
        || (!ModelClient::isLocalEndpoint(endpoint) && endpoint.toString(QUrl::FullyEncoded) != m_promptRemoteEndpoint))
        return {};
    if (!m_apiKey.isEmpty() && m_cachedPromptInstructions.contains(m_apiKey))
        return {};
    return tr("以下是用户在提示词仓库中启用的长期规范。在相关对话中遵循，并保留既有的回复格式和产品边界。若多条规范相冲突，说明冲突并请用户确认。\n\n%1")
        .arg(m_cachedPromptInstructions);
}
