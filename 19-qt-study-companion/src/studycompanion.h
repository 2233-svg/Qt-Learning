#pragma once

#include "avatarimporter.h"
#include "modelclient.h"

#include <QJsonArray>
#include <QDateTime>
#include <QHash>
#include <QJsonObject>
#include <QProcess>
#include <QSqlDatabase>
#include <QSettings>
#include "knowledgestore.h"
#include "documentimport.h"
#include "localembeddings.h"
#include "modelrouting.h"
#include "appdiagnostics.h"
#include "skilllibrary.h"
#include "remoteaccessserver.h"
#include <QStringList>
#include <QTimer>
#include <QVariantList>
#include <QVariantMap>
#include <QWindow>
#include <QImage>
#include <QtQml/qqmlregistration.h>
#include <functional>
#include <memory>

class QThread;
class QTemporaryDir;
class DailyToolClient;

class StudyCompanion : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("StudyCompanion is created by the application")

    Q_PROPERTY(QString baseUrl READ baseUrl NOTIFY settingsChanged)
    Q_PROPERTY(QString model READ model NOTIFY settingsChanged)
    Q_PROPERTY(QString persona READ persona NOTIFY settingsChanged)
    Q_PROPERTY(QString reasoningEffort READ reasoningEffort NOTIFY settingsChanged)
    Q_PROPERTY(bool showReasoning READ showReasoning NOTIFY settingsChanged)
    Q_PROPERTY(QString liveReasoning READ liveReasoning NOTIFY reasoningChanged)
    Q_PROPERTY(bool reasoningAvailable READ reasoningAvailable NOTIFY reasoningChanged)
    Q_PROPERTY(QString defaultPersona READ defaultPersona NOTIFY characterChanged)
    Q_PROPERTY(QVariantList promptLibrary READ promptLibrary NOTIFY promptLibraryChanged)
    Q_PROPERTY(bool promptLibraryRemoteAllowed READ promptLibraryRemoteAllowed NOTIFY promptLibraryChanged)
    Q_PROPERTY(QString modelDestination READ modelDestination NOTIFY settingsChanged)
    Q_PROPERTY(bool modelDestinationLocal READ modelDestinationLocal NOTIFY settingsChanged)
    Q_PROPERTY(QString characterId READ characterId NOTIFY characterChanged)
    Q_PROPERTY(QString characterName READ characterName NOTIFY characterChanged)
    Q_PROPERTY(QVariantList characterSources READ characterSources NOTIFY characterChanged)
    Q_PROPERTY(bool hasApiKey READ hasApiKey NOTIFY settingsChanged)
    Q_PROPERTY(bool localKeyStorage READ localKeyStorage CONSTANT)
    Q_PROPERTY(bool configured READ configured NOTIFY settingsChanged)
    Q_PROPERTY(bool modelOperationBusy READ modelOperationBusy NOTIFY modelConnectionChanged)
    Q_PROPERTY(QString modelOperationStatus READ modelOperationStatus NOTIFY modelConnectionChanged)
    Q_PROPERTY(QStringList availableModels READ availableModels NOTIFY modelConnectionChanged)
    Q_PROPERTY(QVariantList modelProviders READ modelProviders NOTIFY modelProvidersChanged)
    Q_PROPERTY(QVariantList modelRouting READ modelRouting NOTIFY modelRoutingChanged)
    Q_PROPERTY(QString activeModelRoute READ activeModelRoute NOTIFY modelRouteChanged)
    Q_PROPERTY(QString lastModelRoute READ lastModelRoute NOTIFY modelRouteChanged)
    Q_PROPERTY(int dailyTokenBudget READ dailyTokenBudget NOTIFY budgetChanged)
    Q_PROPERTY(int dailyTokensUsed READ dailyTokensUsed NOTIFY budgetChanged)
    Q_PROPERTY(int dailyTokensRemaining READ dailyTokensRemaining NOTIFY budgetChanged)
    Q_PROPERTY(QString budgetNotice READ budgetNotice NOTIFY budgetChanged)
    Q_PROPERTY(QString budgetState READ budgetState NOTIFY budgetChanged)
    Q_PROPERTY(QString companionMood READ companionMood NOTIFY companionMoodChanged)
    Q_PROPERTY(QString companionMoodLabel READ companionMoodLabel NOTIFY companionMoodChanged)
    Q_PROPERTY(QString relationshipStage READ relationshipStage NOTIFY relationshipChanged)
    Q_PROPERTY(QString relationshipStageHint READ relationshipStageHint NOTIFY relationshipChanged)
    Q_PROPERTY(int bondPoints READ bondPoints NOTIFY relationshipChanged)
    Q_PROPERTY(bool autonomousBehavior READ autonomousBehavior WRITE setAutonomousBehavior NOTIFY behaviorSettingsChanged)
    Q_PROPERTY(QString appVersion READ appVersion CONSTANT)
    Q_PROPERTY(QVariantList diagnosticLogs READ diagnosticLogs NOTIFY diagnosticsChanged)
    Q_PROPERTY(QString diagnosticsStatus READ diagnosticsStatus NOTIFY diagnosticsChanged)
    Q_PROPERTY(QString lastCrashNotice READ lastCrashNotice NOTIFY diagnosticsChanged)
    Q_PROPERTY(QString updateStatus READ updateStatus NOTIFY updateChanged)
    Q_PROPERTY(bool checkingForUpdates READ checkingForUpdates NOTIFY updateChanged)
    Q_PROPERTY(bool updateAvailable READ updateAvailable NOTIFY updateChanged)
    Q_PROPERTY(QString updateVersion READ updateVersion NOTIFY updateChanged)
    Q_PROPERTY(QString updateUrl READ updateUrl NOTIFY updateChanged)
    Q_PROPERTY(QString updateNotes READ updateNotes NOTIFY updateChanged)
    Q_PROPERTY(QVariantList skills READ skills NOTIFY skillsChanged)
    Q_PROPERTY(QString skillStatus READ skillStatus NOTIFY skillsChanged)
    Q_PROPERTY(QVariantList profiles READ profiles NOTIFY profileChanged)
    Q_PROPERTY(QString activeProfile READ activeProfile NOTIFY profileChanged)
    Q_PROPERTY(QString profileStatus READ profileStatus NOTIFY profileChanged)
    Q_PROPERTY(bool remoteAccessEnabled READ remoteAccessEnabled NOTIFY remoteAccessChanged)
    Q_PROPERTY(QString remoteAccessUrl READ remoteAccessUrl NOTIFY remoteAccessChanged)
    Q_PROPERTY(QString remoteAccessStatus READ remoteAccessStatus NOTIFY remoteAccessChanged)
    Q_PROPERTY(QUrl avatarRig READ avatarRig NOTIFY avatarRigChanged)
    Q_PROPERTY(bool importingAvatar READ importingAvatar NOTIFY importingAvatarChanged)
    Q_PROPERTY(bool customAvatar READ customAvatar NOTIFY avatarRigChanged)
    Q_PROPERTY(QString avatarName READ avatarName NOTIFY avatarRigChanged)
    Q_PROPERTY(QString selectedPreset READ selectedPreset NOTIFY avatarRigChanged)
    Q_PROPERTY(QVariantList avatarPresets READ avatarPresets CONSTANT)
    Q_PROPERTY(QVariantList chat READ chat NOTIFY chatChanged)
    Q_PROPERTY(bool hasOlderChat READ hasOlderChat NOTIFY chatChanged)
    Q_PROPERTY(QString chatStorageStatus READ chatStorageStatus NOTIFY chatChanged)
    Q_PROPERTY(QVariantList chatPins READ chatPins NOTIFY chatPinsChanged)
    Q_PROPERTY(QVariantMap chatSearch READ chatSearch NOTIFY chatSearchChanged)
    Q_PROPERTY(QVariantList chatBranches READ chatBranches NOTIFY chatBranchesChanged)
    Q_PROPERTY(QString activeChatBranch READ activeChatBranch NOTIFY chatBranchesChanged)
    Q_PROPERTY(QString dataMigrationStatus READ dataMigrationStatus NOTIFY dataMigrationChanged)
    Q_PROPERTY(QVariantMap automaticBackup READ automaticBackup NOTIFY dataMigrationChanged)
    Q_PROPERTY(QString dataRestorePreview READ dataRestorePreview NOTIFY dataMigrationChanged)
    Q_PROPERTY(bool dataRestorePending READ dataRestorePending NOTIFY dataMigrationChanged)
    Q_PROPERTY(QVariantList requestContext READ requestContext NOTIFY contextChanged)
    Q_PROPERTY(bool preparingVision READ preparingVision NOTIFY busyChanged)
    Q_PROPERTY(QString dailyToolActivity READ dailyToolActivity NOTIFY busyChanged)
    Q_PROPERTY(int contextTokenEstimate READ contextTokenEstimate NOTIFY contextChanged)
    Q_PROPERTY(int inputTokens READ inputTokens NOTIFY usageChanged)
    Q_PROPERTY(int outputTokens READ outputTokens NOTIFY usageChanged)
    Q_PROPERTY(int totalInputTokens READ totalInputTokens NOTIFY usageChanged)
    Q_PROPERTY(int totalOutputTokens READ totalOutputTokens NOTIFY usageChanged)
    Q_PROPERTY(bool usageEstimated READ usageEstimated NOTIFY usageChanged)
    Q_PROPERTY(bool chatBusy READ chatBusy NOTIFY busyChanged)
    Q_PROPERTY(bool chatBlocked READ chatBlocked NOTIFY busyChanged)
    Q_PROPERTY(bool busy READ busy NOTIFY busyChanged)
    Q_PROPERTY(QString chatError READ chatError NOTIFY chatErrorChanged)
    Q_PROPERTY(bool canRetry READ canRetry NOTIFY chatErrorChanged)
    Q_PROPERTY(ReplyStage replyStage READ replyStage NOTIFY replyFeedbackChanged)
    Q_PROPERTY(QString replyTone READ replyTone NOTIFY replyFeedbackChanged)
    Q_PROPERTY(QString replySummary READ replySummary NOTIFY replyFeedbackChanged)
    Q_PROPERTY(bool alwaysOnTop READ alwaysOnTop WRITE setAlwaysOnTop NOTIFY alwaysOnTopChanged)
    Q_PROPERTY(bool gameCompanionMode READ gameCompanionMode WRITE setGameCompanionMode NOTIFY gameCompanionModeChanged)
    Q_PROPERTY(int gameScreenIndex READ gameScreenIndex WRITE setGameScreenIndex NOTIFY gameSettingsChanged)
    Q_PROPERTY(bool gameScreenAware READ gameScreenAware WRITE setGameScreenAware NOTIFY gameSettingsChanged)
    Q_PROPERTY(bool gameRealtimeWatch READ gameRealtimeWatch WRITE setGameRealtimeWatch NOTIFY gameRealtimeWatchChanged)
    Q_PROPERTY(int gameWatchInterval READ gameWatchInterval WRITE setGameWatchInterval NOTIFY gameSettingsChanged)
    Q_PROPERTY(bool gameWatchVoice READ gameWatchVoice WRITE setGameWatchVoice NOTIFY gameSettingsChanged)
    Q_PROPERTY(QString gameWatchState READ gameWatchState NOTIFY gameWatchChanged)
    Q_PROPERTY(int gameWatchCountdown READ gameWatchCountdown NOTIFY gameWatchChanged)
    Q_PROPERTY(QString gameWatchNotice READ gameWatchNotice NOTIFY gameWatchChanged)
    Q_PROPERTY(QString gameWatchNoticeState READ gameWatchNoticeState NOTIFY gameWatchChanged)
    Q_PROPERTY(bool voiceAmbientListening READ voiceAmbientListening NOTIFY voiceChanged)
    Q_PROPERTY(int avatarSize READ avatarSize WRITE setAvatarSize NOTIFY avatarSizeChanged)
    Q_PROPERTY(int avatarSizeMaximum READ avatarSizeMaximum CONSTANT)
    Q_PROPERTY(bool focusPaused READ focusPaused NOTIFY focusChanged)
    Q_PROPERTY(bool focusing READ focusing NOTIFY focusChanged)
    Q_PROPERTY(bool reviewPending READ reviewPending NOTIFY focusChanged)
    Q_PROPERTY(int remainingSeconds READ remainingSeconds NOTIFY focusChanged)
    Q_PROPERTY(int totalSeconds READ totalSeconds NOTIFY focusChanged)
    Q_PROPERTY(int focusMinutes READ focusMinutes NOTIFY focusChanged)
    Q_PROPERTY(QString focusGoal READ focusGoal NOTIFY focusChanged)
    Q_PROPERTY(bool autoSpeak READ autoSpeak WRITE setAutoSpeak NOTIFY voiceChanged)
    Q_PROPERTY(int voiceVolume READ voiceVolume WRITE setVoiceVolume NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceRuntimeReady READ voiceRuntimeReady NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceBusy READ voiceBusy NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceBuildBusy READ voiceBuildBusy NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceListening READ voiceListening NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceSpeaking READ voiceSpeaking NOTIFY voiceChanged)
    Q_PROPERTY(QString voiceStatus READ voiceStatus NOTIFY voiceChanged)
    Q_PROPERTY(QString voiceStatusState READ voiceStatusState NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceCanRetry READ voiceCanRetry NOTIFY voiceChanged)
    Q_PROPERTY(bool officialVoiceReady READ officialVoiceReady NOTIFY voiceChanged)
    Q_PROPERTY(int officialVoiceClipCount READ officialVoiceClipCount NOTIFY voiceChanged)
    Q_PROPERTY(bool officialVoiceBuildBusy READ officialVoiceBuildBusy NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceModelReady READ voiceModelReady NOTIFY voiceChanged)
    Q_PROPERTY(bool zeroShotVoiceReady READ zeroShotVoiceReady NOTIFY voiceChanged)
    Q_PROPERTY(bool zeroShotVoiceBusy READ zeroShotVoiceBusy NOTIFY voiceChanged)
    Q_PROPERTY(QString zeroShotVoiceStatus READ zeroShotVoiceStatus NOTIFY voiceChanged)
    Q_PROPERTY(QString zeroShotVoiceState READ zeroShotVoiceState NOTIFY voiceChanged)
    Q_PROPERTY(bool voiceTrainerBusy READ voiceTrainerBusy NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QString voiceTrainerStatus READ voiceTrainerStatus NOTIFY voiceTrainerChanged)
    Q_PROPERTY(int voiceTrainerProgress READ voiceTrainerProgress NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QString voiceTrainerHardware READ voiceTrainerHardware NOTIFY voiceTrainerChanged)
    Q_PROPERTY(bool voiceTrainerFailed READ voiceTrainerFailed NOTIFY voiceTrainerChanged)
    Q_PROPERTY(bool voiceSetupService READ voiceSetupService NOTIFY voiceTrainerChanged)
    Q_PROPERTY(bool voiceServiceStopping READ voiceServiceStopping NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QString voiceTrainerMode READ voiceTrainerMode NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QString voiceTrainerLog READ voiceTrainerLog NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QStringList voiceGptWeights READ voiceGptWeights NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QStringList voiceSovitsWeights READ voiceSovitsWeights NOTIFY voiceTrainerChanged)
    Q_PROPERTY(QString voiceActiveWeights READ voiceActiveWeights NOTIFY voiceTrainerChanged)
    Q_PROPERTY(bool agentBusy READ agentBusy NOTIFY agentChanged)
    Q_PROPERTY(QString agentStatus READ agentStatus NOTIFY agentChanged)
    Q_PROPERTY(QVariantList agentEvents READ agentEvents NOTIFY agentChanged)
    Q_PROPERTY(QString agentApproval READ agentApproval NOTIFY agentChanged)
    Q_PROPERTY(QString agentThreadId READ agentThreadId NOTIFY agentChanged)
    Q_PROPERTY(bool canResumeAgent READ canResumeAgent NOTIFY agentChanged)
    Q_PROPERTY(QString agentSandboxMode READ agentSandboxMode WRITE setAgentSandboxMode NOTIFY agentChanged)
    Q_PROPERTY(QString agentWorkspace READ agentWorkspace NOTIFY agentChanged)
    Q_PROPERTY(QString chatDatabasePath READ chatDatabasePath CONSTANT)
    Q_PROPERTY(QVariantList memories READ memories NOTIFY memoriesChanged)
    Q_PROPERTY(bool exportingMemories READ exportingMemories NOTIFY memoryExportChanged)
    Q_PROPERTY(bool knowledgeReady READ knowledgeReady NOTIFY knowledgeChanged)
    Q_PROPERTY(QString knowledgeAnalysisTopic READ knowledgeAnalysisTopic NOTIFY knowledgeAnalysisChanged)
    Q_PROPERTY(bool importingDocuments READ importingDocuments NOTIFY documentImportChanged)
    Q_PROPERTY(QString documentImportStatus READ documentImportStatus NOTIFY documentImportChanged)
    Q_PROPERTY(int documentImportPercent READ documentImportPercent NOTIFY documentImportChanged)
    Q_PROPERTY(QVariantMap documentReview READ documentReview NOTIFY documentImportChanged)
    Q_PROPERTY(QVariantMap aiProofreading READ aiProofreading NOTIFY aiProofreadingChanged)
    Q_PROPERTY(QVariantList documentReviewQueue READ documentReviewQueue NOTIFY documentImportChanged)
    Q_PROPERTY(QVariantMap documentPreview READ documentPreview NOTIFY documentPreviewChanged)
    Q_PROPERTY(QString documentReviewSaveError READ documentReviewSaveError NOTIFY documentReviewSaveChanged)
    Q_PROPERTY(bool knowledgeQueryPending READ knowledgeQueryPending NOTIFY busyChanged)
    Q_PROPERTY(QVariantMap growthProfile READ growthProfile NOTIFY knowledgeChanged)
    Q_PROPERTY(QVariantMap learningGraph READ learningGraph NOTIFY knowledgeChanged)
    Q_PROPERTY(QVariantList knowledgeConflicts READ knowledgeConflicts NOTIFY knowledgeChanged)
    Q_PROPERTY(int knowledgeConflictCount READ knowledgeConflictCount NOTIFY knowledgeChanged)
    Q_PROPERTY(QVariantList knowledgeEvidence READ knowledgeEvidence NOTIFY knowledgeChanged)
    Q_PROPERTY(QVariantList relationshipChanges READ relationshipChanges NOTIFY knowledgeChanged)
    Q_PROPERTY(QVariantList learningPatches READ learningPatches NOTIFY knowledgeChanged)
    Q_PROPERTY(QVariantMap learningSuggestion READ learningSuggestion NOTIFY learningSuggestionChanged)
    Q_PROPERTY(bool learningPrompts READ learningPrompts WRITE setLearningPrompts NOTIFY learningSuggestionChanged)
    Q_PROPERTY(bool doNotDisturb READ doNotDisturb WRITE setDoNotDisturb NOTIFY quietModeChanged)
    Q_PROPERTY(QVariantMap dailyReminderOptions READ dailyReminderOptions NOTIFY dailyReminderOptionsChanged)
    Q_PROPERTY(QVariantMap dailyReminder READ dailyReminder NOTIFY dailyReminderChanged)
    Q_PROPERTY(QString reminderSilenceUntil READ reminderSilenceUntil NOTIFY dailyReminderOptionsChanged)
    Q_PROPERTY(bool localKnowledgeOnly READ localKnowledgeOnly WRITE setLocalKnowledgeOnly NOTIFY knowledgeChanged)
    Q_PROPERTY(bool knowledgeStaysLocal READ knowledgeStaysLocal WRITE setKnowledgeStaysLocal NOTIFY settingsChanged)
    Q_PROPERTY(bool remoteKnowledgeAccess READ remoteKnowledgeAccess WRITE setRemoteKnowledgeAccess NOTIFY settingsChanged)
    Q_PROPERTY(bool remoteModelConfigured READ remoteModelConfigured NOTIFY settingsChanged)
    Q_PROPERTY(QString embeddingModel READ embeddingModel NOTIFY knowledgeChanged)
    Q_PROPERTY(QString embeddingStatus READ embeddingStatus NOTIFY knowledgeChanged)
    Q_PROPERTY(bool rebuildingLibraryIndex READ rebuildingLibraryIndex NOTIFY libraryIndexChanged)
    Q_PROPERTY(bool extractingKeywords READ extractingKeywords NOTIFY keywordExtractionChanged)
    Q_PROPERTY(QVariantMap keywordExtraction READ keywordExtraction NOTIFY keywordExtractionChanged)

