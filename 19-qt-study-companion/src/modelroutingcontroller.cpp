#include "studycompanion.h"
#include "localcredentials.h"

#include <QSettings>

#include <algorithm>
#include <limits>

namespace
{
QJsonObject routingMessage(const QString &role, const QString &text)
{
    return QJsonObject{{QStringLiteral("role"), role}, {QStringLiteral("content"), text}};
}
}

QString StudyCompanion::setDailyTokenBudget(int tokens)
{
    if (tokens < 0 || tokens > 1'000'000'000)
        return tr("每日预算需要在 0 到 10 亿 token 之间；0 表示不限制。");
    refreshBudgetDay();
    m_tokenBudget.setLimit(tokens);
    m_settings.setValue(QStringLiteral("budget/dailyTokens"), tokens);
    emit budgetChanged();
    return {};
}

void StudyCompanion::refreshBudgetDay()
{
    const auto today = QDate::currentDate();
    if (m_tokenBudget.date() == today)
        return;
    m_tokenBudget.rollover(today);
    m_settings.setValue(QStringLiteral("budget/date"), today.toString(Qt::ISODate));
    m_settings.setValue(QStringLiteral("budget/used"), 0);
    emit budgetChanged();
}

void StudyCompanion::recordDailyUsage(int tokens)
{
    refreshBudgetDay();
    m_tokenBudget.record(tokens, QDate::currentDate());
    m_settings.setValue(QStringLiteral("budget/date"), m_tokenBudget.date().toString(Qt::ISODate));
    m_settings.setValue(QStringLiteral("budget/used"), m_tokenBudget.used());
    emit budgetChanged();
}

int StudyCompanion::dailyTokenBudget() const
{
    return static_cast<int>(qMin<qint64>(m_tokenBudget.limit(), std::numeric_limits<int>::max()));
}

int StudyCompanion::dailyTokensUsed() const
{
    return static_cast<int>(qMin<qint64>(m_tokenBudget.used(), std::numeric_limits<int>::max()));
}

int StudyCompanion::dailyTokensRemaining() const
{
    const auto remaining = m_tokenBudget.remaining();
    return remaining < 0 ? -1 : static_cast<int>(qMin<qint64>(remaining, std::numeric_limits<int>::max()));
}

QString StudyCompanion::budgetState() const
{
    if (!m_tokenBudget.limited())
        return QStringLiteral("unlimited");
    if (m_tokenBudget.exceeded())
        return QStringLiteral("exceeded");
    return m_tokenBudget.warning() ? QStringLiteral("warning") : QStringLiteral("ok");
}

QString StudyCompanion::budgetNotice() const
{
    if (!m_tokenBudget.limited())
        return {};
    const auto used = QString::number(m_tokenBudget.used());
    const auto limit = QString::number(m_tokenBudget.limit());
    if (m_tokenBudget.exceeded())
        return tr("今日 token 预算已用尽（%1 / %2），新的模型请求已暂停；可在“模型设置”调整预算，或明天继续。")
            .arg(used, limit);
    if (m_tokenBudget.warning())
        return tr("今日 token 预算已使用 %1 / %2（%3%），接近上限。")
            .arg(used, limit).arg(qRound(100.0 * m_tokenBudget.used() / m_tokenBudget.limit()));
    return {};
}

QVariantList StudyCompanion::modelRouting() const
{
    QVariantList rows;
    for (const auto category : taskCategories()) {
        const auto key = taskCategoryKey(category);
        rows.append(QVariantMap{
            {QStringLiteral("key"), key},
            {QStringLiteral("label"), taskCategoryLabel(category)},
            {QStringLiteral("primary"), m_settings.value(QStringLiteral("model/route/%1/primary").arg(key)).toString()},
            {QStringLiteral("fallback"), m_settings.value(QStringLiteral("model/route/%1/fallback").arg(key)).toString()}
        });
    }
    return rows;
}

QString StudyCompanion::setModelRoute(const QString &task, const QString &primary,
                                      const QString &fallback)
{
    TaskCategory category;
    if (!taskCategoryForKey(task, &category))
        return tr("未知的任务类型。");
    const auto cleanPrimary = primary.trimmed();
    const auto cleanFallback = fallback.trimmed();
    if (!cleanPrimary.isEmpty() && cleanPrimary.compare(cleanFallback, Qt::CaseInsensitive) == 0
        && !cleanFallback.isEmpty())
        return tr("主模型和备用模型不能选择同一个供应商。");
    for (const auto &name : {cleanPrimary, cleanFallback}) {
        if (name.isEmpty())
            continue;
        const auto exists = std::any_of(m_modelProviders.cbegin(), m_modelProviders.cend(),
            [&name](const QVariant &value) {
                return value.toMap().value(QStringLiteral("name")).toString()
                    .compare(name, Qt::CaseInsensitive) == 0;
            });
        if (!exists)
            return tr("找不到供应商“%1”，它可能已被移除。").arg(name);
    }
    const auto prefix = QStringLiteral("model/route/%1/").arg(taskCategoryKey(category));
    if (cleanPrimary.isEmpty())
        m_settings.remove(prefix + QStringLiteral("primary"));
    else
        m_settings.setValue(prefix + QStringLiteral("primary"), cleanPrimary);
    if (cleanFallback.isEmpty())
        m_settings.remove(prefix + QStringLiteral("fallback"));
    else
        m_settings.setValue(prefix + QStringLiteral("fallback"), cleanFallback);
    emit modelRoutingChanged();
    return {};
}

bool StudyCompanion::replyRouteAllowed(const ReplyRoute &route, bool withSources) const
{
    if (!withSources || route.local)
        return true;
    return route.endpoint == ModelClient::endpointFor(m_baseUrl) && remoteKnowledgeAccess();
}

QList<StudyCompanion::ReplyRoute> StudyCompanion::replyRoutes(TaskCategory category, bool withSources) const
{
    QList<ReplyRoute> routes;
    const auto prefix = QStringLiteral("model/route/%1/").arg(taskCategoryKey(category));
    const auto addProvider = [this, &routes, withSources](const QString &name) {
        if (name.trimmed().isEmpty())
            return;
        const auto found = std::find_if(m_modelProviders.cbegin(), m_modelProviders.cend(),
            [&name](const QVariant &value) {
                return value.toMap().value(QStringLiteral("name")).toString()
                    .compare(name.trimmed(), Qt::CaseInsensitive) == 0;
            });
        if (found == m_modelProviders.cend())
            return;
        const auto provider = found->toMap();
        const auto baseUrl = provider.value(QStringLiteral("baseUrl")).toString().trimmed();
        const auto model = provider.value(QStringLiteral("model")).toString().trimmed();
        const auto endpoint = ModelClient::endpointFor(baseUrl);
        if (endpoint.isEmpty() || model.isEmpty())
            return;
        const bool same = endpoint == ModelClient::endpointFor(m_baseUrl);
        const auto key = same ? m_apiKey : LocalCredentials::read(endpoint);
        if (!key.isEmpty() && !ModelClient::canSendKeyTo(endpoint))
            return;
        ReplyRoute route{provider.value(QStringLiteral("name")).toString().trimmed(),
                         provider.value(QStringLiteral("name")).toString().trimmed(),
                         endpoint, model, key, ModelClient::isLocalEndpoint(endpoint)};
        if (!replyRouteAllowed(route, withSources))
            return;
        const auto duplicate = std::any_of(routes.cbegin(), routes.cend(), [&route](const ReplyRoute &existing) {
            return existing.endpoint == route.endpoint && existing.model == route.model;
        });
        if (!duplicate)
            routes.append(route);
    };
    addProvider(m_settings.value(prefix + QStringLiteral("primary")).toString());
    addProvider(m_settings.value(prefix + QStringLiteral("fallback")).toString());

    const auto endpoint = ModelClient::endpointFor(m_baseUrl);
    ReplyRoute current{tr("当前模型"), tr("当前模型"), endpoint, m_model, m_apiKey,
                       ModelClient::isLocalEndpoint(endpoint)};
    const auto duplicate = std::any_of(routes.cbegin(), routes.cend(), [&current](const ReplyRoute &route) {
        return route.endpoint == current.endpoint && route.model == current.model;
    });
    if (!endpoint.isEmpty() && !m_model.isEmpty() && !duplicate && replyRouteAllowed(current, withSources))
        routes.append(current);
    return routes;
}

void StudyCompanion::sendActiveReplyRoute()
{
    if (m_replyRouteIndex < 0 || m_replyRouteIndex >= m_replyRoutes.size())
        return;
    const auto &route = m_replyRoutes.at(m_replyRouteIndex);
    auto messages = m_replyBaseMessages;
    if (m_replyPromptPresent && m_replyPromptIndex >= 0 && m_replyPromptIndex < messages.size()) {
        const auto instructions = promptInstructions(route.endpoint);
        if (instructions.isEmpty())
            messages.removeAt(m_replyPromptIndex);
        else
            messages[m_replyPromptIndex] = routingMessage(QStringLiteral("system"), instructions);
    } else if (!m_replyPromptPresent) {
        const auto instructions = promptInstructions(route.endpoint);
        if (!instructions.isEmpty() && m_replyPromptIndex >= 0)
            messages.insert(qMin(m_replyPromptIndex, messages.size()), routingMessage(QStringLiteral("system"), instructions));
    }
    m_activeModelRoute = tr("%1 · %2 / %3").arg(m_replyTaskLabel, route.displayName, route.model);
    m_usageReportedForCurrentReply = false;
    m_publicPrefix.clear();
    clearLiveReasoning();
    emit modelRouteChanged();
    setReplyFeedback(Thinking, {}, tr("正在由 %1 回答").arg(route.displayName));
    m_client.send(route.endpoint, route.model, route.apiKey, messages, m_reasoningEffort,
                  qMax(0, m_replyOutputAllowance), m_replyOutputAllowance > 0);
}

void StudyCompanion::handleReplyFailure(const QString &reason, bool canceled)
{
    if (canceled || m_replyRouteIndex < 0 || m_replyRouteIndex + 1 >= m_replyRoutes.size()) {
        if (!canceled)
            recordDiagnostic(QStringLiteral("error"), QStringLiteral("model"), reason.left(200));
        const auto attempts = m_replyRouteIndex + 1;
        m_replyRoutes.clear();
        m_replyBaseMessages = {};
        m_replyPromptIndex = -1;
        m_replyPromptPresent = false;
        m_replyRouteIndex = -1;
        m_activeModelRoute.clear();
        emit modelRouteChanged();
        failReply(attempts > 1 && !canceled
            ? tr("%1 个模型路由均未完成回答。最后一次失败：%2").arg(attempts).arg(reason)
            : reason, canceled);
        return;
    }
    recordDiagnostic(QStringLiteral("warn"), QStringLiteral("model"),
        tr("模型路由 %1 失败，尝试下一个路由：%2")
            .arg(m_replyRoutes.at(m_replyRouteIndex).displayName, reason.left(200)));
    ++m_replyRouteIndex;
    m_inputTokens = m_contextTokenEstimate;
    m_outputTokens = 0;
    m_usageEstimated = true;
    emit usageChanged();
    sendActiveReplyRoute();
}
