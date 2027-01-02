#include "studycompanion.h"

#include <QGuiApplication>
#include <QTimer>
#include <QWindow>

#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

namespace {
constexpr int MinimumGameWatchInterval = 10;
constexpr int MaximumGameWatchInterval = 600;

int clampGameScreenIndex(int index)
{
    const int count = int(QGuiApplication::screens().size());
    if (count <= 0)
        return -1;
    return qBound(0, index, count - 1);
}
}

int StudyCompanion::gameScreenIndex() const
{
    return m_gameScreenIndex;
}

void StudyCompanion::setGameScreenIndex(int index)
{
    const int normalized = qMax(0, index);
    if (m_gameScreenIndex == normalized)
        return;
    m_gameScreenIndex = normalized;
    m_settings.setValue(QStringLiteral("game/screenIndex"), normalized);
    emit gameSettingsChanged();
}

bool StudyCompanion::gameScreenAware() const
{
    return m_gameScreenAware;
}

void StudyCompanion::setGameScreenAware(bool enabled)
{
    if (m_gameScreenAware == enabled)
        return;
    m_gameScreenAware = enabled;
    m_settings.setValue(QStringLiteral("game/screenAware"), enabled);
    emit gameSettingsChanged();
}

bool StudyCompanion::gameRealtimeWatch() const
{
    return m_gameRealtimeWatch;
}

void StudyCompanion::setGameRealtimeWatch(bool enabled)
{
    if (enabled) {
        if (m_gameRealtimeWatch)
            return;
        if (!configured()) {
            setGameWatchNotice(tr("请先在「工具与设置 → 模型」配置支持图片输入的模型，再开启实时看屏。"),
                               QStringLiteral("error"));
            emit gameRealtimeWatchChanged();
            return;
        }
        m_gameRealtimeWatch = true;
        if (!m_gameCompanionMode)
            setGameCompanionMode(true);
        m_gameWatchAwaitingReply = false;
        m_gameWatchTurn = GameWatchTurn::None;
        m_gameWatchPendingQuestion.clear();
        m_gameVoiceBackoff = 0;
        m_gameWatchPromptIndex = 0;
        m_gameWatchCountdown = 3;
        const bool voiceReady = m_gameWatchVoice && voiceRuntimeReady() && !voiceBuildBusy();
        setGameWatchNotice(voiceReady
            ? tr("实时看屏已开启：每隔 %1 秒看一次屏幕，空闲时会自动听你说话。").arg(m_gameWatchInterval)
            : tr("实时看屏已开启：每隔 %1 秒看一次屏幕。语音环境尚未就绪，会先用文字气泡陪聊。").arg(m_gameWatchInterval),
            QStringLiteral("neutral"));
        m_gameWatchTimer.start();
        updateGameWatchState();
        emit gameRealtimeWatchChanged();
        return;
    }
    if (!m_gameRealtimeWatch)
        return;
    m_gameRealtimeWatch = false;
    m_gameWatchTimer.stop();
    m_gameWatchAwaitingReply = false;
    m_gameWatchTurn = GameWatchTurn::None;
    m_gameWatchPendingQuestion.clear();
    m_gameVoiceBackoff = 0;
    m_gameWatchCountdown = 0;
    if (voiceListening() && m_voiceAmbient)
        stopVoiceInput();
    else if (voiceSpeaking())
        stopVoice();
    setGameWatchNotice(tr("实时看屏已关闭。"), QStringLiteral("neutral"));
    updateGameWatchState();
    emit gameRealtimeWatchChanged();
}

int StudyCompanion::gameWatchInterval() const
{
    return m_gameWatchInterval;
}

void StudyCompanion::setGameWatchInterval(int seconds)
{
    const int normalized = qBound(MinimumGameWatchInterval, seconds, MaximumGameWatchInterval);
    if (m_gameWatchInterval == normalized)
        return;
    m_gameWatchInterval = normalized;
    m_settings.setValue(QStringLiteral("game/watchInterval"), normalized);
    if (m_gameRealtimeWatch && m_gameWatchCountdown > normalized)
        m_gameWatchCountdown = normalized;
    emit gameSettingsChanged();
    emit gameWatchChanged();
}