public:
    static constexpr int MinimumAvatarSize = 70;
    static constexpr int MaximumAvatarSize = 300;
    using StartupStageCallback = std::function<void(int, const QString &)>;

    enum ReplyStage { NoReply, Thinking, Writing, Answered, Failed, Canceled };
    Q_ENUM(ReplyStage)

    explicit StudyCompanion(QObject *parent = nullptr, StartupStageCallback startupStage = {});
    ~StudyCompanion() override;

    QString baseUrl() const;
    QString model() const;
    QString persona() const;
    QString reasoningEffort() const;
    bool showReasoning() const;
    QString liveReasoning() const;
    bool reasoningAvailable() const;
    QVariantList promptLibrary() const;
    bool promptLibraryRemoteAllowed() const;
    QString modelDestination() const;
    bool modelDestinationLocal() const;
    Q_INVOKABLE QString savePrompt(const QString &id, const QString &title, const QString &body, bool enabled);
    Q_INVOKABLE QString importPrompts(const QVariantList &files);
    Q_INVOKABLE QString removePrompt(const QString &id);
    Q_INVOKABLE QString setPromptLibraryRemoteAllowed(bool allowed);
    QString defaultPersona() const;
    QString characterId() const;
    QString characterName() const;
    QVariantList characterSources() const;
    bool hasApiKey() const;
    bool localKeyStorage() const;
    bool configured() const;
    bool modelOperationBusy() const;
    QString modelOperationStatus() const;
    QStringList availableModels() const;
    QVariantList modelProviders() const;
    QUrl avatarRig() const;
    bool importingAvatar() const;
    bool customAvatar() const;
    QString avatarName() const;
    QString selectedPreset() const;
    QVariantList avatarPresets() const;
    QVariantList chat() const;
    bool hasOlderChat() const;
    QString chatStorageStatus() const;
    QString dataMigrationStatus() const;
    QVariantMap automaticBackup() const;
    bool dataRestorePending() const;
    QString dataRestorePreview() const { return m_dataRestorePreview; }
    static bool applyMigratedSettings(const QString &path);
    QVariantList requestContext() const;
    int contextTokenEstimate() const;
    int inputTokens() const;
    int outputTokens() const;
    int totalInputTokens() const;
    int totalOutputTokens() const;
    bool usageEstimated() const;
    bool busy() const;
    bool chatBusy() const;
    bool chatBlocked() const;
    QString chatError() const;
    bool canRetry() const;
    ReplyStage replyStage() const;
    QString replyTone() const;
    QString replySummary() const;
    bool alwaysOnTop() const;
    void setAlwaysOnTop(bool enabled);
    bool gameCompanionMode() const;
    void setGameCompanionMode(bool enabled);
    int gameScreenIndex() const;
    void setGameScreenIndex(int index);
    bool gameScreenAware() const;
    void setGameScreenAware(bool enabled);
    bool gameRealtimeWatch() const;
    void setGameRealtimeWatch(bool enabled);
    int gameWatchInterval() const;
    void setGameWatchInterval(int seconds);
    bool gameWatchVoice() const;
    void setGameWatchVoice(bool enabled);
    QString gameWatchState() const;
    int gameWatchCountdown() const;
    QString gameWatchNotice() const;
    QString gameWatchNoticeState() const;
    bool voiceAmbientListening() const;
    int avatarSize() const;
    void setAvatarSize(int percent);
    int avatarSizeMaximum() const { return MaximumAvatarSize; }
    bool focusing() const;
    bool focusPaused() const;
    bool reviewPending() const;
    int remainingSeconds() const;
    int totalSeconds() const;
    int focusMinutes() const;
    QString focusGoal() const;
    bool autoSpeak() const;
    void setAutoSpeak(bool enabled);
    int voiceVolume() const;
    void setVoiceVolume(int percent);
    bool voiceRuntimeReady() const;
    bool voiceBusy() const;
    bool voiceBuildBusy() const;
    bool voiceListening() const;
    bool voiceSpeaking() const;
    QString voiceStatus() const;
    QString voiceStatusState() const { return m_voiceStatusState; }
    bool voiceCanRetry() const;
    bool officialVoiceReady() const;
    int officialVoiceClipCount() const;
    bool officialVoiceBuildBusy() const;
    bool voiceModelReady() const;
    bool zeroShotVoiceReady() const;
    bool zeroShotVoiceBusy() const;
    QString zeroShotVoiceStatus() const;
    QString zeroShotVoiceState() const { return m_zeroShotVoiceState; }
    bool voiceTrainerBusy() const;
    QString voiceTrainerStatus() const;
    int voiceTrainerProgress() const { return m_voiceTrainerProgress; }
    QString voiceTrainerHardware() const { return m_voiceTrainerHardware; }
    bool voiceTrainerFailed() const { return m_voiceTrainerFailed; }
    bool voiceSetupService() const;
    bool voiceServiceStopping() const { return m_voiceServiceStopping; }
    QString voiceTrainerMode() const { return m_voiceSetupMode; }
    QString voiceTrainerLog() const { return m_voiceTrainerLog; }
    QStringList voiceGptWeights() const { return m_voiceGptWeights; }
    QStringList voiceSovitsWeights() const { return m_voiceSovitsWeights; }
    QString voiceActiveWeights() const { return m_voiceActiveWeights; }
    bool agentBusy() const;
    QString agentStatus() const;
    QVariantList agentEvents() const;
    QString agentApproval() const;
    QString agentThreadId() const;
    bool canResumeAgent() const;
    QString agentSandboxMode() const;
    void setAgentSandboxMode(const QString &mode);
    QString agentWorkspace() const;
    QString chatDatabasePath() const;
    QVariantList memories() const;

    Q_INVOKABLE QString saveModel(const QString &baseUrl, const QString &model,
                                  const QString &key, bool clearKey, const QString &persona,
                                  const QString &reasoningEffort, bool showReasoning);
    Q_INVOKABLE bool isCurrentModelAddress(const QString &baseUrl) const;
    Q_INVOKABLE void testModelConnection(const QString &baseUrl, const QString &model, const QString &key);
    Q_INVOKABLE void fetchAvailableModels(const QString &baseUrl, const QString &key);
    Q_INVOKABLE QVariantMap modelProviderAt(int index) const;
    Q_INVOKABLE QString saveModelProvider(const QString &name, const QString &baseUrl,
                                          const QString &model);
    QVariantList modelRouting() const;
    QString activeModelRoute() const { return m_activeModelRoute; }
    QString lastModelRoute() const { return m_lastModelRoute; }
    Q_INVOKABLE QString setModelRoute(const QString &task, const QString &primary,
                                      const QString &fallback);
    int dailyTokenBudget() const;
    int dailyTokensUsed() const;
    int dailyTokensRemaining() const;
    QString budgetNotice() const;
    QString budgetState() const;
    Q_INVOKABLE QString setDailyTokenBudget(int tokens);
    QString companionMood() const;
    QString companionMoodLabel() const;
    QString relationshipStage() const;
    QString relationshipStageHint() const;
    int bondPoints() const { return m_bondPoints; }
    bool autonomousBehavior() const { return m_autonomousBehavior; }
    bool setAutonomousBehavior(bool enabled);
    QString appVersion() const;
    QVariantList diagnosticLogs() const;
    QString diagnosticsStatus() const { return m_diagnosticsStatus; }
    QString lastCrashNotice() const { return m_lastCrashNotice; }
    QString updateStatus() const { return m_updateStatus; }
    bool checkingForUpdates() const { return m_checkingForUpdates; }
    bool updateAvailable() const { return m_updateAvailable; }
    QString updateVersion() const { return m_updateVersion; }
    QString updateUrl() const { return m_updateUrl; }
    QString updateNotes() const { return m_updateNotes; }
    Q_INVOKABLE void exportDiagnostics();
    Q_INVOKABLE void clearDiagnostics();
    Q_INVOKABLE void checkForUpdates();
    Q_INVOKABLE void openUpdatePage();
    QVariantList skills() const;
    QString skillStatus() const;
    Q_INVOKABLE void installSkillFile();
    Q_INVOKABLE void installSkillFolder();
    Q_INVOKABLE void setSkillEnabled(const QString &id, bool enabled);
    Q_INVOKABLE void removeSkill(const QString &id);
    QVariantList profiles() const;
    QString activeProfile() const;
    QString profileStatus() const;
    Q_INVOKABLE bool createProfile(const QString &id);
    Q_INVOKABLE void switchProfile(const QString &id);
    bool remoteAccessEnabled() const;
    QString remoteAccessUrl() const;
    QString remoteAccessStatus() const;
    Q_INVOKABLE void setRemoteAccessEnabled(bool enabled);
    Q_INVOKABLE void copyRemoteAccessUrl();
    void setUpdateEndpoint(const QUrl &url) { m_updateChecker.setEndpoint(url); }
    Q_INVOKABLE QString importAvatar(const QUrl &file);
    Q_INVOKABLE void restoreAvatar();
    Q_INVOKABLE void selectAvatarPreset(const QString &id);
    Q_INVOKABLE void avatarLoadFinished(const QUrl &rig, bool ready);
    Q_INVOKABLE QRect workArea(QWindow *window) const;
    Q_INVOKABLE QRect snapPosition(const QRect &rect) const;
    Q_INVOKABLE QRect clampPosition(const QRect &rect) const;
    Q_INVOKABLE QRect movePosition(const QRect &rect, int dx, int dy) const;
    Q_INVOKABLE QPoint cursorPosition(QWindow *window) const;
    Q_INVOKABLE bool desktopReducesMotion() const;
    Q_INVOKABLE bool alphaHit(const QImage &image, const QPointF &point, const QSizeF &extent) const;
    Q_INVOKABLE bool desktopPassThrough(QWindow *window, bool enabled) const;
    Q_INVOKABLE void roundPopup(QWindow *window, int radius) const;
    Q_INVOKABLE bool setWindowCaptureExcluded(QObject *window, bool excluded);
    Q_INVOKABLE bool sendMessage(const QString &text);
    Q_INVOKABLE QVariantList visionScreens() const;
    Q_INVOKABLE int visionScreenIndex(QWindow *window) const;
    Q_INVOKABLE QUrl captureVisionScreen(int screenIndex);
    Q_INVOKABLE void clearVisionScreenshots();
    Q_INVOKABLE bool sendVisionQuestion(const QString &question, const QVariantList &images, const QString &destination);
    Q_INVOKABLE bool askGameScreenNow(const QString &question, int screenIndex);
    bool preparingVision() const { return m_visionThread != nullptr; }
    QString dailyToolActivity() const;
    Q_INVOKABLE bool runDailyTool(const QString &tool, const QString &argument = {});
    Q_INVOKABLE bool openDailyLocation(const QString &location, const QString &query = {});
    Q_INVOKABLE void inspectDailyFile();
    Q_INVOKABLE void cancelReply();
    Q_INVOKABLE void cancelChatReply();
    Q_INVOKABLE void retry();
    Q_INVOKABLE void clearChat();
    Q_INVOKABLE int loadOlderChat();
    QVariantList chatPins() const;
    QVariantMap chatSearch() const { return m_chatSearchState; }
    Q_INVOKABLE bool setChatPinned(const QString &sequence, bool pinned);
    Q_INVOKABLE void searchChatHistory(const QString &query, bool allCharacters, int offset);
    Q_INVOKABLE QVariantMap chatHistoryAround(const QString &character, const QString &sequence) const;
    QVariantList chatBranches() const;
    QString activeChatBranch() const { return m_activeChatBranch; }
    Q_INVOKABLE bool switchChatBranch(const QString &branch);
    Q_INVOKABLE bool forkChat(const QString &sequence, const QString &title, const QString &editedText = {});
    Q_INVOKABLE bool renameChatBranch(const QString &branch, const QString &title);
    Q_INVOKABLE bool deleteChatBranch(const QString &branch);
    Q_INVOKABLE void exportChat();
    Q_INVOKABLE QString exportSettingsBackup();
    Q_INVOKABLE QString importSettingsBackup();
    Q_INVOKABLE QString backupChatDatabase();
    Q_INVOKABLE QString restoreChatDatabase();
    Q_INVOKABLE QString migratePersonalAssets();
    Q_INVOKABLE void exportDataBundle();
    Q_INVOKABLE void restoreDataBundle();
    Q_INVOKABLE void exportEncryptedDataBundle(const QString &password);
    Q_INVOKABLE void openEncryptedDataBundle(const QString &password, bool rehearse);
    Q_INVOKABLE bool setAutomaticBackup(bool enabled, const QString &time, int keep);
    Q_INVOKABLE void runAutomaticBackup();
    Q_INVOKABLE void openAutomaticBackup(const QString &name, bool rehearse);
    Q_INVOKABLE void confirmDataRestore();
    Q_INVOKABLE void discardDataRestorePreview();
    Q_INVOKABLE void quitForDataRestore();
    bool importingDocuments() const;
    QString documentImportStatus() const;
    int documentImportPercent() const;
    QVariantMap documentReview() const;
    QVariantList documentReviewQueue() const;
    Q_INVOKABLE QVariantList libraryDocuments(const QString &filter, int offset) const;
    Q_INVOKABLE QVariantList filterLibraryDocuments(const QString &filter, int offset, const QString &source,
                                                    const QString &type, const QString &status) const;
    Q_INVOKABLE QVariantMap libraryCapacity() const;
    Q_INVOKABLE QVariantList libraryHistory(int offset) const;
    Q_INVOKABLE QVariantMap libraryDocumentPage(const QString &id, int page) const;
    Q_INVOKABLE int libraryPageForLine(const QString &id, int line) const;
    Q_INVOKABLE bool setLibraryDocumentEnabled(const QString &id, bool enabled);
    Q_INVOKABLE bool setLibraryBlockActive(const QString &document, const QString &block, bool active);
    Q_INVOKABLE bool setLibraryDocumentRemoteAllowed(const QString &id, bool allowed);
    Q_INVOKABLE bool setLibraryBlockRemoteAllowed(const QString &document, const QString &block, bool allowed);
    Q_INVOKABLE bool rebuildLibraryIndex(const QString &document);
    bool rebuildingLibraryIndex() const { return m_libraryIndexThread != nullptr; }
    Q_INVOKABLE QString deleteLibraryDocument(const QString &id);
    Q_INVOKABLE bool replaceLibraryDocument(const QString &id, const QUrl &file);
    Q_INVOKABLE void requestLibraryPdf(const QString &id, int page, const QUrl &file);
    Q_INVOKABLE void retryDocumentOcr(const QString &id, int page);
    QVariantMap documentPreview() const { return m_documentPreview; }
    QString documentReviewSaveError() const { return m_documentReviewSaveError; }
    Q_INVOKABLE void selectDocumentReview(const QString &id);
    Q_INVOKABLE QVariantList documentReviewBatch(const QString &id, int startPage, int count) const;
    QVariantMap aiProofreading() const { return m_aiProofreading; }
    Q_INVOKABLE bool startAiProofreading(const QString &id, const QVariantList &pages, bool usePdfImage,
                                        const QString &approvedDestination);
    Q_INVOKABLE void cancelAiProofreading();
    Q_INVOKABLE QString applyAiProofreading(const QString &id, const QVariantList &pages);
    Q_INVOKABLE bool editDocumentReviewPage(const QString &id, int page, const QString &text, bool deferred);
    Q_INVOKABLE void requestDocumentPreview(const QString &id, int page, const QUrl &file);
    Q_INVOKABLE bool confirmDocumentReviewBatch(const QString &id, const QVariantList &pages);
    Q_INVOKABLE void confirmDocumentReview(const QString &verifiedText);
    Q_INVOKABLE void discardDocumentReview(const QString &id);
    Q_INVOKABLE bool learnDocumentFiles(const QVariantList &paths);
    Q_INVOKABLE void cancelDocumentImport();
    Q_INVOKABLE bool learnChatAttachments(const QVariantList &paths, const QString &request);
    Q_INVOKABLE QString learnDocumentText(const QString &name, const QString &text);
    Q_INVOKABLE QString askKnowledge(const QString &question);
    Q_INVOKABLE QString resolveKnowledgeConflict(qint64 id, bool useNew);
    Q_INVOKABLE QString startKnowledgeQuiz();
    Q_INVOKABLE QString startTopicReview(const QString &topic);
    Q_INVOKABLE QString startStudyReview(bool missedOnly, const QString &source);
    Q_INVOKABLE QString finishKnowledgeQuiz(const QString &answers);
    Q_INVOKABLE QString rateKnowledgeQuiz(bool correct);
    Q_INVOKABLE QString declineKnowledgeQuiz();
    Q_INVOKABLE QString studyToday() const;
    Q_INVOKABLE QVariantList studyPlan(bool todayOnly, int offset) const;
    Q_INVOKABLE bool saveStudyTask(const QString &id, const QString &kind, const QString &title, const QString &date);
    Q_INVOKABLE bool saveScheduledStudyTask(const QString &id, const QString &kind, const QString &title,
                                           const QString &date, const QString &time, bool weekly);
    Q_INVOKABLE QVariantList courseSchedule(int offset) const;
    Q_INVOKABLE bool completeStudyTask(const QString &id, bool complete);
    Q_INVOKABLE bool deleteStudyTask(const QString &id);
    Q_INVOKABLE QVariantList studyReviewQueue(bool missedOnly) const;
    Q_INVOKABLE QVariantMap studyReviewProgress() const;
    Q_INVOKABLE QVariantList studyNotes(int offset) const;
    Q_INVOKABLE bool saveStudyNote(const QString &id, bool highlighted, const QString &note);
    Q_INVOKABLE QVariantMap studyReport(int days) const;
    Q_INVOKABLE QString consolidateKnowledge();
    Q_INVOKABLE QString configureLocalEmbeddings(const QString &model);
    Q_INVOKABLE QString rememberRelationship(const QString &kind, const QString &content);
    Q_INVOKABLE QString resolveRelationshipChange(qint64 id, bool accept);
    Q_INVOKABLE void setLearningPageVisible(bool visible);
    Q_INVOKABLE QString answerLearningSuggestion(bool accept);
    Q_INVOKABLE void requestIdleReview();
    Q_INVOKABLE QVariantMap takeIdleReview(bool accept);
    Q_INVOKABLE void clearIdleReview();
    bool knowledgeReady() const;
    bool knowledgeQueryPending() const { return m_knowledgeQueryPending; }
    QVariantMap growthProfile() const;
    QVariantMap learningGraph() const;
    QVariantList knowledgeConflicts() const;
    int knowledgeConflictCount() const;
    QVariantList knowledgeEvidence() const;
    QVariantList relationshipChanges() const;
    QVariantList learningPatches() const;
    QVariantMap learningSuggestion() const;
    bool learningPrompts() const;
    void setLearningPrompts(bool enabled);
    bool doNotDisturb() const;
    void setDoNotDisturb(bool enabled);
    bool localKnowledgeOnly() const;
    void setLocalKnowledgeOnly(bool enabled);
    bool knowledgeStaysLocal() const;
    void setKnowledgeStaysLocal(bool enabled);
    bool remoteKnowledgeAccess() const;
    void setRemoteKnowledgeAccess(bool enabled);
    bool remoteModelConfigured() const;
    QString embeddingModel() const;
    QString embeddingStatus() const;
    bool extractingKeywords() const;
    QVariantMap keywordExtraction() const;
    Q_INVOKABLE QVariantList keywordDocuments(const QString &filter) const;
    Q_INVOKABLE void extractKeywords(const QString &documentId, const QString &text);
    Q_INVOKABLE void cancelKeywordExtraction();
    Q_INVOKABLE bool mayInterrupt() const;
    Q_INVOKABLE bool conversationFeedbackAllowed() const;
    QVariantMap dailyReminderOptions() const;
    QVariantMap dailyReminder() const { return m_dailyReminder; }
    QString reminderSilenceUntil() const;
    Q_INVOKABLE bool setDailyReminderOption(const QString &key, const QVariant &value);
    Q_INVOKABLE void silenceDailyReminders(int minutes);
    Q_INVOKABLE void dismissDailyReminder();
    Q_INVOKABLE void noteUserInteraction();
    Q_INVOKABLE void noteChatActivity();
    QString knowledgeAnalysisTopic() const;
    Q_INVOKABLE void startVoiceInput();
    Q_INVOKABLE void stopVoiceInput();
    Q_INVOKABLE void retryVoice();
    Q_INVOKABLE void dismissVoiceStatus();
    Q_INVOKABLE void speakText(const QString &text);
    Q_INVOKABLE void stopVoice();
    Q_INVOKABLE void buildVoiceRuntime();
    Q_INVOKABLE void chooseOfficialVoiceLibrary();
    Q_INVOKABLE bool maintainProject(const QString &request);
    Q_INVOKABLE bool resumeProjectTask(const QString &request);
    Q_INVOKABLE void clearAgentSession();
    Q_INVOKABLE void clearAgentEvents();
    Q_INVOKABLE bool addMemory(const QString &text);
    Q_INVOKABLE bool removeMemory(int index);
    Q_INVOKABLE bool updateRolePreference(const QString &character, int index, const QString &expected, const QString &replacement);
    Q_INVOKABLE QVariantList learningMemories(const QString &layer, const QString &filter, int state, int offset) const;
    Q_INVOKABLE QVariantList learningMemoryVersions(const QString &id) const;
    Q_INVOKABLE QVariantList learningMemoryEvents(int offset) const;
    Q_INVOKABLE bool editLearningMemory(const QString &id, const QString &expected, const QString &replacement);
    Q_INVOKABLE bool setLearningMemoryActive(const QString &id, const QString &expected, bool active);
    Q_INVOKABLE bool restoreLearningMemory(const QString &id, const QString &expected, const QString &version);
    Q_INVOKABLE bool deleteLearningMemory(const QString &id, const QString &expected);
    Q_INVOKABLE bool exportMemories(const QUrl &destination);
    bool exportingMemories() const { return m_memoryExportThread != nullptr; }
    Q_INVOKABLE void clearMemories();
    Q_INVOKABLE void prepareZeroShotVoice();
    Q_INVOKABLE void replaceZeroShotVoice();
    Q_INVOKABLE bool startZeroShotService();
    Q_INVOKABLE bool stopZeroShotService();
    Q_INVOKABLE void prepareCharacterVoiceTraining();
    Q_INVOKABLE bool launchVoiceTrainer();
    Q_INVOKABLE bool startVoiceTraining(const QString &action, int sovitsBatch,
                                        int sovitsEpochs, int loraRank, int saveEvery,
                                        int gptBatch, int gptEpochs, int gptSaveEvery,
                                        bool gradientCheckpoint, bool lowVram);
    Q_INVOKABLE bool cancelVoiceTraining();
    Q_INVOKABLE bool applyVoiceWeights(const QString &gptWeight, const QString &sovitsWeight);
    Q_INVOKABLE bool restoreZeroShotService();
    Q_INVOKABLE void reloadVoiceWeights();
    Q_INVOKABLE void cancelAgentTask();
    Q_INVOKABLE void decideAgentApproval(bool approved);
    Q_INVOKABLE void startFocus(const QString &goal, int minutes);
    Q_INVOKABLE void stopFocus();
    Q_INVOKABLE void toggleFocusPause();
    Q_INVOKABLE void requestReview();

