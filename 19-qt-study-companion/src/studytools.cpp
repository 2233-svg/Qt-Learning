#include "studycompanion.h"

QVariantMap StudyCompanion::callLearningTool(const QString &name, const QVariantMap &arguments)
{
    const auto result = [](bool ok, const QVariant &data = {}) {
        return QVariantMap{{QStringLiteral("ok"), ok}, {QStringLiteral("data"), data}};
    };
    if (name == QStringLiteral("set_focus_mode")) {
        const auto enabled = arguments.value(QStringLiteral("enabled"));
        if (enabled.isValid())
            setDoNotDisturb(enabled.toBool());
        return result(true, QVariantMap{{QStringLiteral("quiet"), doNotDisturb()},
            {QStringLiteral("focusing"), focusing()}, {QStringLiteral("mayInterrupt"), mayInterrupt()}});
    }
    if (!m_knowledge.ready())
        return result(false);
    if (name == QStringLiteral("search_knowledge")) {
        const auto query = arguments.value(QStringLiteral("query")).toString().trimmed();
        if (query.isEmpty())
            return result(false);
        const int limit = arguments.value(QStringLiteral("top_k"), 4).toInt();
        const auto model = arguments.value(QStringLiteral("model")).toString();
        const auto embedding = arguments.value(QStringLiteral("embedding")).value<QVector<float>>();
        return result(true, QVariant::fromValue(m_knowledge.search(query, limit, model, embedding)));
    }
    if (name == QStringLiteral("memorize")) {
        const auto type = arguments.value(QStringLiteral("type")).toString();
        const auto content = arguments.value(QStringLiteral("content")).toString();
        const auto source = arguments.value(QStringLiteral("source")).toString();
        const int confidence = arguments.value(QStringLiteral("confidence"), 0).toInt();
        const QStringList types{QStringLiteral("fact"), QStringLiteral("preference"), QStringLiteral("correction"),
                                QStringLiteral("blindspot"), QStringLiteral("high_attention")};
        if (type == QStringLiteral("correction") && arguments.contains(QStringLiteral("question")))
            return result(m_knowledge.correct(arguments.value(QStringLiteral("question")).toString(), content,
                arguments.value(QStringLiteral("evidence")).value<QList<KnowledgeBlock>>()));
        return result(types.contains(type) && !source.isEmpty()
                      && m_knowledge.remember(QStringLiteral("structured"), type, content, source, confidence));
    }
    if (name == QStringLiteral("update_confidence")) {
        const auto block = arguments.value(QStringLiteral("block_id")).toLongLong();
        const int delta = arguments.value(QStringLiteral("delta")).toInt();
        const auto source = arguments.value(QStringLiteral("source")).toString();
        if (delta == 1 && !source.isEmpty() && arguments.contains(QStringLiteral("evidence")))
            return result(m_knowledge.reinforce(arguments.value(QStringLiteral("evidence")).value<QList<KnowledgeBlock>>(), source));
        return result(block > 0 && delta != 0 && qAbs(delta) <= 2 && !source.isEmpty()
                      && m_knowledge.adjustConfidence(block, delta, source));
    }
    if (name == QStringLiteral("get_growth_profile"))
        return result(true, m_knowledge.growth());
    if (name == QStringLiteral("list_learned_topics"))
        return result(true, m_knowledge.growth().value(QStringLiteral("topics")));
    if (name == QStringLiteral("get_relation_memory")) {
        const auto type = arguments.value(QStringLiteral("kind")).toString();
        return result(true, m_knowledge.memories(QStringLiteral("relation"), type));
    }
    if (name == QStringLiteral("log_event")) {
        const auto type = arguments.value(QStringLiteral("event_type")).toString();
        const auto content = arguments.value(QStringLiteral("content")).toString();
        return result(!type.isEmpty() && !content.isEmpty() && m_knowledge.logEvent(type, content));
    }
    if (name == QStringLiteral("consolidate_memory"))
        return result(m_knowledge.consolidate());
    return result(false);
}
