pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: chatWindow
    required property StudyCompanion companion
    signal settingsRequested()
    signal focusRequested()

    objectName: "chatWindow"
    title: companion.avatarName + " · 对话"
    width: 1180
    height: 800
    minimumWidth: 980
    minimumHeight: 620
    color: Theme.paper
    property var expandedReasoning: ({})
    property bool agentPanelExpanded: false
    property int currentPage: 0
    property var selectedAttachments: []
    onCurrentPageChanged: updateLearningActivity()
    onVisibleChanged: updateLearningActivity()
    onActiveChanged: updateLearningActivity()

    function updateLearningActivity() {
        if (companion)
            companion.setLearningPageVisible(visible && active && currentPage === 4)
    }

    function present() {
        show()
        raise()
        requestActivate()
        composer.forceActiveFocus()
    }

    function contentInset() {
        return Math.max(16, (chatWindow.width - 1040) / 2)
    }

    function send() {
        const learning = selectedAttachments.length > 0
        const sent = learning
            ? companion.learnChatAttachments(selectedAttachments.map(item => item.path), composer.text.trim())
            : companion.sendMessage(composer.text.trim())
        if (sent) {
            composer.clear()
            selectedAttachments = []
        }
    }

    function toggleReasoning(key) {
        const next = Object.assign({}, expandedReasoning)
        next[key] = !next[key]
        expandedReasoning = next
    }

    function submitAgent(resume, inputField) {
        const field = inputField || inlineAgentTaskInput
        const request = field.text.trim() + attachmentPrompt()
        if (request.length === 0 || companion.busy)
            return
        const started = resume
            ? companion.resumeProjectTask(request)
            : companion.maintainProject(request)
        if (started)
            field.clear()
    }

    function localPath(url) {
        const value = String(url || "")
        return value.startsWith("file:///")
            ? decodeURIComponent(value.slice(8)) : value
    }

    function addAttachmentPaths(paths, kind) {
        const next = selectedAttachments.slice()
        for (const path of paths) {
            const cleanPath = String(path || "").trim()
            if (cleanPath.length === 0 || next.some(item => item.path === cleanPath))
                continue
            next.push({path: cleanPath, kind: kind})
        }
        selectedAttachments = next
    }

    function attachmentPrompt() {
        if (selectedAttachments.length === 0)
            return ""
        return "\n\n附件路径：\n" + selectedAttachments
            .map(item => "- " + item.path).join("\n")
    }

    Menu {
        id: attachmentMenu
        MenuItem {
            text: "添加文件"
            onTriggered: attachmentFileDialog.open()
        }
        MenuItem {
            text: "添加文件夹"
            onTriggered: attachmentFolderDialog.open()
        }
    }

    FileDialog {
        id: attachmentFileDialog
        title: "选择要附加的文件"
        fileMode: FileDialog.OpenFiles
        onAccepted: {
            chatWindow.addAttachmentPaths(selectedFiles.map(file => chatWindow.localPath(file)),
                                          "file")
        }
    }

    FolderDialog {
        id: attachmentFolderDialog
        title: "选择要附加的文件夹"
        onAccepted: {
            chatWindow.addAttachmentPaths([chatWindow.localPath(selectedFolder)], "folder")
        }
    }

    function submitMemory() {
        if (companion.addMemory(memoryInput.text))
            memoryInput.clear()
    }

    function statusLabel(status) {
        if (status === "completed")
            return "完成"
        if (status === "failed")
            return "失败"
        if (status === "in_progress")
            return "进行中"
        return status || "记录"
    }

    function statusColor(status) {
        if (status === "completed")
            return "#56745E"
        if (status === "failed")
            return Theme.error
        return "#8D6B3F"
    }

    function visibleDetail(detail) {
        const text = String(detail || "")
        return text.length > 1800
            ? text.slice(0, 1800) + "\n…（日志过长，已省略显示）" : text
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            id: sidebar
            Layout.preferredWidth: 232
            Layout.fillHeight: true
            color: "#F1EEE6"
            border.color: "#E1DACC"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 10

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 9

                    Rectangle {
                        Layout.preferredWidth: 34
                        Layout.preferredHeight: 34
                        radius: 17
                        color: Theme.ink
                        border.color: Theme.gold

                        Text {
                            anchors.centerIn: parent
                            text: chatWindow.companion.avatarName.slice(0, 1)
                            color: "#FFF7E4"
                            font.pixelSize: 17
                            font.weight: Font.DemiBold
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 1

                        Text {
                            Layout.fillWidth: true
                            text: "Study Companion"
                            color: Theme.ink
                            font.pixelSize: 14
                            font.weight: Font.DemiBold
                            elide: Text.ElideRight
                        }
                        Text {
                            Layout.fillWidth: true
                            text: chatWindow.companion.avatarName
                            color: Theme.muted
                            font.pixelSize: 11
                            elide: Text.ElideRight
                        }
                    }
                }

                PaperButton {
                    Layout.fillWidth: true
                    primary: true
                    text: "＋  新对话"
                    enabled: !chatWindow.companion.busy
                    onClicked: chatWindow.companion.clearChat()
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1
                    color: "#DED6C9"
                }

                Text {
                    text: "工作区"
                    color: Theme.muted
                    font.pixelSize: 11
                    font.weight: Font.DemiBold
                }

                PaperButton {
                    Layout.fillWidth: true
                    quiet: chatWindow.currentPage !== 0
                    text: "对话"
                    onClicked: chatWindow.currentPage = 0
                }
                PaperButton {
                    Layout.fillWidth: true
                    quiet: chatWindow.currentPage !== 1
                    text: "Agent 工作台"
                    onClicked: chatWindow.currentPage = 1
                }
                PaperButton {
                    Layout.fillWidth: true
                    quiet: chatWindow.currentPage !== 2
                    text: "上下文"
                    onClicked: chatWindow.currentPage = 2
                }
                PaperButton {
                    Layout.fillWidth: true
                    quiet: chatWindow.currentPage !== 3
                    text: "Token 用量"
                    onClicked: chatWindow.currentPage = 3
                }
                PaperButton {
                    Layout.fillWidth: true
                    quiet: chatWindow.currentPage !== 4
                    text: "知识库"
                    onClicked: chatWindow.currentPage = 4
                }

                Item { Layout.fillHeight: true }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1
                    color: "#DED6C9"
                }

                Text {
                    Layout.fillWidth: true
                    text: "当前模型"
                    color: Theme.muted
                    font.pixelSize: 11
                }
                Text {
                    Layout.fillWidth: true
                    text: chatWindow.companion.configured
                        ? chatWindow.companion.model : "模型待配置"
                    color: Theme.ink
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                    elide: Text.ElideRight
                }

                PaperButton {
                    Layout.fillWidth: true
                    quiet: true
                    text: "设置"
                    onClicked: chatWindow.settingsRequested()
                }
            }
        }

        ColumnLayout {
            id: mainColumn
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            color: Theme.ink

            RowLayout {
                width: Math.max(0, parent.width - 28)
                anchors.centerIn: parent
                spacing: 10

                Rectangle {
                    Layout.preferredWidth: 38
                    Layout.preferredHeight: 38
                    radius: 19
                    color: "#46516B"
                    border.color: "#C99D5D"

                    Text {
                        anchors.centerIn: parent
                        text: chatWindow.companion.avatarName.slice(0, 1)
                        color: "#FFF6DF"
                        font.pixelSize: 19
                        font.weight: Font.DemiBold
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    spacing: 3
                    Text {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: chatWindow.companion.avatarName
                        color: "#FFFAED"
                        font.pixelSize: 19
                        font.weight: Font.DemiBold
                        elide: Text.ElideRight
                    }
                    Text {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        text: chatWindow.companion.configured
                            ? chatWindow.companion.model : "模型待配置"
                        elide: Text.ElideRight
                        color: "#F2CB87"
                        font.pixelSize: 12
                    }
                }
                PaperButton {
                    compact: true
                    Layout.preferredWidth: 58
                    Layout.minimumWidth: 58
                    text: "专注"
                    onClicked: chatWindow.focusRequested()
                }
                PaperButton {
                    objectName: "modelSettingsButton"
                    compact: true
                    Layout.preferredWidth: 58
                    Layout.minimumWidth: 58
                    text: "设置"
                    onClicked: chatWindow.settingsRequested()
                }
            }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: chatWindow.currentPage

            ColumnLayout {
                spacing: 0

                ListView {
                    id: transcript
                    objectName: "transcript"
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.topMargin: 16
                    Layout.bottomMargin: 12
                    spacing: 10
                    clip: true
                    boundsBehavior: Flickable.StopAtBounds
                    model: chatWindow.companion.chat
                    ScrollBar.vertical: ScrollBar {}
                    onContentHeightChanged: {
                        if (atYEnd)
                            Qt.callLater(positionViewAtEnd)
                    }
                    onCountChanged: Qt.callLater(positionViewAtEnd)

                    delegate: Item {
                        id: row
                        required property int index
                        required property var modelData
                        readonly property bool own: modelData.kind === "user" || modelData.kind === "local-user"
                        readonly property bool localText: modelData.kind === "local-user" || modelData.kind === "local-assistant"
                        readonly property bool note: modelData.kind === "note"
                        readonly property string reasoning: String(modelData.reasoning || "")
                        readonly property string reasoningKey: String(modelData.time || "")
                            + ":" + String(modelData.text || "").slice(0, 36)
                        readonly property bool reasoningOpen: chatWindow.expandedReasoning[reasoningKey] === true
                        width: transcript.width
                        height: bubble.height

                        Rectangle {
                            id: bubble
                            x: row.note ? (row.width - width) / 2
                                : row.own ? row.width - width - 4 : 0
                            width: row.note ? Math.min(row.width - 20, body.implicitWidth + 20)
                                : row.own
                                    ? Math.min(680, Math.max(150, row.width * 0.72))
                                    : Math.min(820, row.width - 12)
                            height: contentColumn.implicitHeight + 20
                            radius: 11
                            color: row.note ? "transparent" : row.own ? Theme.goldPale : Theme.white
                            border.width: row.note ? 0 : 1
                            border.color: row.own ? "#E9D8B3" : Theme.edge

                            ColumnLayout {
                                id: contentColumn
                                anchors.fill: parent
                                anchors.margins: 10
                                spacing: 6

                                Button {
                                    objectName: "reasoningToggle"
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 30
                                    visible: !row.own && !row.note
                                        && chatWindow.companion.showReasoning
                                        && row.reasoning.length > 0
                                    padding: 0
                                    background: null
                                    Accessible.name: row.reasoningOpen ? "收起思考过程" : "展开思考过程"
                                    contentItem: Text {
                                        text: (row.reasoningOpen ? "▾ " : "▸ ")
                                            + "思考过程 · " + row.reasoning.length + " 字"
                                        color: "#8D6B3F"
                                        font.pixelSize: 12
                                        font.weight: Font.DemiBold
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                    onClicked: chatWindow.toggleReasoning(row.reasoningKey)
                                }

                                Rectangle {
                                    objectName: "reasoningPanel"
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: Math.min(190, reasoningText.contentHeight + 20)
                                    visible: !row.own && !row.note
                                        && chatWindow.companion.showReasoning
                                        && row.reasoning.length > 0 && row.reasoningOpen
                                    radius: 7
                                    color: "#F3EAD8"
                                    border.color: "#E5D8BE"

                                    TextEdit {
                                        id: reasoningText
                                        anchors.fill: parent
                                        anchors.margins: 9
                                        clip: true
                                        text: row.reasoning
                                        textFormat: TextEdit.MarkdownText
                                        readOnly: true
                                        selectByMouse: true
                                        wrapMode: TextEdit.Wrap
                                        color: "#655A48"
                                        font.pixelSize: 12
                                        font.family: "Microsoft YaHei UI"
                                    }
                                }

                                TextEdit {
                                    id: body
                                    Layout.fillWidth: true
                                    text: row.modelData.text
                                    textFormat: row.localText ? TextEdit.PlainText : TextEdit.MarkdownText
                                    readOnly: true
                                    selectByMouse: true
                                    wrapMode: TextEdit.Wrap
                                    color: row.note ? Theme.muted : Theme.ink
                                    font.pixelSize: row.note ? 12 : 14
                                    font.family: "Microsoft YaHei UI"
                                    Layout.preferredHeight: Math.max(20, contentHeight)
                                }

                                RowLayout {
                                    Layout.fillWidth: true
                                    visible: !row.note
                                    Text {
                                        Layout.fillWidth: true
                                        text: row.own ? "你" : chatWindow.companion.characterName
                                        color: Theme.muted
                                        font.pixelSize: 10
                                        elide: Text.ElideRight
                                    }
                                    Text {
                                        text: row.modelData.time || ""
                                        color: Theme.muted
                                        font.pixelSize: 10
                                    }
                                    PaperButton {
                                        compact: true
                                        quiet: true
                                        visible: !row.own
                                        text: "朗读"
                                        onClicked: chatWindow.companion.speakText(row.modelData.text)
                                    }
                                }
                            }
                        }
                    }

                    Text {
                        anchors.centerIn: parent
                        width: Math.min(parent.width - 48, 360)
                        visible: chatWindow.companion.chat.length === 0
                        text: "这里会显示你和桌宠的学习对话。"
                        textFormat: Text.PlainText
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        color: Theme.muted
                        font.pixelSize: 13
                    }
                }

                Rectangle {
                    id: inlineAgentCard
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.bottomMargin: 8
                    visible: chatWindow.agentPanelExpanded
                        || chatWindow.companion.agentBusy
                        || chatWindow.companion.agentEvents.length > 0
                    implicitHeight: inlineAgentColumn.implicitHeight + 20
                    radius: 12
                    color: "#F7F8FC"
                    border.color: chatWindow.companion.agentBusy ? "#B8C5E1" : Theme.edge

                    ColumnLayout {
                        id: inlineAgentColumn
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            Text {
                                Layout.fillWidth: true
                                text: "本机 Agent"
                                color: Theme.ink
                                font.pixelSize: 13
                                font.weight: Font.DemiBold
                            }

                            Text {
                                text: chatWindow.companion.agentBusy
                                    ? chatWindow.companion.agentStatus
                                    : chatWindow.companion.agentEvents.length > 0
                                        ? "已记录 " + chatWindow.companion.agentEvents.length + " 个步骤"
                                        : "可在这里执行项目任务"
                                color: chatWindow.companion.agentBusy ? "#6B7FA8" : Theme.muted
                                font.pixelSize: 11
                                elide: Text.ElideRight
                            }

                            PaperButton {
                                compact: true
                                quiet: true
                                text: chatWindow.agentPanelExpanded ? "收起" : "展开"
                                onClicked: chatWindow.agentPanelExpanded = !chatWindow.agentPanelExpanded
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            visible: chatWindow.agentPanelExpanded
                            spacing: 8

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                ComboBox {
                                    id: inlineAgentSandbox
                                    Layout.preferredWidth: 170
                                    enabled: !chatWindow.companion.agentBusy
                                    model: ["只读分析", "工作区可写"]
                                    currentIndex: chatWindow.companion.agentSandboxMode === "read-only" ? 0 : 1
                                    onActivated: function(index) {
                                        chatWindow.companion.agentSandboxMode = index === 0
                                            ? "read-only" : "workspace-write"
                                    }
                                }

                                Text {
                                    Layout.fillWidth: true
                                    text: "工作目录：" + (chatWindow.companion.agentWorkspace || "未找到项目目录")
                                    color: Theme.muted
                                    font.pixelSize: 10
                                    elide: Text.ElideMiddle
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 64
                                radius: 8
                                color: Theme.white
                                border.color: inlineAgentTaskInput.activeFocus ? "#7B8FB8" : Theme.edge

                                TextArea {
                                    id: inlineAgentTaskInput
                                    anchors.fill: parent
                                    anchors.margins: 1
                                    padding: 9
                                    background: null
                                    color: Theme.ink
                                    placeholderText: "描述要检查、修改或验证的项目任务…"
                                    placeholderTextColor: Theme.muted
                                    wrapMode: TextEdit.Wrap
                                    textFormat: TextEdit.PlainText
                                    selectByMouse: true
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 6

                                PaperButton {
                                    Layout.fillWidth: true
                                    primary: true
                                    text: "开始新任务"
                                    enabled: !chatWindow.companion.busy
                                        && inlineAgentTaskInput.text.trim().length > 0
                                    onClicked: chatWindow.submitAgent(false, inlineAgentTaskInput)
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: "继续会话"
                                    enabled: !chatWindow.companion.busy
                                        && chatWindow.companion.canResumeAgent
                                        && inlineAgentTaskInput.text.trim().length > 0
                                    onClicked: chatWindow.submitAgent(true, inlineAgentTaskInput)
                                }
                                PaperButton {
                                    compact: true
                                    quiet: true
                                    visible: chatWindow.companion.agentBusy
                                    text: "停止"
                                    onClicked: chatWindow.companion.cancelAgentTask()
                                }
                            }

                            ListView {
                                id: inlineAgentTimeline
                                Layout.fillWidth: true
                                Layout.preferredHeight: Math.min(180, contentHeight)
                                visible: chatWindow.companion.agentEvents.length > 0
                                clip: true
                                spacing: 5
                                model: chatWindow.companion.agentEvents
                                ScrollBar.vertical: ScrollBar {}

                                delegate: Rectangle {
                                    id: inlineEvent
                                    required property var modelData
                                    property bool detailsExpanded: false
                                    width: inlineAgentTimeline.width
                                    height: inlineEventColumn.implicitHeight + 14
                                    radius: 7
                                    color: "#FFFFFF"
                                    border.color: "#E3E7F0"

                                    Column {
                                        id: inlineEventColumn
                                        x: 8
                                        y: 7
                                        width: parent.width - 16
                                        spacing: 3

                                        Row {
                                            width: parent.width
                                            spacing: 7

                                            Text {
                                                width: parent.width - inlineEventStatus.width - inlineEventTime.width - 14
                                                text: inlineEvent.modelData.title
                                                    || inlineEvent.modelData.type
                                                color: Theme.ink
                                                font.pixelSize: 11
                                                font.weight: Font.DemiBold
                                                elide: Text.ElideRight
                                            }
                                            Text {
                                                id: inlineEventStatus
                                                text: chatWindow.statusLabel(inlineEvent.modelData.status)
                                                color: chatWindow.statusColor(inlineEvent.modelData.status)
                                                font.pixelSize: 10
                                            }
                                            Text {
                                                id: inlineEventTime
                                                text: inlineEvent.modelData.time || ""
                                                color: Theme.muted
                                                font.pixelSize: 9
                                            }
                                        }

                                        Text {
                                            width: parent.width
                                            visible: String(inlineEvent.modelData.command || "").length > 0
                                            text: String(inlineEvent.modelData.command || "")
                                            color: "#5D6B86"
                                            font.family: "Consolas"
                                            font.pixelSize: 10
                                            wrapMode: Text.Wrap
                                        }

                                        Text {
                                            width: parent.width
                                            visible: String(inlineEvent.modelData.detail || "").length > 0
                                            text: inlineEvent.detailsExpanded
                                                ? String(inlineEvent.modelData.detail || "")
                                                : chatWindow.visibleDetail(inlineEvent.modelData.detail)
                                            color: Theme.muted
                                            font.pixelSize: 10
                                            wrapMode: Text.Wrap
                                        }

                                        PaperButton {
                                            compact: true
                                            quiet: true
                                            visible: String(inlineEvent.modelData.detail || "").length > 1800
                                            text: inlineEvent.detailsExpanded ? "收起详情" : "展开详情"
                                            onClicked: inlineEvent.detailsExpanded = !inlineEvent.detailsExpanded
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.bottomMargin: 8
                    Layout.preferredHeight: Math.min(174, liveReasoningText.contentHeight + 52)
                    visible: chatWindow.companion.showReasoning
                        && (chatWindow.companion.reasoningAvailable
                            || (chatWindow.companion.busy
                                && chatWindow.companion.replyStage === StudyCompanion.Thinking))
                    radius: 9
                    color: "#F3EAD8"
                    border.color: "#E2D0AA"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5
                        Text {
                            text: chatWindow.companion.busy
                                ? "思考过程 · 实时"
                                : "思考过程"
                            color: "#8D6B3F"
                            font.pixelSize: 12
                            font.weight: Font.DemiBold
                        }
                        TextEdit {
                            id: liveReasoningText
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            clip: true
                            text: chatWindow.companion.liveReasoning.length > 0
                                ? chatWindow.companion.liveReasoning
                                : "等待模型返回思考过程…"
                            textFormat: TextEdit.MarkdownText
                            readOnly: true
                            selectByMouse: true
                            wrapMode: TextEdit.Wrap
                            color: chatWindow.companion.liveReasoning.length > 0
                                ? "#655A48" : Theme.muted
                            font.pixelSize: 12
                            font.family: "Microsoft YaHei UI"
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.bottomMargin: 13
                    spacing: 8

                    Text {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.chatError.length > 0
                        text: chatWindow.companion.chatError
                        textFormat: Text.PlainText
                        color: Theme.error
                        wrapMode: Text.Wrap
                        font.pixelSize: 12
                    }

                    Flow {
                        Layout.fillWidth: true
                        visible: chatWindow.selectedAttachments.length > 0
                        spacing: 6

                        Repeater {
                            model: chatWindow.selectedAttachments

                            delegate: Rectangle {
                                id: attachmentRow
                                required property int index
                                required property var modelData
                                width: Math.min(260, attachmentLabel.implicitWidth + 42)
                                height: 28
                                radius: 14
                                color: modelData.kind === "folder" ? "#E9F0E8" : "#E9EEF7"
                                border.color: modelData.kind === "folder" ? "#BFD2BF" : "#C5D1E8"

                                Text {
                                    id: attachmentLabel
                                    x: 10
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: parent.width - 34
                                    text: (modelData.kind === "folder" ? "▣ " : "□ ")
                                        + String(modelData.path || "").split("/").pop()
                                    color: Theme.ink
                                    font.pixelSize: 11
                                    elide: Text.ElideMiddle
                                }

                                ToolButton {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: 26
                                    height: 26
                                    text: "×"
                                    padding: 0
                                    onClicked: {
                                        const next = chatWindow.selectedAttachments.slice()
                                        next.splice(attachmentRow.index, 1)
                                        chatWindow.selectedAttachments = next
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 78
                        radius: 10
                        color: Theme.white
                        border.color: composer.activeFocus ? "#A77B35" : Theme.edge

                        ScrollView {
                            anchors.fill: parent
                            anchors.margins: 1
                            ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                            TextArea {
                                id: composer
                                objectName: "messageComposer"
                                Accessible.name: "输入消息"
                                padding: 11
                                font.pixelSize: 14
                                color: Theme.ink
                                placeholderText: "和" + chatWindow.companion.characterName + "聊聊…"
                                placeholderTextColor: Theme.muted
                                wrapMode: TextEdit.Wrap
                                textFormat: TextEdit.PlainText
                                selectByMouse: true
                                background: null
                                Keys.onReturnPressed: function(event) {
                                    if (event.modifiers & Qt.ShiftModifier)
                                        event.accepted = false
                                    else
                                        chatWindow.send()
                                }
                                Keys.onEnterPressed: function(event) {
                                    if (event.modifiers & Qt.ShiftModifier)
                                        event.accepted = false
                                    else
                                        chatWindow.send()
                                }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 7
                        PaperButton {
                            compact: true
                            quiet: true
                            text: "＋"
                            Accessible.name: "添加文件或文件夹"
                            onClicked: attachmentMenu.open()
                        }
                        PaperButton {
                            compact: true
                            text: "重试"
                            visible: chatWindow.companion.canRetry
                            enabled: !chatWindow.companion.busy
                            onClicked: chatWindow.companion.retry()
                        }
                        PaperButton {
                            compact: true
                            text: "复盘"
                            visible: chatWindow.companion.reviewPending
                            enabled: chatWindow.companion.configured && !chatWindow.companion.busy
                            onClicked: chatWindow.companion.requestReview()
                        }
                        PaperButton {
                            compact: true
                            quiet: true
                            text: chatWindow.agentPanelExpanded ? "收起 Agent" : "Agent"
                            onClicked: chatWindow.agentPanelExpanded = !chatWindow.agentPanelExpanded
                        }
                        PaperButton {
                            compact: true
                            quiet: true
                            visible: chatWindow.companion.voiceRuntimeReady
                            enabled: !chatWindow.companion.voiceBuildBusy
                            text: chatWindow.companion.voiceListening ? "停止听写"
                                : chatWindow.companion.voiceSpeaking ? "停止朗读" : "听写"
                            onClicked: {
                                if (chatWindow.companion.voiceListening)
                                    chatWindow.companion.stopVoiceInput()
                                else if (chatWindow.companion.voiceSpeaking)
                                    chatWindow.companion.stopVoice()
                                else
                                    chatWindow.companion.startVoiceInput()
                            }
                        }
                        Item { Layout.fillWidth: true }
                        Text {
                            text: chatWindow.companion.busy ? "正在回复…" : ""
                            visible: text.length > 0
                            color: Theme.muted
                            font.pixelSize: 11
                        }
                        PaperButton {
                            objectName: "sendButton"
                            primary: true
                            text: chatWindow.companion.busy ? "取消" : "发送"
                            enabled: chatWindow.companion.busy
                                || composer.text.trim().length > 0
                                || chatWindow.selectedAttachments.length > 0
                            onClicked: {
                                if (chatWindow.companion.busy)
                                    chatWindow.companion.cancelReply()
                                else
                                    chatWindow.send()
                            }
                        }
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                ToolsPage {
                    anchors.fill: parent
                    companion: chatWindow.companion
                }

                Component {
                    id: legacyToolsPage

                    ScrollView {
                id: toolsScroll
                objectName: "toolsPage"
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                contentWidth: availableWidth
                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                Column {
                    width: Math.max(0, toolsScroll.availableWidth - 20)
                    x: 10
                    y: 14
                    spacing: 12

                    Rectangle {
                        width: parent.width
                        height: 600
                        radius: 12
                        color: Theme.white
                        border.color: Theme.edge
                        ColumnLayout {
                            id: agentColumn
                            x: 14
                            y: 14
                            width: parent.width - 28
                            spacing: 9

                            Text {
                                text: "本机 Agent 工作台"
                                color: Theme.ink
                                font.pixelSize: 17
                                font.weight: Font.DemiBold
                            }
                            Text {
                                Layout.fillWidth: true
                                text: "工作目录：" + (chatWindow.companion.agentWorkspace || "未找到项目目录")
                                textFormat: Text.PlainText
                                color: Theme.muted
                                font.pixelSize: 11
                                wrapMode: Text.Wrap
                            }
                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 10
                                Text {
                                    text: "执行权限"
                                    color: Theme.ink
                                    font.pixelSize: 12
                                }
                                ComboBox {
                                    id: agentSandboxSelector
                                    objectName: "agentSandboxSelector"
                                    Layout.fillWidth: true
                                    enabled: !chatWindow.companion.agentBusy
                                    model: ["只读分析（不修改文件）", "工作区可写（可修改并验证）"]
                                    currentIndex: chatWindow.companion.agentSandboxMode === "read-only" ? 0 : 1
                                    onActivated: function(index) {
                                        chatWindow.companion.agentSandboxMode = index === 0
                                            ? "read-only" : "workspace-write"
                                    }
                                }
                            }
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 92
                                radius: 8
                                color: Theme.paper
                                border.color: agentTaskInput.activeFocus ? "#A77B35" : Theme.edge
                                ScrollView {
                                    anchors.fill: parent
                                    anchors.margins: 1
                                    ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                                    TextArea {
                                        id: agentTaskInput
                                        objectName: "agentTaskInput"
                                        Accessible.name: "输入本机 Agent 任务"
                                        padding: 10
                                        background: null
                                        color: Theme.ink
                                        placeholderText: "例如：检查最近改动并运行测试；或只读分析项目结构"
                                        placeholderTextColor: Theme.muted
                                        wrapMode: TextEdit.Wrap
                                        textFormat: TextEdit.PlainText
                                        selectByMouse: true
                                    }
                                }
                            }
                            GridLayout {
                                Layout.fillWidth: true
                                columns: 2
                                columnSpacing: 8
                                rowSpacing: 8
                                PaperButton {
                                    Layout.fillWidth: true
                                    primary: true
                                    text: "开始新任务"
                                    enabled: !chatWindow.companion.busy
                                        && agentTaskInput.text.trim().length > 0
                                    onClicked: chatWindow.submitAgent(false)
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: "继续上次会话"
                                    enabled: !chatWindow.companion.busy
                                        && chatWindow.companion.canResumeAgent
                                        && agentTaskInput.text.trim().length > 0
                                    onClicked: chatWindow.submitAgent(true)
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    visible: chatWindow.companion.agentBusy
                                    text: "取消任务"
                                    onClicked: chatWindow.companion.cancelAgentTask()
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    compact: true
                                    quiet: true
                                    visible: chatWindow.companion.canResumeAgent
                                    enabled: !chatWindow.companion.agentBusy
                                    text: "清除会话"
                                    onClicked: chatWindow.companion.clearAgentSession()
                                }
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: chatWindow.companion.agentStatus.length > 0
                                text: chatWindow.companion.agentStatus
                                color: chatWindow.companion.agentBusy ? "#8D6B3F" : Theme.muted
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                            }
                            RowLayout {
                                Layout.fillWidth: true
                                Text {
                                    Layout.fillWidth: true
                                    text: "执行过程"
                                    color: Theme.ink
                                    font.pixelSize: 13
                                    font.weight: Font.DemiBold
                                }
                                PaperButton {
                                    compact: true
                                    quiet: true
                                    visible: chatWindow.companion.agentEvents.length > 0
                                    enabled: !chatWindow.companion.agentBusy
                                    text: "清空记录"
                                    onClicked: chatWindow.companion.clearAgentEvents()
                                }
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: chatWindow.companion.agentEvents.length === 0
                                text: "任务开始后，这里会显示命令、文件修改、思考步骤、工具调用和退出状态。"
                                color: Theme.muted
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                            }
                            ListView {
                                id: agentTimeline
                                objectName: "agentLogView"
                                Layout.fillWidth: true
                                Layout.preferredHeight: 220
                                visible: chatWindow.companion.agentEvents.length > 0
                                clip: true
                                spacing: 7
                                model: chatWindow.companion.agentEvents
                                ScrollBar.vertical: ScrollBar {}
                                onContentHeightChanged: {
                                    if (atYEnd)
                                        Qt.callLater(positionViewAtEnd)
                                }
                                onCountChanged: Qt.callLater(positionViewAtEnd)

                                delegate: Rectangle {
                                    id: eventRow
                                    required property var modelData
                                    width: agentTimeline.width
                                    height: eventColumn.implicitHeight + 18
                                    radius: 8
                                    color: "#F8F4EB"
                                    border.color: "#EAE2D4"

                                    ColumnLayout {
                                        id: eventColumn
                                        anchors.fill: parent
                                        anchors.margins: 9
                                        spacing: 4
                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 7
                                            Text {
                                                Layout.fillWidth: true
                                                text: eventRow.modelData.title || eventRow.modelData.type
                                                color: Theme.ink
                                                font.pixelSize: 12
                                                font.weight: Font.DemiBold
                                                elide: Text.ElideRight
                                            }
                                            Text {
                                                text: chatWindow.statusLabel(eventRow.modelData.status)
                                                color: chatWindow.statusColor(eventRow.modelData.status)
                                                font.pixelSize: 11
                                            }
                                            Text {
                                                text: eventRow.modelData.time || ""
                                                color: Theme.muted
                                                font.pixelSize: 10
                                            }
                                        }
                                        TextEdit {
                                            Layout.fillWidth: true
                                            visible: String(eventRow.modelData.command || "").length > 0
                                            text: String(eventRow.modelData.command || "")
                                            textFormat: TextEdit.PlainText
                                            readOnly: true
                                            selectByMouse: true
                                            wrapMode: TextEdit.Wrap
                                            color: "#4E5C76"
                                            font.family: "Consolas"
                                            font.pixelSize: 11
                                            Layout.preferredHeight: Math.max(16, contentHeight)
                                        }
                                        TextEdit {
                                            Layout.fillWidth: true
                                            visible: String(eventRow.modelData.detail || "").length > 0
                                            text: chatWindow.visibleDetail(eventRow.modelData.detail)
                                            textFormat: TextEdit.PlainText
                                            readOnly: true
                                            selectByMouse: true
                                            wrapMode: TextEdit.Wrap
                                            color: Theme.muted
                                            font.pixelSize: 11
                                            Layout.preferredHeight: Math.max(16, contentHeight)
                                        }
                                        Text {
                                            visible: eventRow.modelData.exitCode !== undefined
                                                && eventRow.modelData.exitCode >= 0
                                            text: "退出码 " + eventRow.modelData.exitCode
                                            color: eventRow.modelData.exitCode === 0
                                                ? "#56745E" : Theme.error
                                            font.pixelSize: 10
                                        }
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 0
                        radius: 12
                        color: Theme.white
                        border.color: Theme.edge
                        Component {
                            id: memoryColumn
                            ColumnLayout {
                                x: 14
                                y: 14
                                width: parent.width - 28
                                spacing: 8
                            RowLayout {
                                Layout.fillWidth: true
                                Text {
                                    Layout.fillWidth: true
                                    text: "长期记忆"
                                    color: Theme.ink
                                    font.pixelSize: 17
                                    font.weight: Font.DemiBold
                                }
                                PaperButton {
                                    compact: true
                                    quiet: true
                                    visible: chatWindow.companion.memories.length > 0
                                    text: "全部清空"
                                    onClicked: chatWindow.companion.clearMemories()
                                }
                            }
                            Text {
                                Layout.fillWidth: true
                                text: "模型只会在相关对话中参考这些偏好；密钥、密码和令牌不会保存。"
                                color: Theme.muted
                                font.pixelSize: 11
                                wrapMode: Text.Wrap
                            }
                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8
                                PaperField {
                                    id: memoryInput
                                    objectName: "memoryInput"
                                    Layout.fillWidth: true
                                    placeholderText: "手动添加一条偏好"
                                    maximumLength: 220
                                    onAccepted: chatWindow.submitMemory()
                                }
                                PaperButton {
                                    text: "添加"
                                    enabled: memoryInput.text.trim().length > 0
                                    onClicked: chatWindow.submitMemory()
                                }
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: chatWindow.companion.memories.length === 0
                                text: "还没有长期记忆。也可以在聊天里说“记住……”自动添加。"
                                color: Theme.muted
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                            }
                            Repeater {
                                model: chatWindow.companion.memories
                                delegate: Rectangle {
                                    id: memoryRow
                                    required property int index
                                    required property var modelData
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: memoryRowLayout.implicitHeight + 14
                                    radius: 7
                                    color: "#F8F4EB"
                                    border.color: "#EAE2D4"

                                    RowLayout {
                                        id: memoryRowLayout
                                        anchors.fill: parent
                                        anchors.margins: 7
                                        spacing: 8
                                        Text {
                                            Layout.fillWidth: true
                                            text: String(memoryRow.modelData)
                                            color: Theme.ink
                                            font.pixelSize: 12
                                            wrapMode: Text.Wrap
                                        }
                                        PaperButton {
                                            compact: true
                                            quiet: true
                                            text: "删除"
                                            onClicked: chatWindow.companion.removeMemory(memoryRow.index)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    }

                    Rectangle {
                        width: parent.width
                        height: 0
                        radius: 12
                        color: Theme.white
                        border.color: Theme.edge
                        Component {
                            id: voiceColumn
                            ColumnLayout {
                                x: 14
                                y: 14
                                width: parent.width - 28
                                spacing: 8
                            Text {
                                text: "语音与朗读"
                                color: Theme.ink
                                font.pixelSize: 17
                                font.weight: Font.DemiBold
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: chatWindow.companion.voiceStatus.length > 0
                                text: chatWindow.companion.voiceStatus
                                color: chatWindow.companion.voiceRuntimeReady ? Theme.muted : "#8D6B3F"
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                            }
                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 10
                                Text {
                                    text: "朗读音量"
                                    color: Theme.muted
                                    font.pixelSize: 12
                                }
                                Slider {
                                    id: voiceVolumeSlider
                                    Layout.fillWidth: true
                                    from: 0
                                    to: 100
                                    stepSize: 5
                                    value: chatWindow.companion.voiceVolume
                                    onMoved: chatWindow.companion.voiceVolume = Math.round(value)
                                }
                                Text {
                                    text: Math.round(voiceVolumeSlider.value) + "%"
                                    color: Theme.muted
                                    font.pixelSize: 11
                                    horizontalAlignment: Text.AlignRight
                                    Layout.preferredWidth: 36
                                }
                            }
                            GridLayout {
                                Layout.fillWidth: true
                                columns: 2
                                columnSpacing: 8
                                rowSpacing: 8
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: chatWindow.companion.officialVoiceBuildBusy
                                        ? "整理原声…"
                                        : chatWindow.companion.officialVoiceReady
                                            ? "重建原声索引" : "接入游戏原声"
                                    enabled: !chatWindow.companion.officialVoiceBuildBusy
                                    onClicked: chatWindow.companion.chooseOfficialVoiceLibrary()
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: chatWindow.companion.voiceBuildBusy ? "构建中…"
                                        : chatWindow.companion.voiceRuntimeReady ? "重建语音环境"
                                            : "构建语音环境"
                                    enabled: !chatWindow.companion.voiceBuildBusy
                                    onClicked: chatWindow.companion.buildVoiceRuntime()
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: chatWindow.companion.autoSpeak
                                        ? "自动朗读 · 已开启" : "自动朗读 · 已关闭"
                                    enabled: chatWindow.companion.voiceRuntimeReady
                                    onClicked: chatWindow.companion.autoSpeak
                                        = !chatWindow.companion.autoSpeak
                                }
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: chatWindow.companion.officialVoiceReady
                                text: "游戏原声已接入 · "
                                    + chatWindow.companion.officialVoiceClipCount + " 条台词"
                                color: "#56745E"
                                font.pixelSize: 11
                            }
                        }
                    }
                    }

                    Rectangle {
                        width: parent.width
                        height: 0
                        radius: 12
                        color: Theme.white
                        border.color: Theme.edge
                        Component {
                            id: trainingColumn
                            ColumnLayout {
                                x: 14
                                y: 14
                                width: parent.width - 28
                                spacing: 8
                            Text {
                                text: "音色训练"
                                color: Theme.ink
                                font.pixelSize: 17
                                font.weight: Font.DemiBold
                            }
                            Text {
                                Layout.fillWidth: true
                                text: "先准备 WAV 数据集，再交给本机 GPT-SoVITS。训练数据只留在当前电脑。"
                                color: Theme.muted
                                font.pixelSize: 11
                                wrapMode: Text.Wrap
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: chatWindow.companion.voiceTrainerStatus.length > 0
                                text: chatWindow.companion.voiceTrainerStatus
                                color: chatWindow.companion.voiceTrainerBusy ? "#8D6B3F" : Theme.muted
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                            }
                            GridLayout {
                                Layout.fillWidth: true
                                columns: 2
                                columnSpacing: 8
                                rowSpacing: 8
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: "准备音色训练"
                                    enabled: !chatWindow.companion.busy
                                        && chatWindow.companion.officialVoiceReady
                                    onClicked: chatWindow.companion.prepareCharacterVoiceTraining()
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: chatWindow.companion.voiceTrainerBusy
                                        ? "正在配置训练环境…" : "打开 GPT-SoVITS 训练器"
                                    enabled: !chatWindow.companion.voiceTrainerBusy
                                        && chatWindow.companion.officialVoiceReady
                                    onClicked: chatWindow.companion.launchVoiceTrainer()
                                }
                            }
                        }
                    }
                    }

                    Rectangle {
                        width: parent.width
                        height: 0
                        radius: 12
                        color: Theme.white
                        border.color: Theme.edge
                        Component {
                            id: sessionColumn
                            ColumnLayout {
                                x: 14
                                y: 14
                                width: parent.width - 28
                                spacing: 8
                            Text {
                                text: "会话数据"
                                color: Theme.ink
                                font.pixelSize: 17
                                font.weight: Font.DemiBold
                            }
                            Text {
                                Layout.fillWidth: true
                                text: chatWindow.companion.chat.length
                                    + " 条本机记录 · 仅保存在当前 Windows 用户设置中"
                                color: Theme.muted
                                font.pixelSize: 12
                            }
                            GridLayout {
                                Layout.fillWidth: true
                                columns: 2
                                columnSpacing: 8
                                rowSpacing: 8
                                PaperButton {
                                    Layout.fillWidth: true
                                    objectName: "exportChatButton"
                                    text: "导出对话记录"
                                    enabled: chatWindow.companion.chat.length > 0
                                    onClicked: chatWindow.companion.exportChat()
                                }
                                PaperButton {
                                    Layout.fillWidth: true
                                    text: "清空对话"
                                    enabled: !chatWindow.companion.busy
                                    onClicked: chatWindow.companion.clearChat()
                                }
                            }
                        }
                    }
                    }

                    Item {
                        width: 1
                        height: 4
                    }
                }
                    }
                }
            }

            ColumnLayout {
                spacing: 8

                Text {
                    Layout.fillWidth: true
                    Layout.leftMargin: 18
                    Layout.rightMargin: 18
                    Layout.topMargin: 14
                    text: "最近一次请求的完整上下文"
                    color: Theme.ink
                    font.pixelSize: 16
                    font.weight: Font.DemiBold
                }
                Text {
                    Layout.fillWidth: true
                    Layout.leftMargin: 18
                    Layout.rightMargin: 18
                    text: chatWindow.companion.contextTokenEstimate + " tokens 左右 · "
                        + chatWindow.companion.requestContext.length + " 条消息"
                    color: Theme.muted
                    font.pixelSize: 12
                }
                ListView {
                    id: contextList
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 14
                    spacing: 8
                    clip: true
                    model: chatWindow.companion.requestContext
                    ScrollBar.vertical: ScrollBar {}

                    delegate: Rectangle {
                        id: contextCard
                        required property var modelData
                        width: contextList.width
                        height: contextContent.implicitHeight + 44
                        radius: 9
                        color: modelData.role === "system" ? "#F0EADF" : Theme.white
                        border.color: Theme.edge

                        ColumnLayout {
                            id: contextContent
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 5
                            Text {
                                text: contextCard.modelData.role === "system" ? "系统设定"
                                    : contextCard.modelData.role === "assistant" ? chatWindow.companion.characterName
                                    : "用户"
                                color: Theme.muted
                                font.pixelSize: 11
                                font.weight: Font.DemiBold
                            }
                            TextEdit {
                                Layout.fillWidth: true
                                text: contextCard.modelData.content
                                textFormat: TextEdit.PlainText
                                readOnly: true
                                selectByMouse: true
                                wrapMode: TextEdit.Wrap
                                color: Theme.ink
                                font.pixelSize: 12
                                Layout.preferredHeight: Math.max(20, contentHeight)
                            }
                        }
                    }
                }
            }

            ColumnLayout {
                spacing: 12

                Text {
                    Layout.leftMargin: 18
                    Layout.rightMargin: 18
                    Layout.topMargin: 14
                    text: "模型用量"
                    color: Theme.ink
                    font.pixelSize: 16
                    font.weight: Font.DemiBold
                }

                GridLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 16
                    Layout.rightMargin: 16
                    columns: 2
                    rowSpacing: 9
                    columnSpacing: 9

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
                        radius: 10
                        color: Theme.white
                        border.color: Theme.edge
                        Column {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 3
                            Text { text: "最近请求 · 输入"; color: Theme.muted; font.pixelSize: 11 }
                            Text { text: chatWindow.companion.inputTokens.toLocaleString(); color: Theme.ink; font.pixelSize: 21; font.weight: Font.DemiBold }
                        }
                    }
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
                        radius: 10
                        color: Theme.white
                        border.color: Theme.edge
                        Column {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 3
                            Text { text: "最近请求 · 输出"; color: Theme.muted; font.pixelSize: 11 }
                            Text { text: chatWindow.companion.outputTokens.toLocaleString(); color: Theme.ink; font.pixelSize: 21; font.weight: Font.DemiBold }
                        }
                    }
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
                        radius: 10
                        color: "#F3E5C8"
                        border.color: "#E2D0AA"
                        Column {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 3
                            Text { text: "本角色累计 · 输入"; color: Theme.muted; font.pixelSize: 11 }
                            Text { text: chatWindow.companion.totalInputTokens.toLocaleString(); color: Theme.ink; font.pixelSize: 21; font.weight: Font.DemiBold }
                        }
                    }
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
                        radius: 10
                        color: "#F3E5C8"
                        border.color: "#E2D0AA"
                        Column {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 3
                            Text { text: "本角色累计 · 输出"; color: Theme.muted; font.pixelSize: 11 }
                            Text { text: chatWindow.companion.totalOutputTokens.toLocaleString(); color: Theme.ink; font.pixelSize: 21; font.weight: Font.DemiBold }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.leftMargin: 16
                    Layout.rightMargin: 16
                    Layout.preferredHeight: 78
                    radius: 10
                    color: Theme.white
                    border.color: Theme.edge
                    Column {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 4
                        Text {
                            text: "上下文估算  " + chatWindow.companion.contextTokenEstimate
                                + " tokens · " + chatWindow.companion.requestContext.length + " 条消息"
                            color: Theme.ink
                            font.pixelSize: 13
                            font.weight: Font.DemiBold
                        }
                        Text {
                            text: chatWindow.companion.usageEstimated
                                ? "当前请求未返回 token 统计，最近请求按文本长度估算。"
                                : "最近请求用量来自模型接口返回的统计。"
                            color: Theme.muted
                            wrapMode: Text.Wrap
                            font.pixelSize: 11
                        }
                    }
                }

                Item { Layout.fillHeight: true }
            }
            LearningPage {
                companion: chatWindow.companion
            }
        }
        }
    }

    Connections {
        target: chatWindow.companion
        function onAgentChanged() {
            if (chatWindow.companion.agentBusy && chatWindow.currentPage !== 4) {
                chatWindow.currentPage = 0
                chatWindow.agentPanelExpanded = true
            }
        }
        function onTranscriptionReady(text) {
            chatWindow.currentPage = 0
            composer.text = composer.text.trim().length > 0
                ? composer.text.trim() + " " + text : text
            composer.forceActiveFocus()
        }
    }
}