signals:
    void libraryDocumentDeleted(const QString &id);
    void idleReviewReady(const QString &message);
    void documentImportChanged();
    void documentPreviewChanged();
    void documentReviewSaveChanged();
    void aiProofreadingChanged();
    void promptLibraryChanged();
    void knowledgeChanged();
    void studyDashboardChanged();
    void knowledgeAnalysisChanged();
    void libraryDocumentsChanged();
    void libraryIndexChanged();
    void libraryIndexFinished(const QString &message);
    void agentConfirmationRequested(const QString &request, const QString &directory, const QString &sandbox);
    void knowledgeAnswerReady(const QString &answer);
    void localTaskFeedback(const QString &kind, const QString &outcome);
    void workspaceTaskFinished(const QString &kind, const QString &outcome, const QString &summary);
    void learningSuggestionChanged();
    void quietModeChanged();
    void dailyReminderOptionsChanged();
    void dailyReminderChanged();
    void settingsChanged();
    void modelConnectionChanged();
    void modelProvidersChanged();
    void modelRoutingChanged();
    void modelRouteChanged();
    void budgetChanged();
    void companionMoodChanged();
    void relationshipChanged();
    void behaviorSettingsChanged();
    void companionSpoke(const QString &title, const QString &text, const QString &tone);
    void diagnosticsChanged();
    void updateChanged();
    void skillsChanged();
    void profileChanged();
    void remoteAccessChanged();
    void avatarRigChanged();
    void characterChanged();
    void importingAvatarChanged();
    void avatarImportFailed(const QString &message);
    void chatChanged();
    void chatPinsChanged();
    void chatSearchChanged();
    void chatBranchesChanged();
    void contextChanged();
    void usageChanged();
    void busyChanged();
    void voiceChanged();
    void voiceTrainerChanged();
    void agentChanged();
    void reasoningChanged();
    void memoriesChanged();
    void memoryExportChanged();
    void memoryExportFinished(bool succeeded, const QString &message);
    void transcriptionReady(const QString &text);
    void replyReceived(const QString &text, const QString &tone, int durationMs);
    void replyFailed();
    void replyFeedbackChanged();
    void chatErrorChanged();
    void dataMigrationChanged();
    void keywordExtractionChanged();
    void alwaysOnTopChanged();
    void gameCompanionModeChanged();
    void gameSettingsChanged();
    void gameRealtimeWatchChanged();
    void gameWatchChanged();
    void avatarSizeChanged();
    void focusChanged();
    void focusStarted();
    void focusFinished();
    void openChatRequested();
    void openFocusRequested();
    void resetPositionRequested();

