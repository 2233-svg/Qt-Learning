pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Window

Window {
    id: pet
    required property StudyCompanion companion
    property bool attended: true
    property bool reducedMotion: companion.desktopReducesMotion()
    property bool inputPassThrough: false
    property bool qtPassThrough: false
    property var avatarAlpha
    property bool samplingAlpha: false
    property real lastAlphaSample: 0
    property point lastMaskPoint: Qt.point(-1, -1)
    property bool alphaRefreshNeeded: true
    property int alphaRevision: 0
    readonly property bool searchingKnowledge: companion.knowledgeQueryPending
    readonly property bool agentActive: companion.agentBusy
    onSearchingKnowledgeChanged: if (searchingKnowledge && companion.mayInterrupt()) character.react("inspect")
    onAgentActiveChanged: if (agentActive && companion.mayInterrupt()) character.react("taskStart")
    readonly property var avatarActions: [
        { name: "放松站姿", pose: PetSprite.Idle, duration: 7000 },
        { name: "点头回应", reaction: "nod" },
        { name: "摸头回应", reaction: "headPat" },
        { name: "捂嘴惊讶", reaction: "surprise" },
        { name: "歪头疑惑", reaction: "confused" },
        { name: "叉腰得意", reaction: "proud" },
        { name: "抱臂生气", reaction: "angry" },
        { name: "害羞捂脸", reaction: "shy" },
        { name: "思考托腮", reaction: "ponder" },
        { name: "挥手", reaction: "wave" },
        { name: "欢呼", reaction: "cheer" },
        { name: "害怕后退", reaction: "fear" },
        { name: "打哈欠伸懒腰", reaction: "yawn" },
        { name: "无奈摊手", reaction: "shrug" },
        { name: "偷看探头", reaction: "peek" },
        { name: "挠头尴尬", reaction: "scratch" },
        { name: "鼓掌", reaction: "clap" },
        { name: "比心", reaction: "heart" },
        { name: "指人", reaction: "point" },
        { name: "双手合十", reaction: "pray" },
        { name: "抬手打招呼", pose: PetSprite.Greet, duration: 1800 },
        { name: "歪头思考", pose: PetSprite.Thinking, duration: 2800 },
        { name: "点头说话", speech: "今天学得怎么样？一起做个小复盘吧。", tone: "neutral" },
        { name: "答对时的回应", speech: "对了，这一步推得很好。", tone: "correct" },
        { name: "部分答对时的回应", speech: "这个方向对了，再核对最后一步。", tone: "partial" },
        { name: "纠错时的回应", speech: "等等，这里我们再算一遍。", tone: "incorrect" },
        { name: "需要追问时的回应", speech: "你说的是第一种情况吗？", tone: "clarify" },
        { name: "认真专注", pose: PetSprite.Focusing, duration: 3400 },
        { name: "专注完成", reaction: "focusDone" }
    ]
    property real modelAspect: 0
    property int previousWidth: 0
    readonly property int bodyWidth: Math.round(194 * companion.avatarSize / 100)
    readonly property int modelHeight: Math.round(298 * companion.avatarSize / 100)
    readonly property rect screenWorkArea: screen ? companion.workArea(pet) : Qt.rect(0, 0, 0, 0)
    readonly property bool menuVisible: petMenu.visible
    property string pendingGamePrompt: ""
    property int pendingGameScreen: 0
    property bool gameCapturePending: false

    objectName: "petWindow"
    title: companion.avatarName + " · 桌宠"
    width: Math.max(bodyWidth, Math.min(Math.ceil(modelHeight * modelAspect), Math.max(0, screenWorkArea.width - 224)))
    height: screenWorkArea.height > 0 ? Math.min(38 + modelHeight, screenWorkArea.height) : 38 + modelHeight
    visible: true
    color: "transparent"
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.NoDropShadowWindowHint
           | ((companion.alwaysOnTop || companion.gameCompanionMode) ? Qt.WindowStaysOnTopHint : 0)
           | (companion.gameCompanionMode ? Qt.WindowDoesNotAcceptFocus : 0)
           | (qtPassThrough ? Qt.WindowTransparentForInput : 0)

    function resetPosition() {
        const area = companion.workArea(pet)
        x = area.x + area.width - width - 26
        y = area.y + area.height - height - 28
    }

    function resizeAvatar(percent: int) {
        const right = x + width
        const bottom = y + height
        companion.avatarSize = percent
        const adjusted = companion.clampPosition(Qt.rect(Math.round(right - width), Math.round(bottom - height), width, height))
        x = adjusted.x
        y = adjusted.y
    }

    function moveBy(dx: int, dy: int) {
        const adjusted = companion.movePosition(Qt.rect(x, y, width, height), dx, dy)
        x = adjusted.x
        y = adjusted.y
    }

    onWidthChanged: {
        if (previousWidth > 0 && width > 0) {
            const centered = Math.round(x + (previousWidth - width) / 2)
            const adjusted = companion.clampPosition(Qt.rect(centered, y, width, height))
            x = adjusted.x
        }
        previousWidth = width
    }

    function placePanel(panel) {
        if (panel.visible)
            return
        const area = companion.workArea(pet)
        if (area.width > 0 && area.height > 0) {
            panel.width = Math.max(panel.minimumWidth, Math.min(panel.width, area.width - 24))
            panel.height = Math.max(panel.minimumHeight, Math.min(panel.height, area.height - 64))
        }
        panel.x = area.x + Math.max(0, Math.round((area.width - panel.width) / 2))
        panel.y = area.y + Math.max(0, Math.round((area.height - panel.height) / 2))
    }

    function openPanel(page, section) {
        companion.noteUserInteraction()
        attended = true
        placePanel(chat)
        chat.present(page, section)
    }

    function openChat(feedback: string) {
        if (feedback !== "")
            character.react(feedback, true)
        openPanel(-1)
    }

    function openFocus() { openPanel(3) }
    function openSettings() { openPanel(4, 0) }

    function askGameScreen(prompt, screenIndex) {
        if (gameCapturePending)
            return
        const cleaned = String(prompt || "").trim()
        if (cleaned.length === 0)
            return
        if (!companion.configured || companion.chatBlocked) {
            chat.showGameNotice(companion.configured
                ? "当前还有回答或语音任务正在进行，等它完成后再试。"
                : "请先在「工具与设置 → 模型」配置支持图片输入的模型。", "error")
            openPanel(6)
            return
        }
        if (companion.gameRealtimeWatch) {
            if (companion.askGameScreenNow(cleaned, screenIndex)) {
                chat.showGameNotice("已截取屏幕并把画面和问题发给模型，回答会显示在桌宠气泡里。", "busy")
            } else {
                chat.showGameNotice(companion.chatError.length > 0
                    ? "无法看屏提问：" + companion.chatError
                    : "当前暂时无法截取屏幕或发送请求，等这一步完成后再试。", "error")
                openPanel(6)
            }
            return
        }
        pendingGamePrompt = cleaned
        pendingGameScreen = Math.max(0, Math.round(Number(screenIndex) || 0))
        gameCapturePending = true
        chat.hide()
        pet.visible = false
        gameCaptureTimer.restart()
    }

    function updateCaptureExclusion() {
        const excluded = companion.gameRealtimeWatch
        companion.setWindowCaptureExcluded(pet, excluded)
        companion.setWindowCaptureExcluded(replyBubble, excluded)
        companion.setWindowCaptureExcluded(chat, excluded)
    }

    function openFeedback(target) {
        if (workspace.current.key === "reminder" && workspace.current.target === target)
            companion.dismissDailyReminder()
        switch (target) {
        case "knowledge": placePanel(chat); chat.showKnowledgeEvidence(); break
        case "knowledge-library": placePanel(chat); chat.showKnowledgeLibrary(); break
        case "knowledge-import": placePanel(chat); chat.showKnowledgeImport(); break
        case "knowledge-keywords": placePanel(chat); chat.showKnowledgeKeywords(); break
        case "memory": placePanel(chat); chat.showKnowledgeMemory(); break
        case "study-plan": placePanel(chat); chat.showStudyPlan(); break
        case "reminders": placePanel(chat); chat.showReminderSettings(); break
        case "confirm": placePanel(chat); chat.showKnowledgeReview(); break
        case "agent": openPanel(2); break
        case "focus": openFocus(); break
        case "voice": openPanel(4, 2); break
        case "avatar": openPanel(4, 1); break
        case "data": openPanel(4, 3); break
        case "chat-reasoning": openPanel(0); chat.showReplyReasoning(); break
        default: openPanel(0); break
        }
    }

    function preview(action) {
        character.preview(action)
    }

    function updatePointerMask(point) {
        const inside = point.x >= 0 && point.x < width && point.y >= 0 && point.y < height
        const onBadge = point.x >= badge.x && point.x < badge.x + badge.width
            && point.y >= badge.y && point.y < badge.y + badge.height
        const local = Qt.point(point.x - character.x, point.y - character.y)
        const inAvatar = local.x >= 0 && local.x < character.width
            && local.y >= 0 && local.y < character.height
        if (!inside || !character.avatarReady || pointer.leftDown || pointer.dragging || menuVisible || onBadge) {
            lastMaskPoint = Qt.point(-1, -1)
            setPointerPassThrough(false)
            return
        }
        if (!inAvatar) {
            lastMaskPoint = Qt.point(-1, -1)
            setPointerPassThrough(true)
            return
        }
        if (local.x !== lastMaskPoint.x || local.y !== lastMaskPoint.y) {
            lastMaskPoint = local
            alphaRefreshNeeded = true
        }
        const now = Date.now()
        const elapsed = now - lastAlphaSample
        if (!samplingAlpha && elapsed >= 500 && (alphaRefreshNeeded || (character.moving && elapsed >= 3000))) {
            const revision = alphaRevision
            lastAlphaSample = now
            samplingAlpha = true
            alphaRefreshNeeded = false
            // GPU readback is expensive. Poll animated edges less often while
            // the cursor is still, and refresh sooner on interaction.
            const started = character.grabToImage(function(result) {
                pet.samplingAlpha = false
                if (revision === pet.alphaRevision)
                    pet.avatarAlpha = result.image
            }, Qt.size(Math.max(1, Math.round(character.width / 2)),
                       Math.max(1, Math.round(character.height / 2))))
            if (!started) {
                samplingAlpha = false
                alphaRefreshNeeded = true
            }
        }
        if (avatarAlpha !== undefined)
            setPointerPassThrough(!companion.alphaHit(avatarAlpha, local, Qt.size(character.width, character.height)))
        else
            setPointerPassThrough(false)
    }

    function invalidatePointerMask() {
        avatarAlpha = undefined
        ++alphaRevision
        alphaRefreshNeeded = true
        setPointerPassThrough(false)
    }

    function setPointerPassThrough(enabled) {
        if (enabled === inputPassThrough)
            return
        inputPassThrough = enabled
        if (qtPassThrough || !companion.desktopPassThrough(pet, enabled))
            qtPassThrough = enabled
    }

    function openPetMenu(clickY: real) {
        const area = companion.workArea(pet)
        const gap = 8
        const leftEdge = area.x + gap
        const rightEdge = area.x + area.width - gap
        const leftRoom = Math.max(0, Math.min(rightEdge, x - gap) - leftEdge)
        const rightRoom = Math.max(0, rightEdge - Math.max(leftEdge, x + width + gap))
        const sideRoom = Math.max(leftRoom, rightRoom)
        const menuWidth = Math.min(petMenu.implicitWidth, Math.max(1, rightEdge - leftEdge))
        const left = leftRoom > rightRoom
        const menuX = sideRoom >= menuWidth
            ? (left ? leftEdge + leftRoom - menuWidth : rightEdge - rightRoom)
            : Math.max(leftEdge, Math.min(x + (width - menuWidth) / 2, rightEdge - menuWidth))
        const availableHeight = Math.max(1, area.height - 2 * gap)

        petMenu.width = menuWidth
        petMenu.height = Math.min(petMenu.implicitHeight, availableHeight)
        const menuY = Math.max(area.y + gap, Math.min(y + clickY, area.y + area.height - petMenu.height - gap))
        petMenu.popup(pointer, Qt.point(menuX - x, menuY - y))
    }

    Component.onCompleted: resetPosition()
    onClosing: Qt.quit()

    Shortcut {
        sequence: "Ctrl+Alt+C"
        context: Qt.ApplicationShortcut
        onActivated: pet.openChat("")
    }
    Shortcut {
        sequence: "Ctrl+Alt+F"
        context: Qt.ApplicationShortcut
        onActivated: pet.openFocus()
    }
    Shortcut {
        sequence: "Ctrl+Alt+M"
        context: Qt.ApplicationShortcut
        onActivated: pet.openPetMenu(pet.height / 2)
    }

    Item {
        id: keyboardFocus
        objectName: "petKeyboardTarget"
        anchors.fill: parent
        focus: true
        Accessible.role: Accessible.Button
        Accessible.name: "桌宠 " + pet.companion.avatarName + "，" + pet.companion.companionMoodLabel
        Accessible.description: "方向键移动桌宠，按住 Shift 移动更远；回车打开聊天面板，F1 开始专注，菜单键打开功能菜单。"
        Accessible.onPressAction: pet.openChat("")
        Keys.onPressed: function(event) {
            const step = (event.modifiers & Qt.ShiftModifier) ? 96 : 24
            let handled = true
            if (event.key === Qt.Key_Left)
                pet.moveBy(-step, 0)
            else if (event.key === Qt.Key_Right)
                pet.moveBy(step, 0)
            else if (event.key === Qt.Key_Up)
                pet.moveBy(0, -step)
            else if (event.key === Qt.Key_Down)
                pet.moveBy(0, step)
            else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Space)
                pet.openChat("")
            else if (event.key === Qt.Key_F1)
                pet.openFocus()
            else if (event.key === Qt.Key_Menu)
                pet.openPetMenu(pet.height / 2)
            else
                handled = false
            if (handled) {
                pet.companion.noteUserInteraction()
                event.accepted = true
            }
        }
    }

    Connections {
        target: pet.companion
        function onOpenChatRequested() { pet.openChat("click") }
        function onOpenFocusRequested() { pet.openFocus() }
        function onResetPositionRequested() { pet.resetPosition() }
        function onCharacterChanged() {
            pet.invalidatePointerMask()
            character.resetPerformance()
        }
        function onReplyReceived(text, tone, durationMs) {
            if (pet.companion.mayInterrupt() && !pet.reducedMotion)
                character.speak(text, tone, durationMs)
        }
        function onReplyFailed() {
            if (pet.companion.mayInterrupt())
                character.react("missed")
        }
        function onReplyFeedbackChanged() {
            if (!pet.companion.mayInterrupt())
                return
            if (pet.companion.replyStage === StudyCompanion.Thinking)
                character.react("listen")
            else if (pet.companion.replyStage === StudyCompanion.Canceled)
                character.react("cancel")
        }
        function onLocalTaskFeedback(kind, outcome) {
            if (pet.companion.mayInterrupt())
                character.react(outcome === "done" ? "taskDone" : outcome === "error" ? "missed" : "cancel")
        }
        function onFocusStarted() {
            pet.attended = true
            if (!pet.companion.doNotDisturb && !pet.companion.gameCompanionMode)
                character.react("focusStart")
        }
        function onFocusChanged() {
            if (!pet.companion.focusing)
                pet.attended = chat.visible
        }
        function onFocusFinished() {
            pet.attended = chat.visible
            if (pet.companion.mayInterrupt())
                character.react("focusDone")
        }
        function onDailyReminderChanged() {
            const reminder = pet.companion.dailyReminder
            if (reminder && reminder.title !== undefined && reminder.title !== ""
                    && pet.companion.mayInterrupt())
                character.react("reminder")
        }
        function onGameRealtimeWatchChanged() { pet.updateCaptureExclusion() }
        function onAvatarImportFailed(message) { chat.showAvatarError(message) }
    }

    WorkspaceStatus { id: workspace; companion: pet.companion }

    Timer {
        id: gameCaptureTimer
        interval: 320
        repeat: false
        onTriggered: {
            if (!pet.gameCapturePending)
                return
            pet.gameCapturePending = false
            const prompt = pet.pendingGamePrompt
            pet.pendingGamePrompt = ""
            const captured = pet.companion.captureVisionScreen(pet.pendingGameScreen)
            pet.visible = true
            if (String(captured).length === 0) {
                pet.companion.clearVisionScreenshots()
                pet.openPanel(6)
                chat.showGameNotice("无法截取所选屏幕。请确认屏幕可用，或刷新屏幕列表后重试。", "error")
                return
            }
            const sent = pet.companion.sendVisionQuestion(prompt, [captured], pet.companion.modelDestination)
            if (!sent) {
                pet.companion.clearVisionScreenshots()
                pet.openPanel(6)
                chat.showGameNotice("无法发送屏幕提问，请确认当前模型支持图片输入且没有其他任务占用对话。", "error")
                return
            }
            chat.showGameNotice("已截取屏幕并把画面和问题发给模型，回答会显示在桌宠气泡里。", "busy")
        }
    }

    ReplyBubble {
        id: replyBubble
        anchorWindow: pet
        companion: pet.companion
        workspaceStatus: workspace
        suspended: pointer.dragging || pet.menuVisible
        panelVisible: chat.visible
        onOpenRequested: target => pet.openFeedback(target)
        onReviewRequested: review => {
            pet.placePanel(chat)
            chat.showIdleReview(review)
        }
    }

    Timer {
        id: cursorTracker
        interval: 32
        repeat: true
        triggeredOnStart: true
        running: pet.visible
        property point position
        readonly property point direction: {
            const dx = position.x - character.x - character.headPoint.x
            const dy = position.y - character.y - character.headPoint.y
            const length = Math.hypot(dx, dy, Math.max(1, pet.bodyWidth * 1.2))
            return Qt.point(dx / length, dy / length)
        }
        onTriggered: {
            position = pet.companion.cursorPosition(pet)
            pet.updatePointerMask(position)
        }
    }

    Timer {
        interval: 1500
        repeat: true
        running: pet.visible
        onTriggered: pet.reducedMotion = pet.companion.desktopReducesMotion()
    }

    PetSprite {
        id: character
        anchors.top: parent.top
        anchors.topMargin: 6
        anchors.bottom: badge.top
        anchors.bottomMargin: -3
        anchors.left: parent.left
        anchors.right: parent.right
        rigSource: pet.companion.avatarRig
        characterId: pet.companion.characterId
        onFrameAspectChanged: {
            if (frameAspect > 0)
                pet.modelAspect = frameAspect
        }
        onRigSourceChanged: pet.invalidatePointerMask()
        onRigFinished: (source, ready) => pet.companion.avatarLoadFinished(source, ready)
        onWidthChanged: pet.invalidatePointerMask()
        onHeightChanged: pet.invalidatePointerMask()
        onPoseChanged: pet.alphaRefreshNeeded = true
        onFeedbackSerialChanged: pet.alphaRefreshNeeded = true
        paused: pointer.dragging
        reducedMotion: pet.reducedMotion
        ambientMode: pet.companion.doNotDisturb ? "quiet" : "normal"
        panelOpen: chat.visible
        waitingConfirmation: pet.companion.agentApproval.length > 0
        trackingCursor: cursorTracker.running && !pet.reducedMotion && !pet.companion.doNotDisturb
        lookTarget: cursorTracker.direction
        pressed: pointer.leftDown && !pointer.dragging
        restingPose: pet.companion.focusing ? PetSprite.Focusing
            : pet.companion.replyStage === StudyCompanion.Writing ? PetSprite.Preparing
            : pet.companion.replyStage === StudyCompanion.Thinking ? PetSprite.Thinking : PetSprite.Idle
    }

    Rectangle {
        anchors.centerIn: character
        width: character.width - 12
        height: missingAvatar.implicitHeight + 24
        radius: 12
        color: Theme.ink
        visible: !character.avatarReady

        Text {
            id: missingAvatar
            anchors.fill: parent
            anchors.margins: 12
            text: !character.supports3D ? "当前图形后端不支持 3D"
                : pet.companion.importingAvatar ? "正在导入 3D 模型…"
                : character.useAvatar ? "正在加载 3D 模型…" : "在主面板的角色设置里导入模型"
            color: Theme.paper
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap
        }
    }

    Rectangle {
        id: badge
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 7
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(parent.width - 8, Math.max(112, label.implicitWidth + 38))
        height: 31
        radius: 15
        color: pointer.containsMouse ? "#35435F" : Theme.ink
        border.color: "#5C6474"
        Behavior on color { enabled: !pet.reducedMotion; ColorAnimation { duration: 140 } }
        Accessible.role: Accessible.Button
        Accessible.name: label.text
        Accessible.onPressAction: {
            if (workspace.current.target)
                pet.openFeedback(workspace.current.target)
            else
                pet.openChat("")
        }

        Row {
            anchors.centerIn: parent
            spacing: 7
            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: 6
                height: 6
                radius: 3
                color: workspace.current.tone === "error" ? "#F08E83"
                    : workspace.current.tone === "busy" ? "#9DC6F4" : Theme.gold
            }
            Text {
                id: label
                width: Math.min(implicitWidth, badge.width - 34)
                text: workspace.current.key === "ready" ? pet.companion.avatarName : workspace.current.title
                color: "#FFF7E4"
                font.pixelSize: 13
                font.weight: Font.DemiBold
                elide: Text.ElideRight
            }
        }
    }

    MouseArea {
        id: pointer
        objectName: "petPointer"
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        hoverEnabled: true
        cursorShape: dragging ? Qt.ClosedHandCursor : Qt.OpenHandCursor
        property point origin
        property bool moved: false
        property bool dragging: false
        property bool hairReacted: false
        property bool longPressFired: false
        readonly property bool leftDown: (pressedButtons & Qt.LeftButton) !== 0
        readonly property bool overHair: containsMouse
            && Math.abs(mouseY - character.y - character.headPoint.y) < character.height * 0.105
            && Math.abs(mouseX - character.x - character.headPoint.x) < pet.bodyWidth * 0.23

        onOverHairChanged: {
            if (!overHair)
                hairReacted = false
        }

        function finishDrag() {
            if (dragging) {
                dragging = false
                const adjusted = pet.companion.snapPosition(Qt.rect(pet.x, pet.y, pet.width, pet.height))
                pet.x = adjusted.x
                pet.y = adjusted.y
                character.react("settle")
            }
        }

        onPressed: function(mouse) {
            pet.companion.noteUserInteraction()
            if (mouse.button === Qt.LeftButton) {
                moved = false
                longPressFired = false
                origin = Qt.point(mouse.x, mouse.y)
            }
        }
        onPositionChanged: function(mouse) {
            if (!leftDown)
                return
            if (!moved && Math.abs(mouse.x - origin.x) + Math.abs(mouse.y - origin.y) > 8) {
                moved = true
                dragging = true
                character.react("lift", true)
            }
            if (dragging) {
                const global = mapToGlobal(mouse.x, mouse.y)
                pet.x = Math.round(global.x - origin.x)
                pet.y = Math.round(global.y - origin.y)
            }
        }
        onClicked: function(mouse) {
            if (mouse.button === Qt.RightButton && !dragging) {
                pet.openPetMenu(mouse.y)
            } else if (mouse.button === Qt.LeftButton && !moved && !longPressFired) {
                if (workspace.current.target && badge.contains(Qt.point(mouse.x - badge.x, mouse.y - badge.y))) {
                    pet.openFeedback(workspace.current.target)
                    return
                }
                if (overHair)
                    hairReacted = true
                pet.openChat(overHair ? "head" : "click")
            }
        }
        onDoubleClicked: function(mouse) {
            if (mouse.button === Qt.LeftButton) {
                longPressFired = true
                character.react("cheer", true)
            }
        }
        onReleased: function(mouse) {
            if (mouse.button === Qt.LeftButton) {
                longPressTimer.stop()
                finishDrag()
            }
        }
        onCanceled: finishDrag()

        Timer {
            id: longPressTimer
            interval: 650
            repeat: false
            running: pointer.leftDown && !pointer.moved && !pointer.dragging
            onTriggered: {
                pointer.longPressFired = true
                character.react("ponder", true)
            }
        }

        Timer {
            interval: 620
            running: !pet.reducedMotion && !pet.companion.doNotDisturb
                && pointer.overHair && !pointer.hairReacted && !pointer.pressed
                && cursorTracker.running && character.pose === PetSprite.Idle
            onTriggered: {
                pointer.hairReacted = true
                character.react("head")
            }
        }
    }

    PaperMenu {
        id: petMenu
        objectName: "petMenu"
        Component.onCompleted: {
            if ("popupType" in petMenu)
                petMenu.popupType = Popup.Window
        }
        PaperMenuItem { text: "打开主面板"; onTriggered: pet.openChat("click") }
        PaperMenuItem { text: "专注计时"; onTriggered: pet.openFocus() }
        PaperMenuItem { text: "模型设置"; onTriggered: pet.openSettings() }
        PetMenuSeparator {}
        PaperMenuItem {
            text: "窗口置顶"
            checkable: true
            checked: pet.companion.alwaysOnTop
            onTriggered: pet.companion.alwaysOnTop = checked
        }
        PaperMenuItem {
            text: "游戏陪玩模式"
            checkable: true
            checked: pet.companion.gameCompanionMode
            onTriggered: pet.companion.gameCompanionMode = checked
        }
        PaperMenuItem {
            text: "实时看屏陪玩"
            checkable: true
            checked: pet.companion.gameRealtimeWatch
            enabled: pet.companion.configured
            onTriggered: pet.companion.gameRealtimeWatch = checked
        }
        PaperMenuItem { text: "游戏陪玩助手"; onTriggered: pet.openPanel(6) }
        PaperMenuItem {
            text: "看一眼当前屏幕"
            visible: pet.companion.gameCompanionMode
            enabled: pet.companion.configured && !pet.companion.chatBlocked
            onTriggered: pet.askGameScreen(
                "看看我现在屏幕上的游戏画面。先用两三句话说出你看到的画面和当前处境，再给出一个当下最有用的建议。只根据看得清的内容回答，看不清的地方直接说明，不要编造数值或名称。",
                pet.companion.gameScreenIndex)
        }
        PaperMenuItem {
            text: "我卡住了，给个提示"
            visible: pet.companion.gameCompanionMode
            enabled: pet.companion.configured && !pet.companion.chatBlocked
            onTriggered: pet.askGameScreen(
                "我现在卡住了。看屏幕判断我处在哪一步、缺少什么或忽略了什么，给出分步提示。先给一个小提示，不要一次把答案全部说完；看不清就只问我一个最关键的澄清问题。",
                pet.companion.gameScreenIndex)
        }
        PaperMenuItem { text: "角色与外观"; onTriggered: pet.openPanel(4, 1) }
        PaperMenuItem { text: "重置桌宠位置"; onTriggered: pet.resetPosition() }
        PetMenuSeparator {}
        PaperMenuItem { text: "退出"; danger: true; onTriggered: Qt.quit() }
    }

    component PetMenuSeparator: MenuSeparator {
        padding: Theme.space4
        leftPadding: Theme.space12
        rightPadding: Theme.space12
        contentItem: Rectangle { implicitHeight: 1; color: Theme.edge }
    }

    ChatWindow {
        id: chat
        companion: pet.companion
        workspaceStatus: workspace
        onOpenStatusRequested: target => pet.openFeedback(target)
        reducedMotion: pet.reducedMotion
        avatarSupported: character.supports3D
        avatarReady: character.avatarReady
        avatarCapabilities: character.avatarReady ? character.loadedAvatar.motionCapabilities : ({})
        avatarActions: pet.avatarActions
        onResizeAvatarRequested: percent => pet.resizeAvatar(percent)
        onPreviewRequested: action => pet.preview(action)
        onGameScreenQuestionRequested: (prompt, screenIndex) => pet.askGameScreen(prompt, screenIndex)
    }
}
