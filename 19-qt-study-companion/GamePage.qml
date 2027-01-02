pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    signal screenQuestionRequested(string prompt, int screenIndex)
    property var screens: []
    property int sessionSeconds: 0
    property string notice: ""
    property string noticeState: "neutral"
    readonly property bool restSuggested: sessionSeconds >= 3600
    readonly property var watchIntervals: [15, 30, 60, 120]
    readonly property var watchIntervalLabels: ["每 15 秒", "每 30 秒", "每 60 秒", "每 120 秒"]
    readonly property int watchIntervalIndex: Math.max(0, watchIntervals.indexOf(companion.gameWatchInterval))
    readonly property string watchStatusText: {
        switch (companion.gameWatchState) {
        case "listening":
            return "正在听你说话… 下一次看屏观察约 " + companion.gameWatchCountdown + " 秒后"
        case "thinking":
            return "正在看屏幕、思考怎么回应…"
        case "speaking":
            return "正在和你说话… 说完后会继续听你说"
        case "paused":
            return "已暂停：当前处于勿扰或专注状态，结束后会自动继续"
        case "waiting":
            return companion.gameWatchCountdown > 0
                ? "实时看屏中，下一次观察约 " + companion.gameWatchCountdown + " 秒后"
                : "实时看屏中，马上观察当前屏幕"
        default:
            return ""
        }
    }
    readonly property bool screenReady: companion.configured && !companion.chatBlocked && screens.length > 0
    readonly property var quickActions: [
        { label: "描述当前画面", prompt: "看看我现在屏幕上的游戏画面。先用两三句话说出你看到的画面和当前处境，再给出一个当下最有用的建议。只根据看得清的内容回答，看不清的地方直接说明，不要编造数值或名称。" },
        { label: "我卡住了，给提示", prompt: "我现在卡住了。看屏幕判断我处在哪一步、缺少什么或忽略了什么，给出分步提示。先给一个小提示，不要一次把答案全部说完；看不清就只问我一个最关键的澄清问题。" },
        { label: "下一步做什么", prompt: "看屏幕上的游戏画面，告诉我接下来一分钟最值得做的两到三件事，按优先级排列，并简短说明依据。看不清的信息不要猜测。" },
        { label: "读屏幕关键文字", prompt: "帮我读一下屏幕上与当前游戏有关的关键文字，例如目标、状态、提示、对话、数值或按钮，并逐条简要说明它们的含义。只转写你确实看清的内容。" },
        { label: "点评当前局势", prompt: "看看屏幕里的当前局势，评价一下我的资源、站位、配队或刚才的选择。说一个做得好的地方和一个可以立刻改进的地方，保持简短具体。" }
    ]

    function formatDuration(total) {
        const value = Math.max(0, Math.floor(total))
        const hours = Math.floor(value / 3600)
        const minutes = Math.floor((value % 3600) / 60)
        const seconds = value % 60
        const pad = number => number < 10 ? "0" + number : String(number)
        return pad(hours) + ":" + pad(minutes) + ":" + pad(seconds)
    }

    function syncScreens() {
        const list = Array.from(companion.visionScreens())
        screens = list
        const selected = companion.gameScreenIndex
        if (selected < 0 || selected >= list.length)
            companion.gameScreenIndex = 0
    }

    function ask(prompt) {
        const text = String(prompt || "").trim()
        if (!companion.configured) {
            notice = "请先在「工具与设置 → 模型」配置支持图片输入的模型。"
            noticeState = "error"
            return
        }
        if (!screenReady) {
            notice = companion.chatBlocked
                ? "当前还有回答或语音任务正在进行，请等它完成后再看屏幕。"
                : "没有检测到可截取的屏幕。"
            noticeState = "error"
            return
        }
        if (text.length === 0) {
            notice = "先写下你想问屏幕上的问题。"
            noticeState = "error"
            return
        }
        notice = ""
        noticeState = "neutral"
        screenQuestionRequested(text, companion.gameScreenIndex)
    }

    Component.onCompleted: syncScreens()
    onVisibleChanged: if (visible) syncScreens()
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}

    Connections {
        target: root.companion
        function onGameCompanionModeChanged() {
            if (!root.companion.gameCompanionMode)
                root.sessionSeconds = 0
        }
    }

    Timer {
        interval: 1000
        repeat: true
        running: root.companion.gameCompanionMode
        onTriggered: root.sessionSeconds += 1
    }

    ColumnLayout {
        x: 16
        y: 12
        width: Math.max(0, root.availableWidth - 32)
        spacing: Theme.space12

        Label {
            Layout.fillWidth: true
            text: "游戏陪玩"
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        Label {
            Layout.fillWidth: true
            text: "让角色在你玩游戏时陪聊、看画面和给提示。屏幕内容只会在你点击看屏按钮、在对话页开启自动看屏发送消息，或打开下方「实时看屏陪玩」后按设定间隔被截取。"
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }

        Rectangle {
            Layout.fillWidth: true
            radius: Theme.radiusCard
            color: Theme.white
            border.width: root.companion.gameRealtimeWatch ? 2 : 1
            border.color: root.companion.gameRealtimeWatch ? Theme.focus : Theme.edge
            implicitHeight: watchColumn.implicitHeight + 24
            ColumnLayout {
                id: watchColumn
                x: 12
                y: 12
                width: parent.width - 24
                spacing: Theme.space8

                Label {
                    Layout.fillWidth: true
                    text: "实时看屏陪玩"
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                    color: Theme.ink
                }
                Label {
                    Layout.fillWidth: true
                    text: "打开开关后，角色会按下面的间隔截取所选屏幕，交给当前大模型分析，再主动点评画面里的变化、给出提示或和你聊天。空闲时她会自动听你说话，把你说的话连同当前画面一起交给大模型思考，并朗读回答。关闭开关会同时停止定时看屏、听写和朗读。"
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                PaperCheck {
                    objectName: "gameRealtimeWatchCheck"
                    Layout.fillWidth: true
                    text: "实时读屏幕并和我聊天"
                    checked: root.companion.gameRealtimeWatch
                    onToggled: root.companion.gameRealtimeWatch = checked
                }
                RowLayout {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    Label {
                        text: "观察间隔"
                        color: Theme.ink
                        font.pixelSize: Theme.bodySize
                    }
                    PaperChoice {
                        id: watchIntervalChoice
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        model: root.watchIntervalLabels
                        currentIndex: root.watchIntervalIndex
                        accessibleLabel: qsTr("实时看屏的观察间隔")
                        onActivated: {
                            if (currentIndex >= 0 && currentIndex < root.watchIntervals.length)
                                root.companion.gameWatchInterval = root.watchIntervals[currentIndex]
                        }
                    }
                    Item { Layout.fillWidth: true }
                }
                PaperCheck {
                    objectName: "gameWatchVoiceCheck"
                    Layout.fillWidth: true
                    text: "语音对话：自动听我说话，并朗读她的回复"
                    checked: root.companion.gameWatchVoice
                    onToggled: root.companion.gameWatchVoice = checked
                }
                Label {
                    Layout.fillWidth: true
                    visible: root.companion.gameWatchVoice && !root.companion.voiceRuntimeReady
                    text: "语音环境尚未构建，暂时只用桌宠气泡和聊天框回复。可以在「工具与设置 → 语音」构建后再使用语音对话。"
                    wrapMode: Text.Wrap
                    color: Theme.pending
                    font.pixelSize: Theme.metaSize
                }
                Label {
                    Layout.fillWidth: true
                    visible: !root.companion.gameWatchVoice
                    text: "语音对话已关闭：开启实时看屏后仍然会定时看屏幕，但只会用文字气泡和聊天框回复你。"
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                PaperNotice {
                    objectName: "gameWatchStatusNotice"
                    Layout.fillWidth: true
                    visible: root.companion.gameRealtimeWatch
                    text: root.watchStatusText
                    stateName: root.companion.gameWatchState === "paused" ? "pending"
                        : (root.companion.gameWatchState === "thinking"
                           || root.companion.gameWatchState === "speaking"
                           || root.companion.gameWatchState === "listening") ? "busy" : "neutral"
                }
                PaperNotice {
                    objectName: "gameWatchNotice"
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: root.companion.gameWatchNotice
                    stateName: root.companion.gameWatchNoticeState
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge
            implicitHeight: modeColumn.implicitHeight + 24
            ColumnLayout {
                id: modeColumn
                x: 12
                y: 12
                width: parent.width - 24
                spacing: Theme.space8
                RowLayout {
                    Layout.fillWidth: true
                    PaperCheck {
                        objectName: "gameModeCheck"
                        text: "游戏陪玩模式"
                        checked: root.companion.gameCompanionMode
                        onToggled: root.companion.gameCompanionMode = checked
                    }
                    Item { Layout.fillWidth: true }
                    Label {
                        text: root.companion.gameCompanionMode
                            ? "本次陪玩 " + root.formatDuration(root.sessionSeconds) : "未开启"
                        color: Theme.ink
                        font.pixelSize: Theme.bodySize
                        font.weight: Font.DemiBold
                    }
                    PaperButton {
                        compact: true
                        quiet: true
                        text: "重新计时"
                        visible: root.companion.gameCompanionMode
                        onClicked: root.sessionSeconds = 0
                    }
                }
                Label {
                    Layout.fillWidth: true
                    text: "开启后桌宠保持置顶且不抢键盘焦点，学习提醒等主动打扰暂停；你亲自发起的对话仍会在桌宠气泡里回复。独占全屏游戏由系统控制显示层，桌宠可能无法覆盖。"
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: root.companion.gameCompanionMode && root.restSuggested
                    text: "已经连续陪玩 60 分钟了。起来活动一下、喝口水，让眼睛看看远处吧。"
                    stateName: "pending"
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge
            implicitHeight: screenColumn.implicitHeight + 24
            ColumnLayout {
                id: screenColumn
                x: 12
                y: 12
                width: parent.width - 24
                spacing: Theme.space8

                Label {
                    Layout.fillWidth: true
                    text: "读取屏幕跟我对话"
                    font.pixelSize: Theme.sectionSize
                    font.weight: Font.DemiBold
                    color: Theme.ink
                }
                Label {
                    Layout.fillWidth: true
                    text: "点击下面的按钮时，会短暂隐藏桌宠和本窗口，截取所选屏幕，把画面和问题一起发送给当前模型。这条消息会进入普通对话记录，回答先显示在桌宠气泡里，完整内容可在对话页查看。"
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                RowLayout {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    Label { text: "观察屏幕"; color: Theme.ink; font.pixelSize: Theme.bodySize }
                    PaperChoice {
                        id: screenChoice
                        Layout.fillWidth: true
                        Layout.maximumWidth: 320
                        model: root.screens
                        currentIndex: root.companion.gameScreenIndex
                        enabled: root.screens.length > 1 && !root.companion.chatBlocked
                        accessibleLabel: qsTr("选择要读取的屏幕")
                        onActivated: root.companion.gameScreenIndex = currentIndex
                    }
                    PaperButton {
                        compact: true
                        quiet: true
                        text: "刷新屏幕"
                        onClicked: root.syncScreens()
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    text: root.companion.configured
                        ? (root.companion.modelDestinationLocal ? "屏幕截图将发送到本机模型：" : "屏幕截图将发送到远程模型：")
                            + root.companion.modelDestination
                        : "请先在「工具与设置 → 模型」配置支持图片输入的模型。"
                    stateName: root.companion.configured ? "neutral" : "error"
                }
                Label {
                    Layout.fillWidth: true
                    text: "快捷看屏"
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                Flow {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    Repeater {
                        model: root.quickActions
                        delegate: PaperButton {
                            required property var modelData
                            compact: true
                            text: modelData.label
                            enabled: root.screenReady
                            onClicked: root.ask(modelData.prompt)
                        }
                    }
                }

                Label {
                    Layout.fillWidth: true
                    text: "或者直接问屏幕上的问题"
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 84
                    radius: Theme.radiusSmall
                    color: Theme.paper
                    border.width: gameQuestion.activeFocus ? 2 : 1
                    border.color: gameQuestion.activeFocus ? Theme.focus : Theme.controlEdge
                    ScrollView {
                        anchors.fill: parent
                        anchors.margins: 1
                        ScrollBar.vertical: PaperScrollBar {}
                        TextArea {
                            id: gameQuestion
                            objectName: "gameScreenQuestion"
                            placeholderText: "例如：这个 BOSS 二阶段怎么躲？画面里的材料够合成吗？"
                            Accessible.name: "屏幕问题"
                            color: Theme.ink
                            placeholderTextColor: Theme.weak
                            wrapMode: TextEdit.Wrap
                            selectByMouse: true
                            background: null
                            Keys.onReturnPressed: function(event) {
                                if (event.modifiers & Qt.ShiftModifier)
                                    event.accepted = false
                                else {
                                    root.ask(gameQuestion.text)
                                    event.accepted = true
                                }
                            }
                        }
                    }
                }
                RowLayout {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    PaperButton {
                        objectName: "gameScreenAskButton"
                        primary: true
                        text: root.companion.busy ? "回答中…" : "看屏提问"
                        enabled: root.screenReady && gameQuestion.text.trim().length > 0
                        onClicked: root.ask(gameQuestion.text)
                    }
                    PaperButton {
                        compact: true
                        quiet: true
                        text: "清空问题"
                        enabled: gameQuestion.text.length > 0
                        onClicked: gameQuestion.text = ""
                    }
                    Item { Layout.fillWidth: true }
                }
                PaperCheck {
                    objectName: "gameScreenAwareCheck"
                    Layout.fillWidth: true
                    text: "对话页发送消息时自动看屏"
                    checked: root.companion.gameScreenAware
                    onToggled: root.companion.gameScreenAware = checked
                }
                Label {
                    Layout.fillWidth: true
                    text: "开启后，在游戏陪玩模式下从「对话」页发送文字消息时，会每次重新截取所选屏幕并随消息发送；取消勾选后恢复普通聊天。"
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                PaperNotice {
                    objectName: "gameScreenNotice"
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: root.notice
                    stateName: root.noticeState
                }
            }
        }
        Item { Layout.preferredHeight: 12 }
    }
}
