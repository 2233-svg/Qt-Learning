pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: bubble
    required property Window anchorWindow
    required property StudyCompanion companion
    required property WorkspaceStatus workspaceStatus
    signal openRequested(string target)
    signal reviewRequested(var review)
    property bool suspended: false
    property bool panelVisible: false
    property bool showing: false
    property bool chatReplyActive: false
    property string reasoningPreview: ""
    readonly property bool showReasoningPreview: companion.showReasoning && reasoningPreview.length > 0
    property string dismissedActivity: ""
    property bool activityAllowed: false
    readonly property var liveActivity: workspaceStatus.activity
    readonly property string liveKey: liveActivity.bubble ? liveActivity.key : ""
    readonly property bool showingWork: liveKey.length > 0 && dismissedActivity !== liveKey && activityAllowed
        && !chatReplyActive && (!panelVisible || liveKey === "analysis")
    property string destination: "chat"
    property string headline: ""
    property string summary: ""
    property string status: "neutral"
    property int knownPending: 0
    property var lastShown: ({})
    property bool dailyNotice: false
    readonly property rect workArea: anchorWindow.screen ? companion.workArea(anchorWindow) : Qt.rect(0, 0, 0, 0)
    readonly property bool fitsAbove: anchorWindow.y - height - 6 >= workArea.y

    objectName: "replyBubble"
    title: companion.characterName + " · 状态"
    transientParent: anchorWindow
    visible: anchorWindow.visible && !suspended
        && (showingWork || (showing
            && (!panelVisible || showReasoningPreview || destination === "idle-review")))
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.NoDropShadowWindowHint | Qt.WindowDoesNotAcceptFocus
           | ((companion.alwaysOnTop || companion.gameCompanionMode) ? Qt.WindowStaysOnTopHint : 0)
    color: Theme.white
    width: 268
    height: card.implicitHeight + 2 * Theme.space12
    x: {
        const centered = anchorWindow.x + (anchorWindow.width - width) / 2
        const right = anchorWindow.x + anchorWindow.width + 8
        const preferred = fitsAbove ? centered : right + width <= workArea.x + workArea.width
            ? right : anchorWindow.x - width - 8
        return Math.round(Math.max(workArea.x, Math.min(preferred, workArea.x + workArea.width - width)))
    }
    y: fitsAbove ? anchorWindow.y - height - 6
        : Math.max(workArea.y, Math.min(anchorWindow.y + 6, workArea.y + workArea.height - height))

    onSuspendedChanged: if (suspended) dismiss()
    onShowingChanged: if (showing && destination !== "idle-review") companion.clearIdleReview()
    onPanelVisibleChanged: if (panelVisible && !chatReplyActive && !showReasoningPreview) dismiss()
    onLiveKeyChanged: {
        dismissedActivity = ""
        activityAllowed = companion.mayInterrupt()
    }
    onHeightChanged: if (visible) companion.roundPopup(bubble, Theme.radiusBubble)
    onVisibleChanged: if (visible) companion.roundPopup(bubble, Theme.radiusBubble)

    function dismiss() {
        companion.clearIdleReview()
        if (destination === "idle-review") {
            destination = "chat"
        }
        showing = false
        dailyNotice = false
        chatReplyActive = false
        reasoningPreview = ""
        linger.stop()
    }

    function offer(target, title, detail, tone) {
        if (chatReplyActive && companion.showReasoning)
            return
        if ((panelVisible && target !== "idle-review") || suspended || !companion.mayInterrupt()) {
            dismiss()
            return
        }
        const key = target + "/" + title
        const now = Date.now()
        if (target !== "idle-review" && lastShown[key] && now - lastShown[key] < 15000)
            return
        if (target !== "idle-review")
            lastShown[key] = now
        if (destination === "idle-review")
            companion.clearIdleReview()
        destination = target
        headline = title
        summary = detail || ""
        chatReplyActive = false
        reasoningPreview = ""
        status = tone || "neutral"
        dailyNotice = false
        showing = true
        linger.restart()
    }

    function beginChatReply() {
        dismiss()
        if (suspended || !companion.conversationFeedbackAllowed())
            return
        destination = "chat"
        headline = companion.showReasoning ? qsTr("正在思考") : qsTr("正在回答")
        summary = ""
        status = "busy"
        chatReplyActive = true
        showing = true
        if (!companion.showReasoning)
            linger.restart()
    }

    function finishChatReply(title, detail, tone) {
        const keepPreview = chatReplyActive && tone === "done" && showReasoningPreview
        if (suspended || !companion.conversationFeedbackAllowed() || (panelVisible && !keepPreview)) {
            dismiss()
            return
        }
        if (!keepPreview)
            reasoningPreview = ""
        chatReplyActive = false
        if (destination === "idle-review")
            companion.clearIdleReview()
        destination = "chat"
        headline = title
        summary = detail
        status = tone
        showing = true
        linger.restart()
    }

    Connections {
        target: bubble.companion
        function onIdleReviewReady(message) {
            bubble.offer("idle-review", qsTr("学习建议"), message, "neutral")
        }
        function onDailyReminderChanged() {
            const reminder = bubble.companion.dailyReminder
            if (!reminder.title) {
                if (bubble.dailyNotice)
                    bubble.dismiss()
                return
            }
            bubble.offer(reminder.target, reminder.title, reminder.detail, "pending")
            bubble.dailyNotice = bubble.showing && bubble.headline === reminder.title
        }
        function onDailyReminderOptionsChanged() {
            if (bubble.destination === "idle-review")
                bubble.dismiss()
        }
        function onQuietModeChanged() {
            bubble.activityAllowed = bubble.companion.mayInterrupt()
            if (!bubble.activityAllowed)
                bubble.dismiss()
        }
        function onFocusStarted() { bubble.activityAllowed = false; bubble.dismiss() }
        function onCharacterChanged() { bubble.dismiss() }
        function onBusyChanged() {
            if (bubble.destination === "idle-review" && bubble.companion.busy)
                bubble.dismiss()
        }
        function onChatChanged() {
            if (bubble.destination === "idle-review")
                bubble.dismiss()
            else
                bubble.companion.clearIdleReview()
        }
        function onLearningSuggestionChanged() {
            if (bubble.destination === "idle-review" && !bubble.companion.learningPrompts)
                bubble.dismiss()
        }
        function onFocusFinished() { bubble.offer("focus", "专注已结束", "复盘入口在主面板", "done") }
        function onCompanionSpoke(title, text, tone) {
            bubble.offer("chat", title, text, tone)
        }
        function onReasoningChanged() {
            if (!bubble.chatReplyActive || !bubble.companion.showReasoning || !bubble.companion.conversationFeedbackAllowed())
                return
            const text = bubble.companion.liveReasoning.trim().replace(/\s+/g, " ")
            if (text.length)
                bubble.reasoningPreview = text.length > 56
                    ? "…" + text.slice(-56).replace(/^[\uDC00-\uDFFF]/, "") : text
        }
        function onReplyFeedbackChanged() {
            switch (bubble.companion.replyStage) {
            case StudyCompanion.Thinking:
                bubble.beginChatReply()
                break
            case StudyCompanion.Writing:
                if (bubble.chatReplyActive)
                    bubble.headline = qsTr("正在回答")
                break
            case StudyCompanion.Answered:
                bubble.finishChatReply(qsTr("回答已就绪"), bubble.companion.replySummary, "done")
                break
            case StudyCompanion.Failed:
                bubble.finishChatReply(qsTr("回复失败"), qsTr("打开主面板查看原因"), "error")
                break
            case StudyCompanion.Canceled:
                bubble.finishChatReply(qsTr("已停止回答"), "", "neutral")
                break
            default:
                if (bubble.chatReplyActive)
                    bubble.dismiss()
                break
            }
        }
        function onLocalTaskFeedback(kind, outcome) {
            const voice = kind === "voice-training"
            const label = voice ? "音色训练准备" : "Agent 任务"
            const result = outcome === "done" ? "已完成" : outcome === "canceled" ? "已取消" : "失败"
            bubble.offer(voice ? "voice" : "agent", label + result, "", outcome)
        }
    }

    Connections {
        target: bubble.workspaceStatus
        function onRecentChanged() {
            const notice = bubble.workspaceStatus.recent
            if (notice.key)
                bubble.offer(notice.target, notice.title, notice.detail, notice.tone)
        }
        function onAttentionCountChanged() {
            const count = bubble.workspaceStatus.attentionCount
            if (count > bubble.knownPending) {
                const notice = bubble.workspaceStatus.attention
                if (notice.key)
                    bubble.offer(notice.target, notice.title, notice.detail, notice.tone)
            }
            bubble.knownPending = count
        }
    }

    Component.onCompleted: knownPending = workspaceStatus.attentionCount

    Timer {
        id: linger
        interval: bubble.destination === "idle-review" || bubble.dailyNotice ? 12000 : bubble.status === "busy" ? 2400 : 4200
        onTriggered: bubble.dismiss()
    }
    Timer {
        interval: 60000
        repeat: true
        running: bubble.anchorWindow.visible && !bubble.suspended
            && !bubble.showing && !bubble.showingWork && bubble.companion.learningPrompts
        onTriggered: bubble.companion.requestIdleReview()
    }
    Timer {
        interval: 180
        repeat: true
        running: bubble.showing || bubble.showingWork
        onTriggered: {
            if (!bubble.companion.mayInterrupt()) {
                bubble.activityAllowed = false
                bubble.dismiss()
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.white
        border.color: Theme.controlEdge
        radius: Theme.radiusBubble
    }
    ColumnLayout {
        id: card
        x: Theme.space12
        y: Theme.space12
        width: parent.width - 2 * Theme.space12
        spacing: Theme.space8
        StatusLabel {
            objectName: "replyHeadline"
            Layout.fillWidth: true
            text: bubble.showingWork ? bubble.liveActivity.title : bubble.headline
            stateName: bubble.showingWork ? bubble.liveActivity.tone : bubble.status
            maximumLineCount: 1
            elide: Text.ElideRight
        }
        Label {
            objectName: "replySummary"
            Layout.fillWidth: true
            visible: text.length > 0
            text: bubble.showingWork ? bubble.liveActivity.detail
                : bubble.showReasoningPreview ? qsTr("思考过程 · %1").arg(bubble.reasoningPreview) : bubble.summary
            textFormat: Text.PlainText
            color: Theme.ink
            font.pixelSize: Theme.bodySize
            lineHeightMode: Text.FixedHeight
            lineHeight: 22
            wrapMode: Text.WrapAnywhere
            maximumLineCount: 2
            elide: Text.ElideRight
        }
        RowLayout {
            spacing: Theme.space8
            PaperButton {
                compact: true
                text: bubble.showingWork ? (bubble.liveKey === "analysis" ? qsTr("打开知识库") : qsTr("查看进度"))
                    : bubble.destination === "idle-review" ? qsTr("去复习")
                    : bubble.destination === "confirm" ? qsTr("查看待确认") : qsTr("打开主面板")
                onClicked: {
                    if (bubble.showingWork) {
                        const target = bubble.liveActivity.target
                        bubble.dismissedActivity = bubble.liveKey
                        bubble.dismiss()
                        bubble.openRequested(target)
                        return
                    }
                    if (bubble.destination === "idle-review") {
                        const review = bubble.companion.takeIdleReview(true)
                        bubble.dismiss()
                        if (review.title !== undefined)
                            bubble.reviewRequested(review)
                        return
                    }
                    const target = bubble.showReasoningPreview ? "chat-reasoning" : bubble.destination
                    if (bubble.dailyNotice)
                        bubble.companion.dismissDailyReminder()
                    bubble.dismiss()
                    bubble.openRequested(target)
                }
            }
            PaperButton {
                compact: true
                quiet: true
                text: "稍后"
                onClicked: {
                    if (bubble.showingWork)
                        bubble.dismissedActivity = bubble.liveKey
                    if (bubble.destination === "idle-review")
                        bubble.companion.takeIdleReview(false)
                    if (bubble.dailyNotice)
                        bubble.companion.dismissDailyReminder()
                    bubble.dismiss()
                }
            }
        }
    }
}
