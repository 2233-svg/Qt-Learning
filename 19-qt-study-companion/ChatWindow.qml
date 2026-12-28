pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: chatWindow
    required property StudyCompanion companion
    signal settingsRequested()
    signal focusRequested()

    objectName: "chatWindow"
    title: companion.avatarName + " · 对话"
    width: 620
    height: 700
    minimumWidth: 470
    minimumHeight: 540
    color: Theme.paper

    function present() {
        show()
        raise()
        requestActivate()
        composer.forceActiveFocus()
    }

    function send() {
        if (!companion.configured) {
            settingsRequested()
            return
        }
        if (companion.sendMessage(composer.text))
            composer.clear()
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 82
            color: Theme.ink

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 20
                anchors.rightMargin: 16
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
                    spacing: 3
                    Text {
                        Layout.fillWidth: true
                        text: chatWindow.companion.avatarName
                        color: "#FFFAED"
                        font.pixelSize: 19
                        font.weight: Font.DemiBold
                        elide: Text.ElideRight
                    }
                    Text {
                        Layout.fillWidth: true
                        text: chatWindow.companion.configured
                            ? chatWindow.companion.model : "模型待配置"
                        elide: Text.ElideRight
                        color: "#F2CB87"
                        font.pixelSize: 12
                    }
                }
                PaperButton { text: "专注"; onClicked: chatWindow.focusRequested() }
                PaperButton {
                    objectName: "modelSettingsButton"
                    text: "设置"
                    onClicked: chatWindow.settingsRequested()
                }
            }
        }

        TabBar {
            id: pages
            Layout.fillWidth: true
            Layout.preferredHeight: 42
            background: Rectangle { color: "#E9E1D3" }
            TabButton { text: "对话记录" }
            TabButton { text: "上下文" }
            TabButton { text: "Token 用量" }
        }

        StackLayout {
            id: pageStack
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: pages.currentIndex

            ColumnLayout {
                spacing: 0

                ListView {
                    id: transcript
                    objectName: "transcript"
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 16
                    spacing: 10
                    clip: true
                    boundsBehavior: Flickable.StopAtBounds
                    model: chatWindow.companion.chat
                    ScrollBar.vertical: ScrollBar {}
                    onContentHeightChanged: Qt.callLater(positionViewAtEnd)
                    onCountChanged: Qt.callLater(positionViewAtEnd)

                    delegate: Item {
                        id: row
                        required property var modelData
                        readonly property bool own: modelData.kind === "user"
                        readonly property bool note: modelData.kind === "note"
                        width: transcript.width
                        height: bubble.height

                        Rectangle {
                            id: bubble
                            x: row.note ? (row.width - width) / 2
                                : row.own ? row.width - width - 4 : 0
                            width: row.note ? Math.min(row.width - 20, body.implicitWidth + 20)
                                : Math.max(110, Math.min(row.width * 0.88, row.width - 12))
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

                                TextEdit {
                                    id: body
                                    Layout.fillWidth: true
                                    text: row.modelData.text
                                    textFormat: TextEdit.PlainText
                                    readOnly: true
                                    selectByMouse: true
                                    wrapMode: TextEdit.Wrap
                                    color: row.note ? Theme.muted : Theme.ink
                                    font.pixelSize: row.note ? 12 : 14
                                    Layout.preferredHeight: Math.max(20, contentHeight)
                                }

                                RowLayout {
                                    Layout.fillWidth: true
                                    visible: !row.own && !row.note
                                    Text {
                                        Layout.fillWidth: true
                                        text: row.modelData.time || ""
                                        color: Theme.muted
                                        font.pixelSize: 10
                                        elide: Text.ElideRight
                                    }
                                    PaperButton {
                                        text: "朗读"
                                        onClicked: chatWindow.companion.speakText(row.modelData.text)
                                    }
                                }
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 16
                    Layout.rightMargin: 16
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

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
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

                    Text {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.voiceStatus.length > 0
                        text: chatWindow.companion.voiceStatus
                        color: chatWindow.companion.voiceRuntimeReady ? Theme.muted : "#8D6B3F"
                        font.pixelSize: 11
                        elide: Text.ElideRight
                    }

                    Text {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.voiceTrainerStatus.length > 0
                        text: chatWindow.companion.voiceTrainerStatus
                        color: chatWindow.companion.voiceTrainerBusy ? "#8D6B3F" : Theme.muted
                        font.pixelSize: 11
                        elide: Text.ElideRight
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        Text {
                            text: "朗读音量"
                            color: Theme.muted
                            font.pixelSize: 11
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
                            Layout.preferredWidth: 34
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.agentStatus.length > 0
                        text: chatWindow.companion.agentStatus
                        color: chatWindow.companion.agentBusy ? "#8D6B3F" : Theme.muted
                        font.pixelSize: 11
                        wrapMode: Text.Wrap
                    }

                    Text {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.officialVoiceReady
                        text: "游戏原声已接入 · " + chatWindow.companion.officialVoiceClipCount + " 条台词"
                        color: "#56745E"
                        font.pixelSize: 11
                        elide: Text.ElideRight
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 6
                        PaperButton {
                            text: chatWindow.companion.officialVoiceBuildBusy
                                ? "整理原声…"
                                : chatWindow.companion.officialVoiceReady ? "重建原声索引" : "接入游戏原声"
                            enabled: !chatWindow.companion.officialVoiceBuildBusy
                            onClicked: chatWindow.companion.chooseOfficialVoiceLibrary()
                        }
                        PaperButton {
                            text: chatWindow.companion.voiceBuildBusy ? "构建中…"
                                : chatWindow.companion.voiceRuntimeReady
                                  ? (chatWindow.companion.voiceListening ? "停止听写"
                                    : chatWindow.companion.voiceSpeaking ? "停止朗读" : "听写")
                                  : "构建语音"
                            enabled: !chatWindow.companion.voiceBuildBusy
                            onClicked: {
                                if (!chatWindow.companion.voiceRuntimeReady)
                                    chatWindow.companion.buildVoiceRuntime()
                                else if (chatWindow.companion.voiceListening)
                                    chatWindow.companion.stopVoiceInput()
                                else if (chatWindow.companion.voiceSpeaking)
                                    chatWindow.companion.stopVoice()
                                else
                                    chatWindow.companion.startVoiceInput()
                            }
                        }
                        PaperButton {
                            text: chatWindow.companion.autoSpeak ? "自动朗读 ✓" : "自动朗读"
                            enabled: chatWindow.companion.voiceRuntimeReady
                            onClicked: chatWindow.companion.autoSpeak = !chatWindow.companion.autoSpeak
                        }
                        PaperButton {
                            text: "清空"
                            enabled: !chatWindow.companion.busy
                            onClicked: chatWindow.companion.clearChat()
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
                            enabled: chatWindow.companion.busy || composer.text.trim().length > 0
                            onClicked: {
                                if (chatWindow.companion.busy)
                                    chatWindow.companion.cancelReply()
                                else
                                    chatWindow.send()
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 7
                        PaperButton {
                            text: "重试"
                            visible: chatWindow.companion.canRetry
                            enabled: !chatWindow.companion.busy
                            onClicked: chatWindow.companion.retry()
                        }
                        PaperButton {
                            text: "复盘"
                            visible: chatWindow.companion.reviewPending
                            enabled: chatWindow.companion.configured && !chatWindow.companion.busy
                            onClicked: chatWindow.companion.requestReview()
                        }
                        PaperButton {
                            text: "项目维护"
                            enabled: !chatWindow.companion.busy && composer.text.trim().length > 0
                            onClicked: {
                                if (chatWindow.companion.maintainProject(composer.text))
                                    composer.clear()
                            }
                        }
                        Item { Layout.fillWidth: true }
                        Text {
                            text: chatWindow.companion.chat.length + " 条本机记录"
                            color: Theme.muted
                            font.pixelSize: 11
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 6
                        PaperButton {
                            text: "准备音色训练"
                            enabled: !chatWindow.companion.busy && chatWindow.companion.officialVoiceReady
                            onClicked: chatWindow.companion.prepareCharacterVoiceTraining()
                        }
                        PaperButton {
                            text: chatWindow.companion.voiceTrainerBusy
                                ? "正在配置训练环境…" : "打开 GPT-SoVITS 训练器"
                            enabled: !chatWindow.companion.voiceTrainerBusy
                                && chatWindow.companion.officialVoiceReady
                            onClicked: chatWindow.companion.launchVoiceTrainer()
                        }
                        Item { Layout.fillWidth: true }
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
                            text: "上下文估算  " + chatWindow.companion.contextTokenEstimate + " tokens · "
                                + chatWindow.companion.requestContext.length + " 条消息"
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

                RowLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 16
                    Layout.rightMargin: 16
                    Layout.bottomMargin: 14
                    PaperButton {
                        text: "导出对话记录"
                        enabled: chatWindow.companion.chat.length > 0
                        onClicked: chatWindow.companion.exportChat()
                    }
                    Item { Layout.fillWidth: true }
                    Text {
                        text: "记录仅保存在本机设置中"
                        color: Theme.muted
                        font.pixelSize: 11
                    }
                }
            }
        }
    }

    Connections {
        target: chatWindow.companion
        function onTranscriptionReady(text) {
            pages.currentIndex = 0
            composer.text = composer.text.trim().length > 0
                ? composer.text.trim() + " " + text : text
            composer.forceActiveFocus()
        }
    }
}
