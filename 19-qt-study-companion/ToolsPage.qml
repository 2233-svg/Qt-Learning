pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls

Flickable {
    id: root

    required property StudyCompanion companion
    property string backupStatus: ""
    required property string section
    property string attachmentSuffix: ""
    signal clearChatRequested()
    signal taskSubmitted()
    property string confirmationTitle: ""
    property var confirmedAction

    function confirm(title, action) {
        confirmationTitle = title
        confirmedAction = action
        confirmation.open()
    }

    Dialog {
        id: confirmation
        anchors.centerIn: Overlay.overlay
        modal: true
        title: root.confirmationTitle
        standardButtons: Dialog.Ok | Dialog.Cancel
        onAccepted: if (root.confirmedAction) root.confirmedAction()
        onClosed: root.confirmedAction = null
    }

    objectName: "toolsPage"
    contentWidth: width
    contentHeight: content.implicitHeight + 24
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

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

    function submitAgent(resume) {
        const task = agentTaskInput.text.trim()
        const request = task + root.attachmentSuffix
        if (task.length === 0 || root.companion.busy)
            return
        const started = resume
            ? root.companion.resumeProjectTask(request)
            : root.companion.maintainProject(request)
        if (started) {
            agentTaskInput.clear()
            root.taskSubmitted()
        }
    }

    function submitMemory() {
        if (root.companion.addMemory(memoryInput.text))
            memoryInput.clear()
    }

    Column {
        id: content
        x: 12
        y: 12
        width: root.width - 24
        spacing: 12

        Rectangle {
            width: content.width
            height: agentCard.implicitHeight + 28
            visible: root.section === "agent"
            radius: 12
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: agentCard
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
                    width: parent.width
                    text: "工作目录：" + (root.companion.agentWorkspace || "未找到项目目录")
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 11
                    wrapMode: Text.Wrap
                }

                Text {
                    width: parent.width
                    visible: false
                    text: "聊天数据库：" + (root.companion.chatDatabasePath || "未启用")
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 11
                    wrapMode: Text.Wrap
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: Theme.edge
                }

                Text {
                    text: "执行权限"
                    color: Theme.ink
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                }

                ComboBox {
                    id: agentSandboxSelector
                    objectName: "agentSandboxSelector"
                    width: parent.width
                    height: 38
                    enabled: !root.companion.agentBusy
                    model: ["只读分析（不修改文件）", "工作区可写（可修改并验证）"]
                    currentIndex: root.companion.agentSandboxMode === "read-only" ? 0 : 1
                    onActivated: function(index) {
                        root.companion.agentSandboxMode = index === 0
                            ? "read-only" : "workspace-write"
                    }
                }

                Text {
                    text: "任务说明"
                    color: Theme.ink
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                }

                Rectangle {
                    width: parent.width
                    height: 92
                    radius: 8
                    color: Theme.paper
                    border.color: agentTaskInput.activeFocus ? "#A77B35" : Theme.edge
                    clip: true

                    TextArea {
                        id: agentTaskInput
                        objectName: "agentTaskInput"
                        anchors.fill: parent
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

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        primary: true
                        text: "开始新任务"
                        enabled: !root.companion.busy
                            && agentTaskInput.text.trim().length > 0
                        onClicked: root.submitAgent(false)
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "继续上次会话"
                        enabled: !root.companion.busy
                            && root.companion.canResumeAgent
                            && agentTaskInput.text.trim().length > 0
                        onClicked: root.submitAgent(true)
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8
                    visible: root.companion.agentBusy || root.companion.canResumeAgent

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        visible: root.companion.agentBusy
                        text: "取消任务"
                        onClicked: root.companion.cancelAgentTask()
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        compact: true
                        quiet: true
                        visible: root.companion.canResumeAgent
                        enabled: !root.companion.agentBusy
                        text: "清除会话"
                        onClicked: root.confirm("清除 Agent 会话关联？", function() { root.companion.clearAgentSession() })
                    }
                }

                Text {
                    width: parent.width
                    visible: root.companion.agentStatus.length > 0
                    text: root.companion.agentStatus
                    textFormat: Text.PlainText
                    color: root.companion.agentBusy ? "#8D6B3F" : Theme.muted
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: Theme.edge
                }

                Row {
                    width: parent.width
                    height: Math.max(eventHeading.implicitHeight, clearLogButton.height)
                    spacing: 8

                    Text {
                        id: eventHeading
                        width: parent.width - clearLogButton.width - parent.spacing
                        text: "执行过程"
                        color: Theme.ink
                        font.pixelSize: 13
                        font.weight: Font.DemiBold
                    }

                    PaperButton {
                        id: clearLogButton
                        compact: true
                        quiet: true
                        visible: root.companion.agentEvents.length > 0
                        enabled: !root.companion.agentBusy
                        text: "清空记录"
                        onClicked: root.confirm("清空当前执行记录？", function() { root.companion.clearAgentEvents() })
                    }
                }

                Text {
                    width: parent.width
                    visible: root.companion.agentEvents.length === 0
                    text: "任务开始后，这里会显示命令、文件修改、思考步骤、工具调用和退出状态。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }

                Column {
                    id: agentEventsColumn
                    objectName: "agentLogView"
                    width: parent.width
                    spacing: 7
                    visible: root.companion.agentEvents.length > 0

                    Repeater {
                        model: root.companion.agentEvents

                        delegate: Rectangle {
                            id: eventRow
                            required property var modelData
                            property bool detailExpanded: false

                            width: agentEventsColumn.width
                            height: eventContent.implicitHeight + 18
                            radius: 8
                            color: "#F8F4EB"
                            border.color: "#EAE2D4"

                            Column {
                                id: eventContent
                                x: 9
                                y: 9
                                width: parent.width - 18
                                spacing: 5

                                Row {
                                    width: parent.width
                                    spacing: 7

                                    Text {
                                        width: Math.max(
                                            40,
                                            parent.width - eventStatus.width
                                                - eventTime.width - 14)
                                        text: eventRow.modelData.title
                                            || eventRow.modelData.type
                                        color: Theme.ink
                                        font.pixelSize: 12
                                        font.weight: Font.DemiBold
                                        elide: Text.ElideRight
                                    }

                                    Text {
                                        id: eventStatus
                                        text: root.statusLabel(eventRow.modelData.status)
                                        color: root.statusColor(eventRow.modelData.status)
                                        font.pixelSize: 11
                                    }

                                    Text {
                                        id: eventTime
                                        text: eventRow.modelData.time || ""
                                        color: Theme.muted
                                        font.pixelSize: 10
                                    }
                                }

                                Text {
                                    width: parent.width
                                    visible: String(eventRow.modelData.command || "").length > 0
                                    text: String(eventRow.modelData.command || "")
                                    textFormat: Text.PlainText
                                    wrapMode: Text.Wrap
                                    color: "#4E5C76"
                                    font.family: "Consolas"
                                    font.pixelSize: 11
                                }

                                Text {
                                    width: parent.width
                                    visible: String(eventRow.modelData.detail || "").length > 0
                                    text: eventRow.detailExpanded
                                        ? String(eventRow.modelData.detail || "")
                                        : root.visibleDetail(eventRow.modelData.detail)
                                    textFormat: Text.PlainText
                                    wrapMode: Text.Wrap
                                    color: Theme.muted
                                    font.pixelSize: 11
                                }

                                PaperButton {
                                    compact: true
                                    quiet: true
                                    visible: String(eventRow.modelData.detail || "").length > 1800
                                    text: eventRow.detailExpanded ? "收起日志" : "展开完整日志"
                                    onClicked: eventRow.detailExpanded = !eventRow.detailExpanded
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
        }

        Rectangle {
            width: content.width
            height: memoryCard.implicitHeight + 28
            visible: root.section === "memory"
            radius: 12
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: memoryCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: 8

                Row {
                    width: parent.width
                    height: Math.max(memoryHeading.implicitHeight, clearMemoryButton.height)
                    spacing: 8

                    Text {
                        id: memoryHeading
                        width: parent.width - clearMemoryButton.width - parent.spacing
                        text: "角色对话偏好"
                        color: Theme.ink
                        font.pixelSize: 17
                        font.weight: Font.DemiBold
                    }

                    PaperButton {
                        id: clearMemoryButton
                        compact: true
                        quiet: true
                        visible: root.companion.memories.length > 0
                        text: "全部清空"
                        onClicked: root.confirm("清空当前角色的对话偏好？", function() { root.companion.clearMemories() })
                    }
                }

                Text {
                    width: parent.width
                    text: "模型只会在相关对话中参考这些偏好；密钥、密码和令牌不会保存。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 11
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    height: 38
                    spacing: 8

                    PaperField {
                        id: memoryInput
                        objectName: "memoryInput"
                        width: parent.width - addMemoryButton.width - parent.spacing
                        height: parent.height
                        placeholderText: "手动添加一条偏好"
                        maximumLength: 220
                        onAccepted: root.submitMemory()
                    }

                    PaperButton {
                        id: addMemoryButton
                        width: 64
                        height: parent.height
                        text: "添加"
                        enabled: memoryInput.text.trim().length > 0
                        onClicked: root.submitMemory()
                    }
                }

                Text {
                    width: parent.width
                    visible: root.companion.memories.length === 0
                    text: "还没有长期记忆。也可以在聊天里说“记住……”自动添加。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }

                Column {
                    id: memoriesColumn
                    width: parent.width
                    spacing: 6
                    visible: root.companion.memories.length > 0

                    Repeater {
                        model: root.companion.memories

                        delegate: Rectangle {
                            id: memoryRow
                            required property int index
                            required property var modelData

                            width: memoriesColumn.width
                            height: memoryText.implicitHeight + 18
                            radius: 7
                            color: "#F8F4EB"
                            border.color: "#EAE2D4"

                            Text {
                                id: memoryText
                                x: 9
                                y: 9
                                width: parent.width - removeMemoryButton.width - 26
                                text: String(memoryRow.modelData)
                                textFormat: Text.PlainText
                                color: Theme.ink
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                            }

                            PaperButton {
                                id: removeMemoryButton
                                width: 52
                                height: 28
                                anchors.right: parent.right
                                anchors.rightMargin: 8
                                anchors.verticalCenter: parent.verticalCenter
                                compact: true
                                quiet: true
                                text: "删除"
                                onClicked: root.companion.removeMemory(memoryRow.index)
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            width: content.width
            height: voiceCard.implicitHeight + 28
            visible: root.section === "voice"
            radius: 12
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: voiceCard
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
                    width: parent.width
                    visible: root.companion.voiceStatus.length > 0
                    text: root.companion.voiceStatus
                    textFormat: Text.PlainText
                    color: root.companion.voiceRuntimeReady ? Theme.muted : "#8D6B3F"
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    height: 34
                    spacing: 10

                    Text {
                        width: 58
                        anchors.verticalCenter: parent.verticalCenter
                        text: "朗读音量"
                        color: Theme.muted
                        font.pixelSize: 12
                    }

                    Slider {
                        id: voiceVolumeSlider
                        width: parent.width - 58 - volumeLabel.width - 20
                        anchors.verticalCenter: parent.verticalCenter
                        from: 0
                        to: 100
                        stepSize: 5
                        value: root.companion.voiceVolume
                        onMoved: root.companion.voiceVolume = Math.round(value)
                    }

                    Text {
                        id: volumeLabel
                        width: 38
                        anchors.verticalCenter: parent.verticalCenter
                        text: Math.round(voiceVolumeSlider.value) + "%"
                        color: Theme.muted
                        font.pixelSize: 11
                        horizontalAlignment: Text.AlignRight
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: root.companion.officialVoiceBuildBusy
                            ? "整理原声…"
                            : root.companion.officialVoiceReady
                                ? "重建原声索引" : "接入游戏原声"
                        enabled: !root.companion.officialVoiceBuildBusy
                        onClicked: root.companion.chooseOfficialVoiceLibrary()
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: root.companion.voiceBuildBusy ? "构建中…"
                            : root.companion.voiceRuntimeReady ? "重建语音环境"
                                : "构建语音环境"
                        enabled: !root.companion.voiceBuildBusy
                        onClicked: root.companion.buildVoiceRuntime()
                    }
                }

                PaperButton {
                    width: parent.width
                    text: root.companion.autoSpeak
                        ? "自动朗读 · 已开启" : "自动朗读 · 已关闭"
                    enabled: root.companion.voiceRuntimeReady
                    onClicked: root.companion.autoSpeak
                        = !root.companion.autoSpeak
                }

                Text {
                    width: parent.width
                    visible: root.companion.officialVoiceReady
                    text: "游戏原声已接入 · "
                        + root.companion.officialVoiceClipCount + " 条台词"
                    color: "#56745E"
                    font.pixelSize: 11
                }
            }
        }

        Rectangle {
            width: content.width
            height: trainingCard.implicitHeight + 28
            visible: root.section === "voice"
            radius: 12
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: trainingCard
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
                    width: parent.width
                    text: "先准备 WAV 数据集，再交给本机 GPT-SoVITS。训练数据只留在当前电脑。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 11
                    wrapMode: Text.Wrap
                }

                Text {
                    width: parent.width
                    visible: root.companion.voiceTrainerStatus.length > 0
                    text: root.companion.voiceTrainerStatus
                    textFormat: Text.PlainText
                    color: root.companion.voiceTrainerBusy ? "#8D6B3F" : Theme.muted
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "准备音色训练"
                        enabled: !root.companion.busy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.prepareCharacterVoiceTraining()
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: root.companion.voiceTrainerBusy
                            ? "正在配置训练环境…" : "打开 GPT-SoVITS 训练器"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.launchVoiceTrainer()
                    }
                }
            }
        }

        Rectangle {
            width: content.width
            height: backupCard.implicitHeight + 28
            visible: root.section === "data"
            radius: 12
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: backupCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: 8

                Text {
                    text: "备份与迁移"
                    color: Theme.ink
                    font.pixelSize: 17
                    font.weight: Font.DemiBold
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "导出设置"
                        onClicked: root.backupStatus = root.companion.exportSettingsBackup()
                    }
                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "导入设置"
                        enabled: !root.companion.busy
                        onClicked: root.backupStatus = root.companion.importSettingsBackup()
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "备份聊天数据库"
                        onClicked: root.backupStatus = root.companion.backupChatDatabase()
                    }
                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "恢复聊天数据库"
                        enabled: !root.companion.busy
                        onClicked: root.confirm("恢复备份将替换当前聊天记录。继续？", function() { root.backupStatus = root.companion.restoreChatDatabase() })
                    }
                }

                PaperButton {
                    width: parent.width
                    height: 36
                    text: "迁移旧版个人素材"
                    enabled: !root.companion.busy && !root.companion.importingAvatar
                        && !root.companion.voiceTrainerBusy && !root.companion.officialVoiceBuildBusy
                    onClicked: root.backupStatus = root.companion.migratePersonalAssets()
                }

                Text {
                    width: parent.width
                    text: root.backupStatus
                    visible: text.length > 0
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }
            }
        }

        Rectangle {
            width: content.width
            height: sessionCard.implicitHeight + 28
            visible: root.section === "data"
            radius: 12
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: sessionCard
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
                    width: parent.width
                    color: Theme.muted
                    font.pixelSize: 12
                    textFormat: Text.PlainText
                    wrapMode: Text.Wrap
                    text: root.companion.chatDatabasePath || "聊天数据库未启用"
                }

                Text {
                    width: parent.width
                    text: root.companion.chat.length + " 条当前角色记录"
                    color: Theme.muted
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: 8

                    PaperButton {
                        objectName: "exportChatButton"
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "导出对话记录"
                        enabled: root.companion.chat.length > 0
                        onClicked: root.companion.exportChat()
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "清空对话"
                        enabled: !root.companion.busy
                        onClicked: root.clearChatRequested()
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
