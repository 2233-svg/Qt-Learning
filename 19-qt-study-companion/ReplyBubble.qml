import QtQuick
import QtQuick.Window

Window {
    id: bubble
    required property Window anchorWindow
    required property StudyCompanion companion
    property bool suspended: false
    property bool showing: false

    readonly property int stage: companion.replyStage
    readonly property bool preparing: stage === StudyCompanion.Thinking || stage === StudyCompanion.Writing
    readonly property rect workArea: anchorWindow.screen ? companion.workArea(anchorWindow) : Qt.rect(0, 0, 0, 0)
    readonly property bool fitsAbove: anchorWindow.y - height - 5 >= workArea.y
    readonly property color accent: stage === StudyCompanion.Failed ? Theme.error
        : stage === StudyCompanion.Answered && companion.replyTone === "correct" ? "#4B765F"
        : stage === StudyCompanion.Answered && companion.replyTone === "incorrect" ? "#9C5945"
        : "#625B82"

    objectName: "replyBubble"
    title: companion.characterName + " · 对话提示"
    transientParent: anchorWindow
    visible: anchorWindow.visible && !suspended && showing
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.NoDropShadowWindowHint
           | Qt.WindowDoesNotAcceptFocus | Qt.WindowTransparentForInput
           | (companion.alwaysOnTop ? Qt.WindowStaysOnTopHint : 0)
    color: "transparent"
    width: 300
    height: Math.ceil(content.implicitHeight + 29)
    x: {
        const center = anchorWindow.x + (anchorWindow.width - width) / 2
        const right = anchorWindow.x + anchorWindow.width + 8
        const preferred = fitsAbove ? center : right + width <= workArea.x + workArea.width
            ? right : anchorWindow.x - width - 8
        return Math.round(Math.max(workArea.x, Math.min(preferred, workArea.x + workArea.width - width)))
    }
    y: fitsAbove ? anchorWindow.y - height - 5 : Math.max(workArea.y, anchorWindow.y + 5)

    function headline() {
        switch (stage) {
        case StudyCompanion.Thinking: return "正在思考"
        case StudyCompanion.Writing: return "正在整理回答"
        case StudyCompanion.Failed: return "这次没收到回复"
        case StudyCompanion.Canceled: return "已停止这次回答"
        case StudyCompanion.Answered:
            switch (companion.replyTone) {
            case "correct": return "这个判断是对的"
            case "partial": return "思路对了一部分"
            case "incorrect": return "这里需要修正"
            case "clarify": return "还需要确认一点"
            default: return "想好了"
            }
        default: return ""
        }
    }

    function thinkingPreview() {
        const text = String(companion.liveReasoning || "").trim()
        return text.length > 360 ? "…" + text.slice(-360) : text
    }

    Connections {
        target: bubble.companion
        function onReplyFeedbackChanged() {
            bubble.showing = bubble.stage !== StudyCompanion.NoReply
            if (bubble.showing && !bubble.preparing)
                linger.restart()
            else
                linger.stop()
        }
    }

    Timer {
        id: linger
        interval: bubble.stage === StudyCompanion.Canceled ? 2500 : 6400
        onTriggered: bubble.showing = false
    }

    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 3
        width: 10
        height: 10
        rotation: 45
        color: Theme.paper
        border.color: Theme.edge
        visible: bubble.fitsAbove
    }

    Rectangle {
        anchors.fill: parent
        anchors.bottomMargin: 8
        radius: 14
        color: Theme.paper
        border.color: Theme.edge

        Column {
            id: content
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: 12
            spacing: 4

            Row {
                spacing: 7
                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: 7
                    height: 7
                    radius: 4
                    color: bubble.accent
                    SequentialAnimation on opacity {
                        running: bubble.visible && bubble.preparing
                        loops: Animation.Infinite
                        NumberAnimation { from: 1; to: 0.42; duration: 640; easing.type: Easing.InOutSine }
                        NumberAnimation { from: 0.42; to: 1; duration: 640; easing.type: Easing.InOutSine }
                    }
                }
                Text {
                    objectName: "replyHeadline"
                    text: bubble.headline()
                    color: bubble.accent
                    font.pixelSize: 13
                    font.weight: Font.DemiBold
                }
            }

            Rectangle {
                objectName: "replyThinking"
                width: parent.width
                visible: bubble.companion.showReasoning
                    && bubble.preparing
                    && bubble.companion.reasoningAvailable
                implicitHeight: thinkingText.implicitHeight + 14
                radius: 8
                color: "#F3EAD8"
                border.color: "#E5D8BE"

                Text {
                    id: thinkingText
                    anchors.fill: parent
                    anchors.margins: 7
                    text: bubble.thinkingPreview()
                    color: "#655A48"
                    font.pixelSize: 11
                    textFormat: Text.MarkdownText
                    wrapMode: Text.Wrap
                    maximumLineCount: 6
                    elide: Text.ElideRight
                }
            }

            Text {
                objectName: "replySummary"
                width: parent.width
                text: bubble.companion.replySummary
                visible: text.length > 0
                color: Theme.ink
                font.pixelSize: 13
                textFormat: Text.PlainText
                wrapMode: Text.Wrap
                maximumLineCount: 3
                elide: Text.ElideRight
            }
        }
    }
}
