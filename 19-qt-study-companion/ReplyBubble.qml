pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: bubble
    required property Window anchorWindow
    required property StudyCompanion companion
    signal openRequested(string target)
    property bool suspended: false
    property bool showing: false
    property string destination: "chat"
    property string headline: ""
    property string summary: ""
    property string status: "neutral"
    property int knownPending: 0
    property var lastShown: ({})
    readonly property rect workArea: anchorWindow.screen ? companion.workArea(anchorWindow) : Qt.rect(0, 0, 0, 0)
    readonly property bool fitsAbove: anchorWindow.y - height - 6 >= workArea.y

    objectName: "replyBubble"
    title: companion.characterName + " · 状态"
    transientParent: anchorWindow
    visible: anchorWindow.visible && !suspended && showing
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.NoDropShadowWindowHint | Qt.WindowDoesNotAcceptFocus
           | (companion.alwaysOnTop ? Qt.WindowStaysOnTopHint : 0)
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
    onHeightChanged: if (visible) companion.roundPopup(bubble, Theme.radiusBubble)
    onVisibleChanged: if (visible) companion.roundPopup(bubble, Theme.radiusBubble)

    function dismiss() {
        showing = false
        linger.stop()
    }

    function offer(target, title, detail, tone) {
        if (suspended || !companion.mayInterrupt()) {
            dismiss()
            return
        }
        const key = target + "/" + title
        const now = Date.now()
        if (lastShown[key] && now - lastShown[key] < 15000)
            return
        lastShown[key] = now
        destination = target
        headline = title
        summary = detail || ""
        status = tone || "neutral"
        showing = true
        linger.restart()
    }

    Connections {
        target: bubble.companion
        function onQuietModeChanged() {
            if (!bubble.companion.mayInterrupt())
                bubble.dismiss()
        }
        function onFocusStarted() { bubble.dismiss() }
        function onFocusFinished() { bubble.offer("focus", "专注已结束", "复盘入口在主面板", "done") }
        function onReplyFeedbackChanged() {
            switch (bubble.companion.replyStage) {
            case StudyCompanion.Thinking:
            case StudyCompanion.Writing:
                bubble.offer("chat", "正在回答", "", "busy")
                break
            case StudyCompanion.Answered:
                bubble.offer("chat", "回答已就绪", bubble.companion.replySummary, "done")
                break
            case StudyCompanion.Failed:
                bubble.offer("chat", "回复失败", "打开主面板查看原因", "error")
                break
            case StudyCompanion.Canceled:
                bubble.offer("chat", "已停止回答", "", "neutral")
                break
            }
        }
        function onLocalTaskFeedback(kind, outcome) {
            const voice = kind === "voice-training"
            const label = voice ? "音色训练准备" : "Agent 任务"
            const result = outcome === "done" ? "已完成" : outcome === "canceled" ? "已取消" : "失败"
            bubble.offer(voice ? "voice" : "agent", label + result, "", outcome)
        }
        function onKnowledgeAnswerReady(answer) {
            if (answer === "检索已取消。")
                return
            const hasEvidence = bubble.companion.knowledgeEvidence.length > 0
            bubble.offer("knowledge", "检索结束", hasEvidence ? "有文档片段可核对" : "结果在主面板", "done")
        }
        function onKnowledgeChanged() {
            const count = bubble.companion.knowledgeConflicts.length + bubble.companion.relationshipChanges.length
            if (count > bubble.knownPending)
                bubble.offer("confirm", "有待确认项", "到知识库查看", "pending")
            bubble.knownPending = count
        }
    }

    Component.onCompleted: knownPending = companion.knowledgeConflicts.length + companion.relationshipChanges.length

    Timer {
        id: linger
        interval: bubble.status === "busy" ? 2400 : 4200
        onTriggered: bubble.dismiss()
    }
    Timer {
        interval: 180
        repeat: true
        running: bubble.showing
        onTriggered: if (!bubble.companion.mayInterrupt()) bubble.dismiss()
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
            text: bubble.headline
            stateName: bubble.status
            maximumLineCount: 1
            elide: Text.ElideRight
        }
        Label {
            objectName: "replySummary"
            Layout.fillWidth: true
            visible: text.length > 0
            text: bubble.summary
            textFormat: Text.PlainText
            color: Theme.ink
            font.pixelSize: Theme.bodySize
            lineHeightMode: Text.FixedHeight
            lineHeight: 22
            wrapMode: Text.Wrap
            maximumLineCount: 2
            elide: Text.ElideRight
        }
        RowLayout {
            spacing: Theme.space8
            PaperButton {
                compact: true
                text: "打开主面板"
                onClicked: {
                    bubble.dismiss()
                    bubble.openRequested(bubble.destination)
                }
            }
            PaperButton {
                compact: true
                quiet: true
                text: "稍后"
                onClicked: bubble.dismiss()
            }
        }
    }
}