bool StudyCompanion::gameWatchVoice() const
{
    return m_gameWatchVoice;
}

void StudyCompanion::setGameWatchVoice(bool enabled)
{
    if (m_gameWatchVoice == enabled)
        return;
    m_gameWatchVoice = enabled;
    m_settings.setValue(QStringLiteral("game/watchVoice"), enabled);
    if (!enabled && voiceListening() && m_voiceAmbient)
        stopVoiceInput();
    if (enabled)
        m_gameVoiceBackoff = 0;
    emit gameSettingsChanged();
    updateGameWatchState();
    emit gameWatchChanged();
}

QString StudyCompanion::gameWatchState() const
{
    return m_gameWatchState;
}

int StudyCompanion::gameWatchCountdown() const
{
    return m_gameWatchCountdown;
}

QString StudyCompanion::gameWatchNotice() const
{
    return m_gameWatchNotice;
}

QString StudyCompanion::gameWatchNoticeState() const
{
    return m_gameWatchNoticeState;
}

bool StudyCompanion::gameWatchPaused() const
{
    return doNotDisturb() || focusing();
}

void StudyCompanion::setGameWatchNotice(const QString &message, const QString &state)
{
    const QString nextState = state.isEmpty() ? QStringLiteral("neutral") : state;
    if (m_gameWatchNotice == message && m_gameWatchNoticeState == nextState)
        return;
    m_gameWatchNotice = message;
    m_gameWatchNoticeState = nextState;
    emit gameWatchChanged();
}

void StudyCompanion::updateGameWatchState()
{
    QString nextState = QStringLiteral("off");
    if (m_gameRealtimeWatch) {
        if (gameWatchPaused())
            nextState = QStringLiteral("paused");
        else if (m_gameWatchAwaitingReply || preparingVision() || !m_gameWatchPendingQuestion.isEmpty() || chatBusy())
            nextState = QStringLiteral("thinking");
        else if (voiceSpeaking())
            nextState = QStringLiteral("speaking");
        else if (voiceListening() && m_voiceAmbient)
            nextState = QStringLiteral("listening");
        else
            nextState = QStringLiteral("waiting");
    }
    if (m_gameWatchState == nextState)
        return;
    m_gameWatchState = nextState;
    emit gameWatchChanged();
}

QString StudyCompanion::nextGameWatchPrompt()
{
    static const QList<QString> rotation{
        tr("（实时看屏）这是我此刻屏幕上的画面。先和上一刻对比有没有新变化，再像坐在我旁边的同伴一样，"
           "用一到三句自然口语主动开口：可以点评局势、提醒我注意什么，或者好奇地问我一句。"
           "只依据画面里看得清的内容，看不清的文字或数值不要猜。回答会直接朗读，请简短、口语化，不要用列表或 Markdown。"),
        tr("（实时看屏）再看一眼现在的画面。挑一个值得说的细节、机会或风险，用两三句轻松的话和我聊聊，"
           "并给我一个当下就能用的小建议。如果上一轮已经说过类似内容，就换个角度或提到新的变化。"
           "只讲画面里看得清的内容，简短自然，适合朗读。"),
        tr("（实时看屏）我又看了一眼你的屏幕。如果画面有新进展，就简短点评一下或给个小提示；"
           "如果几乎没有变化，就别重复刚才的话，可以问我一句和当前画面有关的问题，或者说说你注意到的新细节。"
           "保持一到三句口语，不要列清单，看不清的不要编造。"),
        tr("（实时看屏）看看现在的屏幕，判断我可能正在忙什么或需要什么帮助，然后像陪玩的朋友一样自然地开个话头，"
           "可以是一个观察、一句提醒或一个轻松的问题。只根据画面里看得清的线索，不要假装知道我画面外的想法，"
           "也不要编造看不清的文字或数字。回答简短口语化，适合直接朗读。")};
    const QString prompt = rotation.at(m_gameWatchPromptIndex % rotation.size());
    m_gameWatchPromptIndex = (m_gameWatchPromptIndex + 1) % rotation.size();
    return prompt;
}

