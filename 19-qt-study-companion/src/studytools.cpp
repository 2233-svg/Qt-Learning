#include "studycompanion.h"
#include "dailytoolclient.h"

#include <QDesktopServices>
#include <QFileDialog>
#include <QFileInfo>
#include <QStandardPaths>
#include <QSysInfo>

#include <utility>

void StudyCompanion::finishDailyTool(const QString &answer)
{
    const auto question = std::exchange(m_dailyToolQuestion, {});
    m_retryInput.clear();
    m_dailyRetryTool.clear();
    m_dailyRetryArgument.clear();
    showLocalReply(question, answer);
    emit busyChanged();
}

void StudyCompanion::failDailyTool(const QString &reason)
{
    m_dailyRetryTool = std::exchange(m_dailyToolCommand, {});
    m_dailyRetryArgument = std::exchange(m_dailyToolArgument, {});
    const auto question = std::exchange(m_dailyToolQuestion, {});
    recordDiagnostic(QStringLiteral("warn"), QStringLiteral("tool"), tr("日常工具失败：%1").arg(reason.left(200)));
    showLocalReply(question, reason);
    if (!m_dailyRetryTool.isEmpty())
        m_retryInput = question;
    emit busyChanged();
}

bool StudyCompanion::runDailyTool(const QString &tool, const QString &argument)
{
    if (chatBlocked())
        return false;
    const auto input = argument.simplified();
    const bool weather = tool == QStringLiteral("weather");
    const bool search = tool == QStringLiteral("search");
    if (!weather && !search && tool != QStringLiteral("clock") && tool != QStringLiteral("agenda")
        && tool != QStringLiteral("todo") && tool != QStringLiteral("system"))
        return false;
    noteUserInteraction();
    noteChatActivity();
    m_retryInput.clear();
    m_visionParts = {};
    if (tool == QStringLiteral("clock")) {
        showLocalReply(tr("当前时间"), QLocale().toString(QDateTime::currentDateTime(), QLocale::LongFormat));
        return true;
    }
    if (tool == QStringLiteral("agenda")) {
        QStringList entries;
        const auto tasks = studyPlan(true, 0);
        for (const auto &task : tasks) {
            const auto item = task.toMap();
            if (item.value(QStringLiteral("completed")).toBool())
                continue;
            const auto time = item.value(QStringLiteral("time")).toString();
            entries.append(QStringLiteral("• %1 %2 %3").arg(item.value(QStringLiteral("date")).toString(), time,
                                                            item.value(QStringLiteral("title")).toString()));
            if (entries.size() == 12)
                break;
        }
        showLocalReply(tr("今日日程"), entries.isEmpty()
            ? tr("今天和逾期计划中没有未完成的条目。") : entries.join(u'\n'));
        return true;
    }
    if (tool == QStringLiteral("todo")) {
        if (input.isEmpty() || input.size() > 180 || sanitizeForDisplay(input) != input) {
            showLocalReply(tr("添加待办"), tr("请输入待办名称，例如 /待办 整理今天的课堂笔记。"));
            return false;
        }
        const bool saved = saveStudyTask({}, QStringLiteral("task"), input, studyToday());
        showLocalReply(tr("添加待办 · %1").arg(input),
                       saved ? tr("已添加到今天的学习计划。") : tr("无法保存待办，请重试。"));
        return saved;
    }
    if (tool == QStringLiteral("system")) {
        showLocalReply(tr("系统信息"), tr("%1 · %2\nQt %3").arg(
            QSysInfo::prettyProductName(), QSysInfo::currentCpuArchitecture(), QString::fromLatin1(qVersion())));
        return true;
    }
    const auto question = weather ? tr("查询天气 · %1").arg(input) : tr("联机搜索 · %1").arg(input);
    if (input.isEmpty() || input.size() > 180 || sanitizeForDisplay(input) != input) {
        showLocalReply(weather ? tr("查询天气") : tr("联机搜索"),
            weather ? tr("请输入城市名称，例如 /天气 杭州。")
                    : tr("请输入 180 字以内的公开关键词，例如 /搜索 电路设计。"));
        return false;
    }

    m_dailyToolQuestion = question;
    m_dailyToolCommand = tool;
    m_dailyToolArgument = input;
    setError({});
    if (!(search ? m_dailyTools->querySearch(input) : m_dailyTools->queryWeather(input))) {
        m_dailyToolQuestion.clear();
        m_dailyToolCommand.clear();
        m_dailyToolArgument.clear();
        return false;
    }
    return true;
}

bool StudyCompanion::openDailyLocation(const QString &location, const QString &query)
{
    if (location == QStringLiteral("downloads") || location == QStringLiteral("documents")) {
        const auto folder = QStandardPaths::writableLocation(location == QStringLiteral("downloads")
            ? QStandardPaths::DownloadLocation : QStandardPaths::DocumentsLocation);
        return !folder.isEmpty() && QDesktopServices::openUrl(QUrl::fromLocalFile(folder));
    }
    if (location != QStringLiteral("browserSearch") || query.trimmed().isEmpty() || query.size() > 180
        || sanitizeForDisplay(query) != query)
        return false;
    return QDesktopServices::openUrl(DailyToolClient::withQuery(
        QUrl(QStringLiteral("https://www.bing.com/search")), {{QStringLiteral("q"), query.trimmed()}}));
}

void StudyCompanion::inspectDailyFile()
{
    if (chatBlocked())
        return;
    const auto path = QFileDialog::getOpenFileName(nullptr, tr("选择要查看属性的本机文件"));
    const QFileInfo file(path);
    if (path.isEmpty() || !file.isFile())
        return;
    showLocalReply(tr("查看本机文件属性"), tr("%1\n大小 %2\n修改时间 %3").arg(
        file.fileName(), QLocale().formattedDataSize(file.size()),
        QLocale().toString(file.lastModified(), QLocale::ShortFormat)));
}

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
            return result(m_knowledge.reinforce(
                arguments.value(QStringLiteral("evidence")).value<QList<KnowledgeBlock>>(), source));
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
