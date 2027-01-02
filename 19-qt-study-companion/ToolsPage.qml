pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls

Flickable {
    id: root

    required property StudyCompanion companion
    readonly property var automaticBackup: companion.automaticBackup
    property string backupStatus: ""
    required property string section
    property string attachmentSuffix: ""
    signal clearChatRequested(Item trigger)
    signal taskSubmitted()
    property string confirmationTitle: ""
    property string preferenceNotice: ""
    property var confirmedAction
    property int trainerSovitsBatch: 1
    property int trainerSovitsEpochs: 2
    property int trainerLoraRank: 16
    property int trainerSaveEvery: 1
    property int trainerGptBatch: 1
    property int trainerGptEpochs: 6
    property int trainerGptSaveEvery: 1
    property bool trainerGradCheckpoint: true
    property bool trainerLowVram: false

    function boundedNumber(text, fallback, minimum, maximum) {
        const parsed = parseInt(String(text))
        return isNaN(parsed) ? fallback : Math.max(minimum, Math.min(maximum, parsed))
    }

    function applyTrainingProfile(index) {
        if (index === 1) {
            trainerSovitsBatch = 1
            trainerSovitsEpochs = 1
            trainerLoraRank = 16
            trainerSaveEvery = 1
            trainerGptBatch = 1
            trainerGptEpochs = 5
            trainerGptSaveEvery = 1
            trainerGradCheckpoint = true
            trainerLowVram = true
        } else {
            trainerSovitsBatch = 1
            trainerSovitsEpochs = 2
            trainerLoraRank = 16
            trainerSaveEvery = 1
            trainerGptBatch = 1
            trainerGptEpochs = 6
            trainerGptSaveEvery = 1
            trainerGradCheckpoint = true
            trainerLowVram = false
        }
    }

    function confirm(title, trigger, action) {
        confirmationTitle = title
        confirmedAction = action
        confirmation.returnFocus = trigger
        confirmation.open()
    }

    PaperDialog {
        id: confirmation
        title: root.confirmationTitle
        destructive: true
        onAccepted: if (root.confirmedAction) root.confirmedAction()
        onClosed: root.confirmedAction = null
    }

    PaperDialog {
        id: editPreference
        property string character: ""
        property int index: -1
        property string previous: ""
        title: qsTr("编辑角色对话偏好")
        acceptLabel: qsTr("保存")
        implicitHeight: 205
        contentItem: PaperField {
            id: rolePreferenceInput
            maximumLength: 220
            Accessible.name: qsTr("角色对话偏好")
        }
        onAccepted: {
            const replacement = rolePreferenceInput.text.trim()
            root.preferenceNotice = replacement && root.companion.updateRolePreference(character, index, previous, replacement)
                ? "" : qsTr("未保存。请检查偏好是否为空、重复、包含凭据或已经变更。")
        }
    }

    objectName: "toolsPage"
    contentWidth: width
    contentHeight: content.implicitHeight + 24
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    ScrollBar.vertical: PaperScrollBar { policy: ScrollBar.AsNeeded }

    function statusLabel(status) {
        if (status === "completed")
            return "完成"
        if (status === "failed")
            return "失败"
        if (status === "in_progress")
            return "进行中"
        return status || "记录"
    }

    function statusStyle(status) {
        if (status === "completed")
            return "done"
        if (status === "failed")
            return "error"
        return status === "in_progress" ? "busy" : "neutral"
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
        spacing: Theme.space12

        Rectangle {
            width: content.width
            height: agentCard.implicitHeight + 28
            visible: root.section === "agent"
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: agentCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Text {
                    text: "本机 Agent 工作台"
                    color: Theme.ink
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                }

                Text {
                    width: parent.width
                    text: "工作目录：" + (root.companion.agentWorkspace || "未找到项目目录")
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Text {
                    width: parent.width
                    visible: false
                    text: "聊天数据库：" + (root.companion.chatDatabasePath || "未启用")
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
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
                    font.pixelSize: Theme.metaSize
                    font.weight: Font.DemiBold
                }

                PaperChoice {
                    id: agentSandboxSelector
                    objectName: "agentSandboxSelector"
                    accessibleLabel: "执行权限"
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
                    font.pixelSize: Theme.metaSize
                    font.weight: Font.DemiBold
                }

                Rectangle {
                    width: parent.width
                    height: 92
                    radius: Theme.radiusSmall
                    color: agentTaskInput.enabled ? Theme.white : Theme.disabled
                    border.width: agentTaskInput.activeFocus ? 2 : 1
                    border.color: agentTaskInput.activeFocus ? Theme.focus : Theme.controlEdge
                    clip: true

                    TextArea {
                        id: agentTaskInput
                        objectName: "agentTaskInput"
                        anchors.fill: parent
                        Accessible.name: "输入本机 Agent 任务"
                        padding: Theme.space12
                        font.pixelSize: Theme.bodySize
                        placeholderTextColor: Theme.weak
                        background: null
                        color: Theme.ink
                        placeholderText: "例如：检查最近改动并运行测试；或只读分析项目结构"
                        wrapMode: TextEdit.Wrap
                        textFormat: TextEdit.PlainText
                        selectByMouse: true
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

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
                    spacing: Theme.space8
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
                        id: clearSessionButton
                        text: "清除会话"
                        onClicked: root.confirm("清除 Agent 会话关联？", clearSessionButton,
                                                function() { root.companion.clearAgentSession() })
                    }
                }

                PaperNotice {
                    width: parent.width
                    visible: root.companion.agentStatus.length > 0
                    text: root.companion.agentStatus
                    stateName: root.companion.agentBusy ? "busy" : "neutral"
                }

                Column {
                    width: parent.width
                    spacing: Theme.space8
                    visible: root.companion.agentApproval.length > 0

                    PaperNotice {
                        width: parent.width
                        text: root.companion.agentApproval
                        stateName: "pending"
                    }
                    Row {
                        width: parent.width
                        spacing: Theme.space8
                        PaperButton {
                            width: (parent.width - parent.spacing) / 2
                            text: "拒绝"
                            onClicked: root.companion.decideAgentApproval(false)
                        }
                        PaperButton {
                            width: (parent.width - parent.spacing) / 2
                            text: "批准本次"
                            onClicked: root.companion.decideAgentApproval(true)
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: Theme.edge
                }

                Row {
                    width: parent.width
                    height: Math.max(eventHeading.implicitHeight, clearLogButton.height)
                    spacing: Theme.space8

                    Text {
                        id: eventHeading
                        width: parent.width - clearLogButton.width - parent.spacing
                        text: "执行过程"
                        color: Theme.ink
                        font.pixelSize: Theme.bodySize
                        font.weight: Font.DemiBold
                    }

                    PaperButton {
                        id: clearLogButton
                        compact: true
                        quiet: true
                        visible: root.companion.agentEvents.length > 0
                        enabled: !root.companion.agentBusy
                        text: "清空记录"
                        onClicked: root.confirm("清空当前执行记录？", clearLogButton,
                                                function() { root.companion.clearAgentEvents() })
                    }
                }

                Text {
                    width: parent.width
                    visible: root.companion.agentEvents.length === 0
                    text: "任务开始后，这里会显示命令、文件修改、思考步骤、工具调用和退出状态。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Column {
                    id: agentEventsColumn
                    objectName: "agentLogView"
                    width: parent.width
                    spacing: Theme.space8
                    visible: root.companion.agentEvents.length > 0

                    Repeater {
                        model: root.companion.agentEvents

                        delegate: Rectangle {
                            id: eventRow
                            required property var modelData
                            property bool detailExpanded: false

                            width: agentEventsColumn.width
                            height: eventContent.implicitHeight + 2 * Theme.space12
                            radius: Theme.radiusSmall
                            color: Theme.paper
                            border.color: Theme.edge

                            Column {
                                id: eventContent
                                x: Theme.space12
                                y: Theme.space12
                                width: parent.width - 2 * Theme.space12
                                spacing: Theme.space4

                                Row {
                                    width: parent.width
                                    spacing: Theme.space8

                                    Text {
                                        width: Math.max(
                                            40,
                                            parent.width - eventStatus.width
                                                - eventTime.width - 14)
                                        text: eventRow.modelData.title
                                            || eventRow.modelData.type
                                        color: Theme.ink
                                        font.pixelSize: Theme.metaSize
                                        font.weight: Font.DemiBold
                                        elide: Text.ElideRight
                                    }

                                    StatusLabel {
                                        id: eventStatus
                                        anchors.verticalCenter: parent.verticalCenter
                                        text: root.statusLabel(eventRow.modelData.status)
                                        stateName: root.statusStyle(eventRow.modelData.status)
                                    }

                                    Text {
                                        id: eventTime
                                        anchors.verticalCenter: parent.verticalCenter
                                        text: eventRow.modelData.time || ""
                                        color: Theme.muted
                                        font.pixelSize: Theme.metaSize
                                    }
                                }

                                TextEdit {
                                    width: parent.width
                                    visible: String(eventRow.modelData.command || "").length > 0
                                    text: String(eventRow.modelData.command || "")
                                    textFormat: TextEdit.PlainText
                                    wrapMode: TextEdit.Wrap
                                    readOnly: true
                                    selectByMouse: true
                                    color: Theme.ink
                                    font.family: "Consolas"
                                    font.pixelSize: Theme.metaSize
                                }

                                TextEdit {
                                    width: parent.width
                                    visible: String(eventRow.modelData.detail || "").length > 0
                                    text: eventRow.detailExpanded
                                        ? String(eventRow.modelData.detail || "")
                                        : root.visibleDetail(eventRow.modelData.detail)
                                    textFormat: TextEdit.PlainText
                                    wrapMode: TextEdit.Wrap
                                    readOnly: true
                                    selectByMouse: true
                                    color: Theme.muted
                                    font.pixelSize: Theme.metaSize
                                }

                                PaperButton {
                                    compact: true
                                    quiet: true
                                    visible: String(eventRow.modelData.detail || "").length > 1800
                                    text: eventRow.detailExpanded ? "收起日志" : "展开完整日志"
                                    leadingGlyph: eventRow.detailExpanded ? "down" : "right"
                                    onClicked: eventRow.detailExpanded = !eventRow.detailExpanded
                                }

                                Text {
                                    visible: eventRow.modelData.exitCode !== undefined
                                        && eventRow.modelData.exitCode >= 0
                                    text: "退出码 " + eventRow.modelData.exitCode
                                    color: eventRow.modelData.exitCode === 0
                                        ? Theme.success : Theme.error
                                    font.pixelSize: Theme.metaSize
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
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: memoryCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Row {
                    width: parent.width
                    height: Math.max(memoryHeading.implicitHeight, clearMemoryButton.height)
                    spacing: Theme.space8

                    Text {
                        id: memoryHeading
                        width: parent.width - clearMemoryButton.width - parent.spacing
                        text: qsTr("%1的对话偏好").arg(root.companion.characterName)
                        color: Theme.ink
                        font.pixelSize: Theme.sectionSize
                        font.weight: Font.DemiBold
                    }

                    PaperButton {
                        id: clearMemoryButton
                        compact: true
                        quiet: true
                        visible: root.companion.memories.length > 0
                        text: "全部清空"
                        onClicked: {
                            const character = root.companion.characterId
                            root.confirm(qsTr("清空当前角色的对话偏好？"), clearMemoryButton, function() {
                                if (root.companion.characterId === character)
                                    root.companion.clearMemories()
                            })
                        }
                    }
                }

                Text {
                    width: parent.width
                    text: "模型只会在相关对话中参考这些偏好；密钥、密码和令牌不会保存。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    height: 38
                    spacing: Theme.space8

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

                PaperNotice {
                    width: parent.width
                    visible: root.preferenceNotice.length > 0
                    text: root.preferenceNotice
                    stateName: "error"
                }

                Text {
                    width: parent.width
                    visible: root.companion.memories.length === 0
                    text: "还没有长期记忆。也可以在聊天里说“记住……”自动添加。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Column {
                    id: memoriesColumn
                    width: parent.width
                    spacing: Theme.space8
                    visible: root.companion.memories.length > 0

                    Repeater {
                        model: root.companion.memories

                        delegate: Rectangle {
                            id: memoryRow
                            required property int index
                            required property var modelData

                            width: memoriesColumn.width
                            height: Math.max(memoryText.implicitHeight + 18, preferenceActions.height + 8)
                            radius: Theme.radiusSmall
                            color: Theme.paper
                            border.color: Theme.edge

                            Text {
                                id: memoryText
                                x: 9
                                y: 9
                                width: Math.max(0, parent.width - preferenceActions.width - 26)
                                text: String(memoryRow.modelData)
                                textFormat: Text.PlainText
                                color: Theme.ink
                                font.pixelSize: Theme.metaSize
                                wrapMode: Text.Wrap
                            }

                            Row {
                                id: preferenceActions
                                anchors.right: parent.right
                                anchors.rightMargin: 8
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: Theme.space4
                                PaperButton {
                                    id: editPreferenceButton
                                    text: qsTr("编辑")
                                    compact: true
                                    quiet: true
                                    onClicked: {
                                        editPreference.character = root.companion.characterId
                                        editPreference.index = memoryRow.index
                                        editPreference.previous = String(memoryRow.modelData)
                                        editPreference.returnFocus = editPreferenceButton
                                        rolePreferenceInput.text = editPreference.previous
                                        editPreference.open()
                                    }
                                }
                                PaperButton {
                                    id: removePreference
                                    text: qsTr("删除")
                                    compact: true
                                    quiet: true
                                    onClicked: {
                                        const character = root.companion.characterId
                                        const index = memoryRow.index
                                        const previous = String(memoryRow.modelData)
                                        root.confirm(qsTr("删除这条角色对话偏好？"), removePreference, function() {
                                            root.preferenceNotice = root.companion.updateRolePreference(character, index, previous, "")
                                                ? "" : qsTr("这条偏好已变更，请刷新后重试。")
                                        })
                                    }
                                }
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
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: voiceCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Text {
                    text: "语音与朗读"
                    color: Theme.ink
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                }

                PaperNotice {
                    width: parent.width
                    visible: root.companion.voiceStatus.length > 0
                    text: root.companion.voiceStatus
                    stateName: root.companion.voiceBuildBusy || root.companion.officialVoiceBuildBusy
                        || root.companion.voiceListening || root.companion.voiceSpeaking ? "busy"
                        : root.companion.voiceRuntimeReady ? root.companion.voiceStatusState : "pending"
                }

                PaperButton {
                    width: parent.width
                    visible: root.companion.voiceCanRetry
                    text: qsTr("重试上次语音操作")
                    onClicked: root.companion.retryVoice()
                }

                Row {
                    width: parent.width
                    height: 34
                    spacing: Theme.space8

                    Text {
                        width: 58
                        anchors.verticalCenter: parent.verticalCenter
                        text: "朗读音量"
                        color: Theme.muted
                        font.pixelSize: Theme.metaSize
                    }

                    Slider {
                        id: voiceVolumeSlider
                        Accessible.name: "朗读音量"
                        focusPolicy: Qt.StrongFocus
                        width: parent.width - 58 - volumeLabel.width - 20
                        anchors.verticalCenter: parent.verticalCenter
                        from: 0
                        to: 100
                        stepSize: 5
                        value: root.companion.voiceVolume
                        onMoved: root.companion.voiceVolume = Math.round(value)
                        background: Rectangle {
                            x: voiceVolumeSlider.leftPadding
                            y: (voiceVolumeSlider.height - height) / 2
                            width: voiceVolumeSlider.availableWidth
                            height: 4
                            radius: 2
                            color: Theme.controlEdge
                            Rectangle {
                                width: parent.width * voiceVolumeSlider.position
                                height: parent.height
                                radius: parent.radius
                                color: Theme.ink
                            }
                        }
                        handle: Rectangle {
                            x: voiceVolumeSlider.leftPadding + voiceVolumeSlider.visualPosition
                                * (voiceVolumeSlider.availableWidth - width)
                            y: (voiceVolumeSlider.height - height) / 2
                            implicitWidth: 14
                            implicitHeight: 14
                            radius: width / 2
                            color: voiceVolumeSlider.pressed ? Theme.focus : Theme.ink
                            border.width: voiceVolumeSlider.visualFocus ? 2 : 1
                            border.color: Theme.white
                            Rectangle {
                                anchors.fill: parent
                                anchors.margins: -3
                                visible: voiceVolumeSlider.visualFocus
                                radius: width / 2
                                color: "transparent"
                                border.width: 2
                                border.color: Theme.focus
                            }
                        }
                    }

                    Text {
                        id: volumeLabel
                        width: 38
                        anchors.verticalCenter: parent.verticalCenter
                        text: Math.round(voiceVolumeSlider.value) + "%"
                        color: Theme.muted
                        font.pixelSize: Theme.metaSize
                        horizontalAlignment: Text.AlignRight
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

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
                        enabled: !root.companion.voiceBuildBusy && !root.companion.voiceBusy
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
                    color: Theme.success
                    font.pixelSize: Theme.metaSize
                }
            }
        }

        Rectangle {
            width: content.width
            height: zeroShotCard.implicitHeight + 28
            visible: root.section === "voice"
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: zeroShotCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Text {
                    text: "零样本角色音色"
                    color: Theme.ink
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                }

                Text {
                    width: parent.width
                    text: "先从游戏原声准备一段 3–10 秒参考音频。GPT-SoVITS 用它合成新句子，不需要先训练模型；原话仍然直接播放游戏原声，服务不可用时回退到系统语音。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Text {
                    width: parent.width
                    text: "4 GB 显存优先使用这条路线。只有相似度仍不满意时，再考虑下面的 LoRA 微调。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Text {
                    width: parent.width
                    text: root.companion.zeroShotVoiceReady
                        ? "当前已配置零样本参考音频。"
                        : root.companion.voiceModelReady
                            ? "当前已有自定义音色配置，可继续使用或明确替换为零样本参考。"
                            : "尚未配置合成音色；游戏原声和系统语音仍可使用。"
                    color: root.companion.voiceModelReady ? Theme.success : Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                PaperNotice {
                    width: parent.width
                    visible: root.companion.zeroShotVoiceBusy
                        || root.companion.zeroShotVoiceStatus.length > 0
                    text: root.companion.zeroShotVoiceStatus
                    stateName: root.companion.zeroShotVoiceState
                }

                PaperButton {
                    id: prepareZeroShotButton
                    width: parent.width
                    text: root.companion.zeroShotVoiceBusy
                        ? "正在准备零样本参考…"
                        : root.companion.voiceModelReady
                            ? "重新选择零样本参考"
                            : "准备零样本音色"
                    enabled: !root.companion.zeroShotVoiceBusy
                        && root.companion.officialVoiceReady
                        && root.companion.voiceRuntimeReady
                        && !root.companion.officialVoiceBuildBusy
                    onClicked: {
                        if (root.companion.voiceModelReady)
                            root.confirm("备份并替换当前音色配置？", prepareZeroShotButton,
                                         function() { root.companion.replaceZeroShotVoice() })
                        else
                            root.companion.prepareZeroShotVoice()
                    }
                }

                PaperNotice {
                    width: parent.width
                    visible: root.companion.voiceSetupService
                        && (root.companion.voiceTrainerBusy
                            || root.companion.voiceTrainerStatus.length > 0
                            || root.companion.voiceTrainerFailed)
                    text: root.companion.voiceTrainerStatus
                    stateName: root.companion.voiceTrainerFailed ? "error"
                        : root.companion.voiceTrainerBusy ? "busy"
                            : root.companion.voiceTrainerStatus.length > 0 ? "done" : "neutral"
                }

                ProgressBar {
                    width: parent.width
                    visible: root.companion.voiceSetupService && root.companion.voiceTrainerBusy
                    from: 0
                    to: 100
                    value: root.companion.voiceTrainerProgress
                    Accessible.name: qsTr("GPT-SoVITS 零样本服务准备进度")
                }

                PaperNotice {
                    width: parent.width
                    visible: root.companion.voiceSetupService
                        && root.companion.voiceTrainerHardware.length > 0
                    text: root.companion.voiceTrainerHardware
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: root.companion.voiceTrainerBusy
                                && root.companion.voiceSetupService
                                && !root.companion.voiceServiceStopping
                            ? "正在启动服务…"
                            : root.companion.voiceTrainerFailed
                                && root.companion.voiceSetupService
                                && !root.companion.voiceServiceStopping
                                ? qsTr("重试启动服务")
                                : "启动零样本语音服务"
                        enabled: !root.companion.voiceTrainerBusy
                        onClicked: root.companion.startZeroShotService()
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: root.companion.voiceServiceStopping
                            ? "正在停止并释放显存…"
                            : "停止零样本语音服务"
                        enabled: !root.companion.voiceTrainerBusy
                        onClicked: root.companion.stopZeroShotService()
                    }
                }

                Text {
                    width: parent.width
                    text: "首次启动会安装约 6.8 GB 的 GPT-SoVITS 运行包并启动本机 127.0.0.1:9880 服务。训练时应用会自动停止该服务释放显存，训练结束后可一键切换训练权重并重启服务。安装内容只保存在当前电脑。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }
            }
        }

        Rectangle {
            width: content.width
            height: trainingCard.implicitHeight + 28
            visible: root.section === "voice"
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: trainingCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Text {
                    text: "GPT-SoVITS v3 训练工作室"
                    color: Theme.ink
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                }

                Text {
                    width: parent.width
                    text: "这里直接完成整套训练流程：准备 WAV → 训练集格式化（1A 文本、1B HuBERT、1C 语义 Token）→ SoVITS v3 LoRA → GPT → 切换权重试听。版本固定为 v3，实验名自动使用 StudyCompanion_角色ID，无需打开浏览器或手动修改配置文件。开始 GPU 步骤前会自动停止 9880 语音服务并释放显存，训练用过的检查点会自动复用。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Text {
                    width: parent.width
                    text: "4 GB 显存方案与备用路径"
                    color: Theme.ink
                    font.pixelSize: Theme.bodySize
                    font.weight: Font.DemiBold
                }

                PaperChoice {
                    id: trainingProfile
                    width: parent.width
                    model: ["4 GB 低显存（推荐）", "备用：极低显存兼容（关闭多进程预取，更慢）"]
                    currentIndex: root.trainerLowVram ? 1 : 0
                    accessibleLabel: qsTr("训练显存方案")
                    onActivated: root.applyTrainingProfile(index)
                }

                Text {
                    width: parent.width
                    text: root.trainerLowVram
                        ? "备用模式：batch=1、梯度检查点、关闭 DataLoader 多进程预取和 GPT 并行加载，进一步降低内存峰值；训练速度会更慢。核显的 2 GB 显存不能与 NVIDIA 的 4 GB 合并，训练只使用 NVIDIA CUDA 显卡；可让核显负责桌面显示和视频解码。若仍提示显存不足，请关闭其他占用独显的程序。"
                        : "推荐模式：batch=1、LoRA 秩 16、开启梯度检查点；每次只运行一个训练步骤，并在开始前释放零样本服务约 1 GB 显存。核显的 2 GB 显存不能与 NVIDIA 的 4 GB 合并，训练使用 NVIDIA CUDA 显卡，核显可继续负责显示与视频解码。"
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                PaperCheck {
                    width: parent.width
                    text: root.trainerGradCheckpoint
                        ? "梯度检查点 · 已开启（低显存必须）"
                        : "梯度检查点 · 已关闭"
                    checked: root.trainerGradCheckpoint
                    onClicked: root.trainerGradCheckpoint = checked
                }

                PaperNotice {
                    width: parent.width
                    visible: !root.companion.voiceSetupService
                        && root.companion.voiceTrainerStatus.length > 0
                    text: root.companion.voiceTrainerStatus
                    stateName: root.companion.voiceTrainerFailed ? "error"
                        : root.companion.voiceTrainerBusy ? "busy" : "done"
                }

                ProgressBar {
                    width: parent.width
                    visible: !root.companion.voiceSetupService && root.companion.voiceTrainerBusy
                    from: 0
                    to: 100
                    value: root.companion.voiceTrainerProgress
                    Accessible.name: qsTr("GPT-SoVITS 训练进度")
                }

                PaperNotice {
                    width: parent.width
                    visible: !root.companion.voiceSetupService
                        && root.companion.voiceTrainerHardware.length > 0
                    text: root.companion.voiceTrainerHardware
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "1. 准备 WAV 数据"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.startVoiceTraining(
                            "prepare", root.trainerSovitsBatch, root.trainerSovitsEpochs,
                            root.trainerLoraRank, root.trainerSaveEvery, root.trainerGptBatch,
                            root.trainerGptEpochs, root.trainerGptSaveEvery,
                            root.trainerGradCheckpoint, root.trainerLowVram)
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "2. 生成训练集（1A/1B/1C）"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.startVoiceTraining(
                            "format", root.trainerSovitsBatch, root.trainerSovitsEpochs,
                            root.trainerLoraRank, root.trainerSaveEvery, root.trainerGptBatch,
                            root.trainerGptEpochs, root.trainerGptSaveEvery,
                            root.trainerGradCheckpoint, root.trainerLowVram)
                    }
                }

                Grid {
                    width: parent.width
                    columns: 2
                    columnSpacing: Theme.space12
                    rowSpacing: Theme.space8

                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "SoVITS batch"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperNumber {
                            width: parent.width
                            from: 1; to: 8
                            value: root.trainerSovitsBatch
                            accessibleLabel: qsTr("SoVITS batch size")
                            onValueModified: root.trainerSovitsBatch = value
                        }
                    }
                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "SoVITS 训练轮数（4 GB 建议 1–2）"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperNumber {
                            width: parent.width
                            from: 1; to: 50
                            value: root.trainerSovitsEpochs
                            accessibleLabel: qsTr("SoVITS 训练轮数")
                            onValueModified: root.trainerSovitsEpochs = value
                        }
                    }
                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "LoRA 秩（4 GB 建议 16）"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperChoice {
                            width: parent.width
                            model: ["16", "32", "64", "128"]
                            currentIndex: [16, 32, 64, 128].indexOf(root.trainerLoraRank)
                            accessibleLabel: qsTr("LoRA 秩")
                            onActivated: root.trainerLoraRank = [16, 32, 64, 128][index]
                        }
                    }
                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "保存频率（每 N 轮保存权重）"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperNumber {
                            width: parent.width
                            from: 1; to: 50
                            value: root.trainerSaveEvery
                            accessibleLabel: qsTr("SoVITS 权重保存频率")
                            onValueModified: root.trainerSaveEvery = value
                        }
                    }
                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "GPT batch"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperNumber {
                            width: parent.width
                            from: 1; to: 8
                            value: root.trainerGptBatch
                            accessibleLabel: qsTr("GPT batch size")
                            onValueModified: root.trainerGptBatch = value
                        }
                    }
                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "GPT 训练轮数（4 GB 建议 5–8）"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperNumber {
                            width: parent.width
                            from: 1; to: 50
                            value: root.trainerGptEpochs
                            accessibleLabel: qsTr("GPT 训练轮数")
                            onValueModified: root.trainerGptEpochs = value
                        }
                    }
                    Column {
                        width: (trainingCard.width - Theme.space12) / 2
                        spacing: 4
                        Text { text: "GPT 保存频率"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperNumber {
                            width: parent.width
                            from: 1; to: 50
                            value: root.trainerGptSaveEvery
                            accessibleLabel: qsTr("GPT 权重保存频率")
                            onValueModified: root.trainerGptSaveEvery = value
                        }
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        primary: true
                        text: "3. 开始 SoVITS v3 LoRA 训练"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.startVoiceTraining(
                            "sovits", root.trainerSovitsBatch, root.trainerSovitsEpochs,
                            root.trainerLoraRank, root.trainerSaveEvery, root.trainerGptBatch,
                            root.trainerGptEpochs, root.trainerGptSaveEvery,
                            root.trainerGradCheckpoint, root.trainerLowVram)
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        primary: true
                        text: "4. 开始 GPT 训练"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.startVoiceTraining(
                            "gpt", root.trainerSovitsBatch, root.trainerSovitsEpochs,
                            root.trainerLoraRank, root.trainerSaveEvery, root.trainerGptBatch,
                            root.trainerGptEpochs, root.trainerGptSaveEvery,
                            root.trainerGradCheckpoint, root.trainerLowVram)
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

                    PaperButton {
                        width: parent.width - cancelTraining.width - parent.spacing
                        height: parent.height
                        text: "一键全流程（使用当前显存方案：准备 → 格式化 → SoVITS → GPT）"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.officialVoiceReady
                        onClicked: root.companion.startVoiceTraining(
                            "all", root.trainerSovitsBatch, root.trainerSovitsEpochs,
                            root.trainerLoraRank, root.trainerSaveEvery, root.trainerGptBatch,
                            root.trainerGptEpochs, root.trainerGptSaveEvery,
                            root.trainerGradCheckpoint, root.trainerLowVram)
                    }

                    PaperButton {
                        id: cancelTraining
                        width: 118
                        height: parent.height
                        text: "取消并保留检查点"
                        visible: root.companion.voiceTrainerBusy
                            && (root.companion.voiceTrainerMode === "prepare"
                                || root.companion.voiceTrainerMode === "format"
                                || root.companion.voiceTrainerMode === "sovits"
                                || root.companion.voiceTrainerMode === "gpt"
                                || root.companion.voiceTrainerMode === "all"
                                || root.companion.voiceTrainerMode === "training")
                        enabled: visible
                        onClicked: root.companion.cancelVoiceTraining()
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 150
                    visible: root.companion.voiceTrainerLog.length > 0
                    radius: Theme.radiusSmall
                    color: Theme.hover
                    border.color: Theme.edge

                    ScrollView {
                        anchors.fill: parent
                        anchors.margins: 8
                        clip: true
                        ScrollBar.vertical: PaperScrollBar {}
                        TextArea {
                            readOnly: true
                            selectByMouse: true
                            text: root.companion.voiceTrainerLog
                            textFormat: TextEdit.PlainText
                            wrapMode: TextEdit.Wrap
                            color: Theme.ink
                            font.pixelSize: Theme.metaSize
                            font.family: "Cascadia Mono, Consolas, monospace"
                            background: null
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: Theme.edge
                }

                Text {
                    text: "训练权重与试听"
                    color: Theme.ink
                    font.pixelSize: Theme.bodySize
                    font.weight: Font.DemiBold
                }

                Text {
                    width: parent.width
                    text: root.companion.voiceActiveWeights
                    textFormat: Text.PlainText
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    spacing: Theme.space8
                    height: Math.max(gptWeightColumn.height, sovitsWeightColumn.height)

                    Column {
                        id: gptWeightColumn
                        width: (parent.width - parent.spacing) / 2
                        spacing: 4
                        Text { text: "GPT 权重（GPT_weights_v3）"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperChoice {
                            id: gptWeightChoice
                            width: parent.width
                            model: root.companion.voiceGptWeights
                            currentIndex: count > 0 ? 0 : -1
                            accessibleLabel: qsTr("选择 GPT 训练权重")
                        }
                    }

                    Column {
                        id: sovitsWeightColumn
                        width: (parent.width - parent.spacing) / 2
                        spacing: 4
                        Text { text: "SoVITS 权重（SoVITS_weights_v3）"; color: Theme.muted; font.pixelSize: Theme.metaSize }
                        PaperChoice {
                            id: sovitsWeightChoice
                            width: parent.width
                            model: root.companion.voiceSovitsWeights
                            currentIndex: count > 0 ? 0 : -1
                            accessibleLabel: qsTr("选择 SoVITS 训练权重")
                        }
                    }
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        primary: true
                        text: "应用所选权重并重启服务"
                        enabled: !root.companion.voiceTrainerBusy
                            && gptWeightChoice.count > 0 && sovitsWeightChoice.count > 0
                        onClicked: root.companion.applyVoiceWeights(
                            gptWeightChoice.currentText, sovitsWeightChoice.currentText)
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "切回零样本底模"
                        enabled: !root.companion.voiceTrainerBusy
                        onClicked: root.companion.restoreZeroShotService()
                    }
                }

                Row {
                    width: parent.width
                    spacing: Theme.space8

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        text: "刷新权重列表"
                        enabled: !root.companion.voiceTrainerBusy
                        onClicked: root.companion.reloadVoiceWeights()
                    }

                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        text: root.companion.voiceSpeaking ? "正在试听…" : "试听当前音色"
                        enabled: !root.companion.voiceTrainerBusy
                            && root.companion.voiceRuntimeReady
                            && !root.companion.voiceSpeaking
                        onClicked: root.companion.speakText(
                            "你好，我是" + root.companion.characterName + "。这是当前角色音色的试听。")
                    }
                }
            }
        }

        Rectangle {
            width: content.width
            height: backupCard.implicitHeight + 28
            visible: root.section === "data"
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: backupCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Text {
                    text: "备份与迁移"
                    color: Theme.ink
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8
                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "导出整机迁移备份"
                        enabled: !root.companion.busy
                        onClicked: root.companion.exportDataBundle()
                    }
                    PaperButton {
                        id: restoreBundleButton
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: "恢复迁移备份"
                        enabled: !root.companion.busy
                        onClicked: root.companion.restoreDataBundle()
                    }
                }

                PaperNotice {
                    width: parent.width
                    text: root.companion.dataMigrationStatus
                    visible: text.length > 0
                }

                PaperNotice {
                    width: parent.width
                    text: qsTr("迁移范围包含聊天、知识库、个人素材和可移植设置。API 凭据与历史备份需单独保存。")
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8
                    visible: !!root.automaticBackup.encryptedAvailable
                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: qsTr("导出加密备份")
                        enabled: !root.companion.busy
                        onClicked: backupPasswordDialog.present("export")
                    }
                    PaperButton {
                        width: (parent.width - parent.spacing) / 2
                        height: parent.height
                        text: qsTr("打开加密备份")
                        enabled: !root.companion.busy
                        onClicked: backupPasswordDialog.present("restore")
                    }
                }

                Column {
                    width: parent.width
                    visible: !!root.automaticBackup.available
                    spacing: Theme.space8
                    Label {
                        text: qsTr("定时加密备份")
                        font.pixelSize: Theme.bodySize
                        font.weight: Font.DemiBold
                        color: Theme.ink
                        Accessible.role: Accessible.Heading
                    }

                    PaperNotice {
                        width: parent.width
                        text: qsTr("桌宠运行且空闲时按本机时间备份。自动备份密码保存在当前 Windows 帐户。")
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.space8
                        PaperCheck {
                            id: backupEnabled
                            text: qsTr("启用每日备份")
                            checked: !!root.automaticBackup.enabled
                        }
                        PaperField {
                            id: backupTime
                            width: 72
                            text: root.automaticBackup.time || "21:00"
                            placeholderText: qsTr("时:分")
                            maximumLength: 5
                            Accessible.name: qsTr("每日备份时间，24 小时制")
                        }
                        PaperField {
                            id: backupKeep
                            width: 55
                            text: String(root.automaticBackup.keep || 7)
                            maximumLength: 2
                            validator: IntValidator { bottom: 1; top: 30 }
                            Accessible.name: qsTr("保留的自动备份份数")
                        }
                        Label { text: qsTr("份"); anchors.verticalCenter: parent.verticalCenter }
                        PaperButton {
                            text: qsTr("保存策略")
                            enabled: !root.companion.busy
                            onClicked: root.backupStatus = root.companion.setAutomaticBackup(backupEnabled.checked,
                                backupTime.text, Number(backupKeep.text)) ? qsTr("自动备份策略已保存。") : qsTr("请填写有效时间和 1 至 30 份的保留数量。")
                        }
                    }

                    PaperChoice {
                        id: backupVersion
                        width: parent.width
                        visible: count > 0
                        model: root.automaticBackup.files || []
                        accessibleLabel: qsTr("选择已保存的自动备份")
                    }
                    Flow {
                        width: parent.width
                        spacing: Theme.space8
                        PaperButton {
                            text: qsTr("立即加密备份")
                            enabled: !root.companion.busy
                            onClicked: root.companion.runAutomaticBackup()
                        }
                        PaperButton {
                            text: qsTr("恢复演练")
                            enabled: !root.companion.busy && backupVersion.currentIndex >= 0
                            onClicked: root.companion.openAutomaticBackup(backupVersion.currentText, true)
                        }
                        PaperButton {
                            text: qsTr("恢复所选备份")
                            enabled: !root.companion.busy && backupVersion.currentIndex >= 0
                            onClicked: root.companion.openAutomaticBackup(backupVersion.currentText, false)
                        }
                    }
                    Label {
                        width: parent.width
                        visible: backupVersion.count > 0
                        wrapMode: Text.WrapAnywhere
                        textFormat: Text.PlainText
                        color: Theme.muted
                        text: root.automaticBackup.folder || ""
                    }
                }

                PaperNotice {
                    width: parent.width
                    visible: root.companion.dataRestorePreview.length > 0
                    text: root.companion.dataRestorePreview
                }
                Row {
                    visible: root.companion.dataRestorePreview.length > 0
                    spacing: Theme.space8
                    PaperButton {
                        text: "确认恢复"
                        primary: true
                        enabled: !root.companion.busy && !root.companion.importingAvatar
                            && !root.companion.voiceBusy && !root.companion.voiceBuildBusy
                            && !root.companion.officialVoiceBuildBusy && !root.companion.voiceTrainerBusy
                            && !root.companion.zeroShotVoiceBusy
                        onClicked: root.companion.confirmDataRestore()
                    }
                    PaperButton {
                        text: "取消恢复"
                        onClicked: root.companion.discardDataRestorePreview()
                    }
                }
                PaperButton {
                    text: "退出桌宠以完成恢复"
                    visible: root.companion.dataRestorePending
                    onClicked: root.companion.quitForDataRestore()
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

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
                    spacing: Theme.space8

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
                        id: restoreChatButton
                        enabled: !root.companion.busy
                        onClicked: root.confirm("恢复备份将替换当前聊天记录。继续？", restoreChatButton,
                                                function() { root.backupStatus = root.companion.restoreChatDatabase() })
                    }
                }

                PaperButton {
                    width: parent.width
                    height: 36
                    text: "迁移旧版个人素材"
                    enabled: !root.companion.busy && !root.companion.importingAvatar
                        && !root.companion.voiceTrainerBusy && !root.companion.officialVoiceBuildBusy
                        && !root.companion.zeroShotVoiceBusy
                    onClicked: root.backupStatus = root.companion.migratePersonalAssets()
                }

                PaperNotice {
                    width: parent.width
                    text: root.backupStatus
                    visible: text.length > 0
                }

                PaperDialog {
                    id: backupPasswordDialog
                    property string operation: ""
                    title: operation === "export" ? qsTr("设置迁移备份密码") : qsTr("输入迁移备份密码")
                    acceptLabel: operation === "export" ? qsTr("选择保存位置") : qsTr("选择备份文件")
                    function present(action) {
                        operation = action
                        backupPassword.clear()
                        backupRehearsal.checked = false
                        open()
                    }
                    contentItem: Column {
                        spacing: Theme.space8
                        PaperNotice {
                            width: parent.width
                            visible: backupPasswordDialog.operation === "export"
                            text: qsTr("使用至少 16 个字符。迁移到另一台电脑时需要这个密码。")
                        }
                        PaperField {
                            id: backupPassword
                            width: parent.width
                            maximumLength: 128
                            echoMode: TextInput.Password
                            Accessible.name: qsTr("加密备份密码")
                        }
                        PaperCheck {
                            id: backupRehearsal
                            visible: backupPasswordDialog.operation === "restore"
                            text: qsTr("在隔离目录演练恢复")
                        }
                    }
                    onAccepted: {
                        const password = backupPassword.text
                        backupPassword.clear()
                        if (operation === "export")
                            root.companion.exportEncryptedDataBundle(password)
                        else
                            root.companion.openEncryptedDataBundle(password, backupRehearsal.checked)
                    }
                    onRejected: backupPassword.clear()
                }
            }
        }

        Rectangle {
            width: content.width
            height: sessionCard.implicitHeight + 28
            visible: root.section === "data"
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge

            Column {
                id: sessionCard
                x: 14
                y: 14
                width: parent.width - 28
                spacing: Theme.space8

                Text {
                    text: "会话数据"
                    color: Theme.ink
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                }

                Text {
                    width: parent.width
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    textFormat: Text.PlainText
                    wrapMode: Text.Wrap
                    text: root.companion.chatDatabasePath || "聊天数据库未启用"
                }

                Text {
                    width: parent.width
                    text: root.companion.chat.length + " 条当前角色记录"
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                    wrapMode: Text.Wrap
                }

                Row {
                    width: parent.width
                    height: 36
                    spacing: Theme.space8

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
                        id: clearDataButton
                        enabled: !root.companion.busy
                        onClicked: root.clearChatRequested(clearDataButton)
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