void StudyCompanion::beginGameObservation()
{
    if (!m_gameRealtimeWatch || chatBlocked() || m_gameWatchAwaitingReply || preparingVision())
        return;
    if (!configured()) {
        setGameWatchNotice(tr("请先在「工具与设置 → 模型」配置支持图片输入的模型。"), QStringLiteral("error"));
        m_gameWatchCountdown = qMax(10, m_gameWatchInterval);
        return;
    }
    refreshBudgetDay();
    if (m_tokenBudget.limited() && m_tokenBudget.outputAllowance(0) < 32) {
        setGameWatchNotice(tr("今日 token 预算已不足，实时看屏已暂停。可在「模型设置」调整预算，或明天继续。"),
                           QStringLiteral("error"));
        m_gameWatchCountdown = qMax(10, m_gameWatchInterval);
        return;
    }
    const int screenIndex = clampGameScreenIndex(m_gameScreenIndex);
    const QUrl screenshot = screenIndex >= 0 ? captureVisionScreen(screenIndex) : QUrl();
    if (screenshot.isEmpty()) {
        clearVisionScreenshots();
        setGameWatchNotice(tr("无法截取所选屏幕，请确认屏幕可用，或在游戏陪玩页刷新屏幕列表。"), QStringLiteral("error"));
        m_gameWatchCountdown = qMax(10, m_gameWatchInterval);
        return;
    }
    const QString prompt = nextGameWatchPrompt();
    m_gameWatchTurn = GameWatchTurn::Observation;
    m_gameWatchAwaitingReply = true;
    m_gameWatchCountdown = 0;
    const bool sent = sendVisionQuestion(prompt, QVariantList{screenshot}, modelDestination());
    if (!sent) {
        m_gameWatchTurn = GameWatchTurn::None;
        m_gameWatchAwaitingReply = false;
        clearVisionScreenshots();
        const QString reason = chatError().trimmed();
        setGameWatchNotice(reason.isEmpty() ? tr("无法发送实时看屏请求，请稍后再试。")
                                            : tr("无法发送实时看屏请求：%1").arg(reason.left(160)),
                           QStringLiteral("error"));
        m_gameWatchCountdown = qMax(10, m_gameWatchInterval);
        return;
    }
    setGameWatchNotice(tr("正在看你的屏幕，想想怎么开口…"), QStringLiteral("busy"));
}

void StudyCompanion::handleGameWatchTranscript(const QString &text)
{
    if (!m_gameRealtimeWatch || !m_voiceAmbient)
        return;
    const QString question = text.trimmed();
    if (question.isEmpty())
        return;
    m_gameVoiceBackoff = 0;
    m_gameWatchPendingQuestion = question.left(3900);
    trySendGameWatchVoiceQuestion();
}