private:
    enum class DataMigrationAction { Export, Restore, ExportEncrypted, RestoreEncrypted, Rehearse, Scheduled };
    void startDataMigration(const QString &path, DataMigrationAction action, const QString &password = {});
    void checkAutomaticBackup();
    bool startDocumentImport(const QVariantList &paths, bool fromChat, const QString &followup = {}, qint64 replaces = 0);
    void startDocumentTask(std::function<DocumentImport::Result(const QString &, const DocumentImport::Progress &)> work,
                           bool fromChat, const QString &followup, bool reviewed = false);
    void initializeKnowledge();
    void initializeSkills();
    void initializeRemoteAccess();
    QVariantMap remoteSnapshot() const;
    bool reloadDocumentReviews();
    qsizetype activeDocumentReviewIndex() const;
    bool flushDocumentReviewEdits();
    QVariantMap callLearningTool(const QString &name, const QVariantMap &arguments = {});
    void finishDailyTool(const QString &answer);
    void failDailyTool(const QString &reason);
    struct ReplyRoute {
        QString provider;
        QString displayName;
        QUrl endpoint;
        QString model;
        QString apiKey;
        bool local = false;
    };
    QList<ReplyRoute> replyRoutes(TaskCategory category, bool withSources) const;
    bool replyRouteAllowed(const ReplyRoute &route, bool withSources) const;
    void sendActiveReplyRoute();
    void handleReplyFailure(const QString &reason, bool canceled);
    void recordDailyUsage(int tokens);
    void refreshBudgetDay();
    void refreshCompanionMood();
    void maybeAutonomousBehavior();
    void awardRelationship(int points);
    void recordDiagnostic(const QString &level, const QString &category, const QString &message);
    void handleUpdateCheck(const QVariantMap &result);
    void refreshLearningSuggestion();
    void loadPromptLibrary();
    bool writePromptLibrary(const QJsonArray &entries);
    QString promptInstructions(const QUrl &endpoint) const;
    QString beginKnowledgeQuiz(const QList<KnowledgeBlock> &candidates, int minimum);
    bool aiProofreadingBusy() const;
    void advanceAiProofreading();
    void finishAiProofreading(const QString &status);
    void receiveAiProofreading(const QString &reply);
    bool desktopIdleForReview() const;
    void observeLearningInteraction(const QString &input);
    bool handleLearningMessage(const QString &input);
    static bool isProjectMaintenanceRequest(const QString &input);
    bool canRequestIdleReview() const;
    bool proactiveIsQuiet(const QDateTime &localTime) const;
    bool canOfferProactiveReminder(const QDateTime &localTime) const;
    void reserveProactiveReminder(const QDateTime &localTime);
    void refreshDailyReminders();
    void initializeChatKnowledgeAnalysis();
    void queueChatKnowledgeAnalysis(const QString &question, const QString &answer, bool usesSources);
    void startChatKnowledgeAnalysis();
    void finishChatKnowledgeAnalysis(const QString &result);
    void stopChatKnowledgeAnalysis();
    void discardChatKnowledgeAnalysis(const QString &character);
    void indexMoreEmbeddings();
    QString activeEmbeddingModel() const;
    void cancelKnowledgeSearch();
    void showLocalReply(const QString &input, const QString &answer, const QVariantList &evidence = {});
    QString knowledgeAnswer(const QString &question, const QList<KnowledgeBlock> &blocks, const QVariantMap &conflict);
    QString searchKnowledge(const QString &question, const QList<qint64> &documentIds, bool explicitSearch = true,
                            bool libraryScope = false);
    QString libraryCatalogAnswer(const QString &input);
    QList<qint64> referencedLibraryDocuments(const QString &input) const;
    QString replyToKnowledgeMiss(const QString &input, const QString &reason);
    enum class KnowledgeRequest { None, Fallback, WithSources };
    bool canSendKnowledgeSources(const QList<KnowledgeBlock> &sources) const;
    static QList<qint64> knowledgeSourceIds(const QList<KnowledgeBlock> &sources);
    static QVariantList evidenceFor(const QList<KnowledgeBlock> &blocks);
    bool send(const QString &input, bool newBubble, KnowledgeRequest knowledgeRequest = KnowledgeRequest::None,
              QList<KnowledgeBlock> sources = {}, const QJsonArray &images = {});
    void append(const QString &kind, const QString &text, const QString &reasoning = {}, const QVariantList &evidence = {});
    void setError(const QString &reason);
    void setReplyFeedback(ReplyStage stage, const QString &tone = {}, const QString &summary = {});
    void finishReply(const QString &text);
    void failReply(const QString &reason, bool canceled);
    void tick();
    void greet();
    QString selectedCharacter() const;
    void updateCharacter();
    bool restoreConversation(const QString &characterId);
    void saveConversation(const QString &characterId);
    bool initializeChatDatabase();
    bool restoreConversationFromDatabase(const QString &characterId);
    void startChatHistorySearch();
    QString currentConversationKey() const;
    void loadActiveChatBranch();
    void migrateLegacyConversations();
    static int estimateTokens(const QString &text);
    void setVoiceStatus(const QString &status, const QString &state = {});
    void handleVoiceOutput();
    void handleVoiceTrainerOutput();
    void startVoiceProcess(const QString &mode, const QString &text = {});
    bool startAmbientListening();
    void gameWatchTick();
    void beginGameObservation();
    void updateGameWatchState();
    void setGameWatchNotice(const QString &message, const QString &state = {});
    void handleGameWatchTranscript(const QString &text);
    void trySendGameWatchVoiceQuestion();
    void handleGameWatchVoiceFinished(const QString &mode, bool ambient, int exitCode, bool wasStopping);
    void handleGameWatchReplyFailed();
    void handleGameWatchReplyFinished();
    bool gameWatchPaused() const;
    QString nextGameWatchPrompt();
    bool startSelfMaintenance(const QString &request, bool newBubble, bool resume = false);
    bool rememberPreference(const QString &request);
    bool prepareVoiceTraining();
    void readAgentOutput();
    void handleAgentRpc(const QJsonObject &message);
    void sendAgentRpc(const QJsonObject &message);
    void stopAgentProcess();
    void readAgentErrorOutput();
    void handleAgentItem(const QJsonObject &item, const QString &eventType);
    void appendAgentEvent(const QString &id, const QString &type, const QString &title,
                          const QString &detail, const QString &status,
                          const QString &command = {}, int exitCode = -1);
    void scheduleAgentUpdate();
    QString sanitizeForDisplay(QString text) const;
    void clearLiveReasoning();
    void finishAgentTask(int exitCode, QProcess::ExitStatus status);
    QString officialVoiceIndexPath() const;
    QString officialVoiceModelPath() const;
    void refreshOfficialVoice();
    void startZeroShotVoicePreparation(bool replaceExisting, bool announceInChat);
    bool launchVoiceSetup(bool serviceMode, bool stopService = false);
    bool beginVoiceTrainerProcess(const QString &mode, const QStringList &extraArguments);
    void updateVoiceWeightOptions();

    QSettings m_settings;
    KnowledgeStore m_knowledge;
    struct ChatKnowledgeTurn {
        QUrl endpoint;
        QString character;
        QString question;
        QString answer;
        QJsonArray context;
        QList<qint64> sources;
    };
    QList<ChatKnowledgeTurn> m_chatKnowledgeQueue;
    ModelClient m_chatKnowledgeClient;
    QTimer m_chatKnowledgeTimer;
    QString m_knowledgeAnalysisTopic;
    qsizetype m_chatKnowledgeBatchSize = 0;
    int m_chatKnowledgeFailures = 0;
    QJsonArray m_promptEntries;
    QString m_cachedPromptInstructions;
    QString m_promptRemoteEndpoint;
    bool m_promptLibraryValid = true;
    struct ProofreadingJob;
    std::shared_ptr<ProofreadingJob> m_aiProofreadingJob;
    ModelClient m_aiProofreadingClient;
    QThread *m_aiProofreadingRender = nullptr;
    QVariantMap m_aiProofreading;
    QString m_knowledgePath;
    QThread *m_documentImportThread = nullptr;
    QString m_documentImportStatus;
    int m_documentImportPercent = -1;
    QList<DocumentImport::Review> m_documentReviews;
    bool m_documentReviewsUnavailable = false;
    qint64 m_activeDocumentReviewId = 0;
    QHash<int, DocumentImport::ReviewEdit> m_dirtyDocumentReviewEdits;
    QTimer m_documentReviewSaveTimer;
    QString m_documentReviewSaveError;
    QThread *m_documentPreviewThread = nullptr;
    QThread *m_libraryIndexThread = nullptr;
    QThread *m_memoryExportThread = nullptr;
    QVariantMap m_documentPreview;
    void startPdfPreview(const QString &id, int page, const QString &path, const QString &hash, bool retry);
    QString m_documentPreviewKey;
    std::shared_ptr<QTemporaryDir> m_documentPreviewDirectory;
    QNetworkAccessManager m_embeddingNetwork;
    DailyToolClient *m_dailyTools = nullptr;
    QString m_dailyToolQuestion;
    QString m_dailyToolCommand;
    QString m_dailyToolArgument;
    QString m_dailyRetryTool;
    QString m_dailyRetryArgument;
    LocalEmbeddings m_bundledEmbeddings;
    QPointer<QNetworkReply> m_knowledgeReply;
    QThread *m_knowledgeSearchThread = nullptr;
    QThread *m_keywordExtractionThread = nullptr;
    bool m_keywordCancellationRequested = false;
    QVariantMap m_keywordExtraction;
    QString m_embeddingStatus;
    bool m_embeddingIndexing = false;
    bool m_knowledgeQueryPending = false;
    quint64 m_knowledgeQuerySerial = 0;
    bool m_lastKnowledgeReply = false;
    QString m_lastKnowledgeQuestion;
    QList<KnowledgeBlock> m_lastKnowledgeBlocks;
    QList<qint64> m_lastLibraryDocumentIds;
    QList<KnowledgeBlock> m_quizBlocks;
    QStringList m_quizAnswers;
    bool m_quizRevealed = false;
    bool m_learningPageVisible = false;
    QVariantMap m_learningSuggestion;
    QVariantMap m_idleReview;
    QVariantMap m_dailyReminder;
    QDateTime m_lastUserInteraction;
    QDateTime m_proactiveStartedAt;
    QDateTime m_lastAutonomousBehavior;
    QDateTime m_dailyReminderExpires;
    QThread *m_idleReviewThread = nullptr;
    quint64 m_idleReviewRevision = 0;
    QString m_lastOrdinaryQuestion;
    QSqlDatabase m_chatDatabase;
    QString m_chatDatabaseConnectionName;
    QString m_chatDatabaseFilePath;
    ModelClient m_client;
    AvatarImporter m_avatarImporter;
    QString m_baseUrl;
    QString m_model;
    QString m_apiKey;
    QString m_modelOperationStatus;
    QStringList m_availableModels;
    QVariantList m_modelProviders;
    DailyTokenBudget m_tokenBudget;
    QList<ReplyRoute> m_replyRoutes;
    QJsonArray m_replyBaseMessages;
    int m_replyPromptIndex = -1;
    bool m_replyPromptPresent = false;
    int m_replyRouteIndex = -1;
    int m_replyOutputAllowance = -1;
    QString m_activeModelRoute;
    QString m_lastModelRoute;
    QString m_replyTaskLabel;
    QString m_reasoningEffort;
    bool m_showReasoning = true;
    QString m_liveReasoning;
    QJsonObject m_profiles;
    QHash<QString, QString> m_presetCharacters;
    QString m_characterId;
    struct Conversation {
        QVariantList chat;
        QJsonArray history;
        QVariantList requestContext;
        QVariantList pending;
        qint64 removed = -1;
        bool hasOlder = false;
    };
    QHash<QString, Conversation> m_conversations;
    QUrl m_customAvatarRig;
    QUrl m_pendingAvatarRig;
    QVariantList m_avatarPresets;
    QString m_selectedPreset;
    QVariantList m_chat;
    QVariantList m_pendingChatEntries;
    qint64 m_removedChatSequence = -1;
    bool m_hasOlderChat = false;
    bool m_chatHistoryExpanded = false;
    QString m_chatStorageStatus;
    QString m_activeChatBranch;
    QVariantMap m_chatSearchState;
    QString m_chatSearchQuery;
    QString m_chatSearchCharacter;
    int m_chatSearchOffset = 0;
    quint64 m_chatSearchRevision = 0;
    QThread *m_chatSearchThread = nullptr;
    QThread *m_dataMigrationThread = nullptr;
    QTimer m_automaticBackupTimer;
    QDateTime m_nextAutomaticBackupAttempt;
    QString m_dataMigrationStatus;
    bool m_dataRestorePending = false;
    QString m_dataRestorePreview;
    QString m_dataRestoreTarget;
    std::shared_ptr<QTemporaryDir> m_dataRestoreStaging;
    QVariantList m_requestContext;
    QJsonArray m_history;
    QThread *m_visionThread = nullptr;
    std::unique_ptr<QTemporaryDir> m_visionScreenshots;
    QJsonArray m_visionParts;
    QString m_pendingInput;
    bool m_pendingUserInput = false;
    KnowledgeRequest m_knowledgeRequest = KnowledgeRequest::None;
    QList<KnowledgeBlock> m_modelKnowledgeBlocks;
    QString m_retryInput;
    QString m_chatError;
    ReplyStage m_replyStage = NoReply;
    QString m_replyTone;
    QString m_replySummary;
    QString m_publicPrefix;
    int m_inputTokens = 0;
    int m_outputTokens = 0;
    int m_totalInputTokens = 0;
    int m_totalOutputTokens = 0;
    int m_contextTokenEstimate = 0;
    bool m_usageEstimated = true;
    bool m_usageReportedForCurrentReply = false;
    bool m_alwaysOnTop = true;
    bool m_gameCompanionMode = false;
    bool m_gameScreenAware = false;
    int m_gameScreenIndex = 0;
    QTimer m_gameWatchTimer;
    bool m_gameRealtimeWatch = false;
    int m_gameWatchInterval = 30;
    bool m_gameWatchVoice = true;
    QString m_gameWatchState = QStringLiteral("off");
    QString m_gameWatchNotice;
    QString m_gameWatchNoticeState = QStringLiteral("neutral");
    int m_gameWatchCountdown = 0;
    int m_gameWatchPromptIndex = 0;
    int m_gameVoiceBackoff = 0;
    bool m_gameWatchAwaitingReply = false;
    enum class GameWatchTurn { None, Observation, VoiceQuestion, ManualQuestion };
    GameWatchTurn m_gameWatchTurn = GameWatchTurn::None;
    QString m_gameWatchPendingQuestion;
    bool m_autoSpeak = true;
    int m_voiceVolume = 80;
    int m_avatarSize = 100;
    QProcess m_voiceProcess;
    QProcess m_voiceBuilder;
    QProcess m_voiceIndexer;
    QProcess m_zeroShotVoiceProcess;
    QProcess m_voiceTrainerProcess;
    QProcess m_agentProcess;
    QByteArray m_voiceBuffer;
    QByteArray m_agentBuffer;
    QByteArray m_agentErrorBuffer;
    QString m_agentStatus;
    QString m_agentMessage;
    QString m_agentFailure;
    QString m_agentStderrDetail;
    QString m_agentPrompt;
    QString m_agentTurnId;
    QString m_agentPartialItem;
    QString m_agentPartialText;
    QString m_agentApproval;
    QJsonValue m_agentApprovalId;
    bool m_agentResume = false;
    bool m_agentTurnSucceeded = false;
    QString m_agentTaskMode;
    QString m_agentThreadId;
    QString m_agentCharacterId;
    QString m_agentWorkspace;
    QString m_agentSandboxMode;
    QVariantList m_agentEvents;
    int m_agentEventSequence = 0;
    quint64 m_agentRunSerial = 0;
    bool m_agentBusy = false;
    bool m_agentCanceled = false;
    QTimer m_agentUiTimer;
    QString m_voiceMode;
    QString m_voiceStatus;
    QString m_voiceStatusState = QStringLiteral("neutral");
    QString m_voiceRetryMode;
    QString m_voiceRetryText;
    bool m_voiceStopping = false;
    bool m_voiceAmbient = false;
    bool m_voiceRetryAmbient = false;
    QString m_voiceTrainerStatus;
    QString m_voiceTrainerHardware;
    QString m_voiceTrainerLog;
    QString m_voiceTrainerDiagnostic;
    QString m_voiceSetupMode;
    QStringList m_voiceGptWeights;
    QStringList m_voiceSovitsWeights;
    QString m_voiceActiveWeights;
    QByteArray m_voiceTrainerBuffer;
    QString m_voiceTrainerError;
    int m_voiceTrainerProgress = 0;
    bool m_voiceTrainerFailed = false;
    bool m_voiceServiceStopping = false;
    bool m_voiceTrainingCanceled = false;
    QString m_zeroShotVoiceStatus;
    QString m_zeroShotVoiceState = QStringLiteral("neutral");
    QString m_zeroShotVoiceCharacterId;
    bool m_zeroShotVoiceAnnounce = false;
    int m_officialVoiceClipCount = 0;
    QTimer m_focusTimer;
    QTimer m_behaviorTimer;
    int m_bondPoints = 0;
    bool m_autonomousBehavior = true;
    QString m_moodKey;
    std::unique_ptr<DiagnosticLog> m_diagnostics;
    std::unique_ptr<SkillLibrary> m_skills;
    QString m_skillStatus;
    QString m_profileStatus;
    RemoteAccessServer *m_remoteAccess = nullptr;
    QString m_remoteAccessStatus;
    UpdateChecker m_updateChecker;
    QString m_diagnosticsStatus;
    QString m_lastCrashNotice;
    QString m_updateStatus;
    QString m_updateVersion;
    QString m_updateUrl;
    QString m_updateNotes;
    bool m_checkingForUpdates = false;
    bool m_updateAvailable = false;
    QDateTime m_focusDeadline;
    qint64 m_focusPausedMilliseconds = 0;
    QString m_focusGoal;
    QString m_reviewGoal;
    bool m_reviewPending = false;
    int m_focusMinutes = 25;
    int m_remainingSeconds = 0;
    int m_totalSeconds = 0;
};