void StudyCompanion::trySendGameWatchVoiceQuestion()
{
    if (!m_gameRealtimeWatch || m_gameWatchPendingQuestion.isEmpty())
        return;
    if (chatBlocked() || preparingVision() || m_gameWatchAwaitingReply)
        return;
    const QString question = m_gameWatchPendingQuestion;
    if (!configured()) {
        m_gameWatchPendingQuestion.clear();
        setGameWatchNotice(tr("请先在「工具与设置 → 模型」配置模型，再说给我听。"), QStringLiteral("error"));
        return;
    }
    const int screenIndex = clampGameScreenIndex(m_gameScreenIndex);
    const QUrl screenshot = screenIndex >= 0 ? captureVisionScreen(screenIndex) : QUrl();
    m_gameWatchTurn = GameWatchTurn::VoiceQuestion;
    m_gameWatchAwaitingReply = true;
    const bool sent = screenshot.isEmpty()
        ? sendMessage(question)
        : sendVisionQuestion(question, QVariantList{screenshot}, modelDestination());
    if (!sent) {
        m_gameWatchTurn = GameWatchTurn::None;
        m_gameWatchAwaitingReply = false;
        clearVisionScreenshots();
        const QString reason = chatError().trimmed();
        setGameWatchNotice(reason.isEmpty() ? tr("没能发送你说的话，请再说一次。")
                                            : tr("没能发送你说的话：%1").arg(reason.left(160)),
                           QStringLiteral("error"));
        m_gameWatchPendingQuestion.clear();
        return;
    }
    m_gameWatchPendingQuestion.clear();
    setGameWatchNotice(screenshot.isEmpty()
        ? tr("没能截到当前屏幕，先按普通语音消息回答你。")
        : tr("听到了，正在结合屏幕想怎么回答你…"), QStringLiteral("busy"));
}

void StudyCompanion::handleGameWatchReplyFinished()
{
    const bool wasWatchTurn = m_gameWatchTurn != GameWatchTurn::None;
    m_gameWatchAwaitingReply = false;
    m_gameWatchTurn = GameWatchTurn::None;
    if (!m_gameRealtimeWatch)
        return;
    m_gameWatchCountdown = m_gameWatchInterval;
    if (wasWatchTurn)
        setGameWatchNotice(tr("下一次看屏观察在 %1 秒后。").arg(m_gameWatchInterval), QStringLiteral("neutral"));
    updateGameWatchState();
    emit gameWatchChanged();
}

bool StudyCompanion::askGameScreenNow(const QString &question, int screenIndex)
{
    const QString cleaned = question.trimmed();
    if (!m_gameRealtimeWatch || cleaned.isEmpty() || cleaned.size() > 3900
        || chatBlocked() || preparingVision() || m_gameWatchAwaitingReply || !configured())
        return false;
    setGameScreenIndex(screenIndex);
    if (voiceBusy()) {
        if (voiceListening() && m_voiceAmbient)
            stopVoiceInput();
        else if (voiceSpeaking())
            stopVoice();
    }
    if (voiceBusy())
        return false;
    const int index = clampGameScreenIndex(screenIndex);
    const QUrl screenshot = index >= 0 ? captureVisionScreen(index) : QUrl();
    if (screenshot.isEmpty()) {
        clearVisionScreenshots();
        setGameWatchNotice(tr("无法截取所选屏幕，请确认屏幕可用，或在游戏陪玩页刷新屏幕列表。"), QStringLiteral("error"));
        return false;
    }
    m_gameWatchTurn = GameWatchTurn::ManualQuestion;
    m_gameWatchAwaitingReply = true;
    m_gameWatchCountdown = m_gameWatchInterval;
    const bool sent = sendVisionQuestion(cleaned, QVariantList{screenshot}, modelDestination());
    if (!sent) {
        m_gameWatchTurn = GameWatchTurn::None;
        m_gameWatchAwaitingReply = false;
        clearVisionScreenshots();
        const QString reason = chatError().trimmed();
        setGameWatchNotice(reason.isEmpty() ? tr("无法发送看屏提问，请稍后再试。")
                                            : tr("无法发送看屏提问：%1").arg(reason.left(160)),
                           QStringLiteral("error"));
        return false;
    }
    setGameWatchNotice(tr("正在看屏幕并思考怎么回答你…"), QStringLiteral("busy"));
    updateGameWatchState();
    emit gameWatchChanged();
    return true;
}

void StudyCompanion::handleGameWatchReplyFailed()
{
    if (!m_gameRealtimeWatch)
        return;
    if (!m_gameWatchAwaitingReply && m_gameWatchTurn == GameWatchTurn::None)
        return;
    m_gameWatchAwaitingReply = false;
    m_gameWatchTurn = GameWatchTurn::None;
    m_gameWatchCountdown = qMax(10, m_gameWatchInterval);
    const QString reason = chatError().trimmed();
    setGameWatchNotice(reason.isEmpty() ? tr("这次没能完成看屏回答，稍后会再试一次。")
                                        : tr("这次没能完成看屏回答：%1").arg(reason.left(160)),
                       QStringLiteral("error"));
    updateGameWatchState();
    emit gameWatchChanged();
}

void StudyCompanion::handleGameWatchVoiceFinished(const QString &mode, bool ambient, int exitCode, bool wasStopping)
{
    if (!m_gameRealtimeWatch)
        return;
    if (mode == QStringLiteral("speak"))
        m_gameWatchCountdown = m_gameWatchInterval;
    if (mode == QStringLiteral("listen") && ambient) {
        if (!wasStopping && exitCode != 0) {
            m_gameVoiceBackoff = qBound(4, m_gameVoiceBackoff > 0 ? m_gameVoiceBackoff * 2 : 4, 60);
            const QString reason = voiceStatus().trimmed();
            setGameWatchNotice(reason.isEmpty() ? tr("语音听写暂时不可用，稍后会自动重试。")
                                                : tr("语音听写暂时不可用：%1").arg(reason.left(160)),
                               QStringLiteral("error"));
        } else if (wasStopping || exitCode == 0) {
            m_gameVoiceBackoff = 0;
        }
    }
    updateGameWatchState();
    emit gameWatchChanged();
}

void StudyCompanion::gameWatchTick()
{
    if (!m_gameRealtimeWatch)
        return;
    if (m_gameVoiceBackoff > 0)
        --m_gameVoiceBackoff;
    if (gameWatchPaused()) {
        if (voiceListening() && m_voiceAmbient)
            stopVoiceInput();
        updateGameWatchState();
        emit gameWatchChanged();
        return;
    }
    if (m_gameWatchCountdown > 0)
        --m_gameWatchCountdown;
    if (chatBlocked() || preparingVision()) {
        if (voiceListening() && m_voiceAmbient)
            stopVoiceInput();
        updateGameWatchState();
        emit gameWatchChanged();
        return;
    }
    if (m_gameWatchAwaitingReply) {
        updateGameWatchState();
        emit gameWatchChanged();
        return;
    }
    if (!m_gameWatchPendingQuestion.isEmpty()) {
        if (!chatBlocked())
            trySendGameWatchVoiceQuestion();
        updateGameWatchState();
        emit gameWatchChanged();
        return;
    }
    if (m_gameWatchCountdown <= 0) {
        if (voiceBusy()) {
            if (voiceListening() && m_voiceAmbient) {
                stopVoiceInput();
            }
            if (voiceBusy() || voiceSpeaking()) {
                updateGameWatchState();
                emit gameWatchChanged();
                return;
            }
        }
        beginGameObservation();
        updateGameWatchState();
        emit gameWatchChanged();
        return;
    }
    const bool voiceWanted = m_gameWatchVoice && voiceRuntimeReady() && !voiceBuildBusy();
    if (voiceWanted && !chatBlocked() && !preparingVision() && !voiceBusy()
        && m_gameVoiceBackoff == 0)
        startAmbientListening();
    updateGameWatchState();
    emit gameWatchChanged();
}

bool StudyCompanion::setWindowCaptureExcluded(QObject *window, bool excluded)
{
#ifdef Q_OS_WIN
    auto *native = qobject_cast<QWindow *>(window);
    if (!native)
        return false;
    const HWND handle = reinterpret_cast<HWND>(native->winId());
    if (!handle)
        return false;
    constexpr DWORD excludeFromCapture = 0x00000011; // WDA_EXCLUDEFROMCAPTURE (Windows 10 2004+)
    return SetWindowDisplayAffinity(handle, excluded ? excludeFromCapture : WDA_NONE) != 0;
#else
    Q_UNUSED(window);
    Q_UNUSED(excluded);
    return false;
#endif
}
