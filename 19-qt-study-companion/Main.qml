pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Window
import QtQml.Models

Window {
    id: pet
    required property StudyCompanion companion
    property bool attended: true
    property string appearanceError: ""
    property real modelAspect: 0
    property int previousWidth: 0
    readonly property int bodyWidth: Math.round(194 * companion.avatarSize / 100)
    readonly property int modelHeight: Math.round(298 * companion.avatarSize / 100)
    readonly property rect screenWorkArea: screen ? companion.workArea(pet) : Qt.rect(0, 0, 0, 0)
    readonly property bool menuVisible: petMenu.visible || sizeMenu.visible || motionMenu.visible || presetMenu.visible

    objectName: "petWindow"
    title: companion.avatarName + " · 桌宠"
    width: Math.max(bodyWidth, Math.min(Math.ceil(modelHeight * modelAspect), Math.max(0, screenWorkArea.width - 224)))
    height: 38 + modelHeight
    visible: true
    color: "transparent"
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.NoDropShadowWindowHint
           | ((companion.alwaysOnTop || companion.gameCompanionMode) ? Qt.WindowStaysOnTopHint : 0)
           | (companion.gameCompanionMode ? Qt.WindowDoesNotAcceptFocus : 0)

    function resetPosition() {
        const area = companion.workArea(pet)
        x = area.x + area.width - width - 26
        y = area.y + area.height - height - 28
    }

    function resizeAvatar(percent: int) {
        const area = companion.workArea(pet)
        const right = x + width
        const bottom = y + height
        companion.avatarSize = percent
        x = Math.max(area.x, Math.min(right - width, area.x + area.width - width))
        y = Math.max(area.y, Math.min(bottom - height, area.y + area.height - height))
    }

    onWidthChanged: {
        if (previousWidth > 0 && screenWorkArea.width > 0) {
            const centered = x + (previousWidth - width) / 2
            x = Math.round(Math.max(screenWorkArea.x, Math.min(centered, screenWorkArea.x + screenWorkArea.width - width)))
        }
        previousWidth = width
    }

    function placePanel(panel) {
        if (panel.visible)
            return
        const area = companion.workArea(pet)
        panel.x = area.x + Math.max(0, Math.round((area.width - panel.width) / 2))
        panel.y = area.y + Math.max(32, Math.round((area.height - panel.height) / 2))
    }

    function countdown(seconds) {
        const minutes = Math.floor(seconds / 60)
        const rest = seconds % 60
        return String(minutes).padStart(2, "0") + ":" + String(rest).padStart(2, "0")
    }

    function openChat(feedback: string) {
        attended = true
        if (feedback !== "")
            character.react(feedback)
        placePanel(chat)
        chat.present()
    }

    function openFocus() {
        placePanel(focus)
        focus.present()
    }

    function openSettings() {
        placePanel(modelSettings)
        modelSettings.present()
    }

    function openPetMenu(clickY: real) {
        const area = companion.workArea(pet)
        const gap = 8
        const leftEdge = area.x + gap
        const rightEdge = area.x + area.width - gap
        const leftRoom = Math.max(0, Math.min(rightEdge, x - gap) - leftEdge)
        const rightRoom = Math.max(0, rightEdge - Math.max(leftEdge, x + width + gap))
        const sideRoom = Math.max(leftRoom, rightRoom)
        const menuWidth = Math.min(petMenu.implicitWidth, Math.max(1, sideRoom))
        const left = leftRoom > rightRoom
        const menuX = left ? leftEdge + leftRoom - menuWidth : rightEdge - rightRoom
        const availableHeight = Math.max(1, area.height - 2 * gap)

        petMenu.width = menuWidth
        for (const menu of [petMenu, sizeMenu, motionMenu, presetMenu]) {
            menu.height = Math.min(menu.implicitHeight, availableHeight)
            const panel = menu.contentItem.parent
            panel.LayoutMirroring.enabled = left
            panel.LayoutMirroring.childrenInherit = true
        }
        petMenu.cascade = sideRoom >= 2 * menuWidth
        const menuY = Math.max(area.y + gap, Math.min(y + clickY, area.y + area.height - petMenu.height - gap))
        petMenu.popup(pointer, Qt.point(menuX - x, menuY - y))
    }

    Component.onCompleted: resetPosition()
    onClosing: Qt.quit()

    Connections {
        target: pet.companion
        function onOpenChatRequested() { pet.openChat("click") }
        function onOpenFocusRequested() { pet.openFocus() }
        function onResetPositionRequested() { pet.resetPosition() }
        function onCharacterChanged() { character.resetPerformance() }
        function onBusyChanged() {
            if (pet.companion.busy) {
                if (character.pose !== PetSprite.Celebrate)
                    character.clearReaction()
                character.react("question")
            }
        }
        function onReplyReceived(text, tone, durationMs) {
            character.speak(text, tone, durationMs)
        }
        function onReplyFailed() {
            if (character.pose !== PetSprite.Celebrate)
                character.play(PetSprite.Concern, 1650, "")
        }
        function onReplyFeedbackChanged() {
            if (pet.companion.replyStage === StudyCompanion.Canceled)
                character.react("cancel")
        }
        function onFocusStarted() {
            pet.attended = true
            character.react("focus")
        }
        function onFocusFinished() {
            pet.attended = chat.visible
            character.play(PetSprite.Celebrate, 3400, "")
            if (chat.visible)
                chat.alert(2000)
        }
        function onAvatarImportFailed(message) { pet.showImportError(message) }
    }

    ReplyBubble {
        anchorWindow: pet
        companion: pet.companion
        suspended: pointer.dragging || pet.menuVisible
    }

    Timer {
        id: cursorTracker
        interval: 32
        repeat: true
        triggeredOnStart: true
        running: pet.visible && character.avatarReady && !pointer.dragging && !pet.menuVisible
        property point position
        readonly property point direction: {
            const dx = position.x - character.x - character.headPoint.x
            const dy = position.y - character.y - character.headPoint.y
            const length = Math.hypot(dx, dy, Math.max(1, pet.bodyWidth * 1.2))
            return Qt.point(dx / length, dy / length)
        }
        onTriggered: position = pet.companion.cursorPosition(pet)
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
        onRigFinished: (source, ready) => pet.companion.avatarLoadFinished(source, ready)
        paused: pointer.dragging
        trackingCursor: cursorTracker.running
        lookTarget: cursorTracker.direction
        pressed: pointer.leftDown && !pointer.dragging
        restingPose: pet.companion.busy
                     ? (pet.companion.replyStage === StudyCompanion.Writing ? PetSprite.Preparing : PetSprite.Thinking)
                     : pet.companion.focusing ? PetSprite.Focusing : PetSprite.Idle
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
                : character.useAvatar ? "正在加载 3D 模型…" : "右键导入 3D 角色"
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
        Behavior on color { ColorAnimation { duration: 150 } }

        Row {
            anchors.centerIn: parent
            spacing: 7
            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: 6
                height: 6
                radius: 3
                color: Theme.gold
            }
            Text {
                id: label
                width: Math.min(implicitWidth, badge.width - 34)
                text: pet.companion.gameCompanionMode ? "游戏陪玩 · " + pet.companion.avatarName
                      : pet.companion.focusing ? pet.countdown(pet.companion.remainingSeconds)
                      : !pet.attended ? "专注结束了"
                      : pet.companion.importingAvatar ? "正在导入模型…"
                      : pet.companion.avatarName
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
                character.react("settle")
            }
        }

        onPressed: function(mouse) {
            if (mouse.button === Qt.LeftButton) {
                moved = false
                longPressFired = false
                origin = Qt.point(mouse.x, mouse.y)
                character.react("fear")
            }
        }
        onPositionChanged: function(mouse) {
            if (!leftDown)
                return
            if (!moved && Math.abs(mouse.x - origin.x) + Math.abs(mouse.y - origin.y) > 8) {
                moved = true
                dragging = true
            }
            if (dragging) {
                const global = mapToGlobal(mouse.x, mouse.y)
                pet.x = Math.round(global.x - origin.x)
                pet.y = Math.round(global.y - origin.y)
            }
        }
        onClicked: function(mouse) {
            if (mouse.button === Qt.RightButton && !dragging) {
                character.react("shrug")
                pet.openPetMenu(mouse.y)
            } else if (mouse.button === Qt.LeftButton && !moved && !longPressFired) {
                if (overHair)
                    hairReacted = true
                pet.openChat(overHair ? "head" : "click")
            }
        }
        onDoubleClicked: function(mouse) {
            if (mouse.button === Qt.LeftButton) {
                longPressFired = true
                character.react("cheer")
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
                character.react("ponder")
            }
        }

        Timer {
            interval: 620
            running: pointer.overHair && !pointer.hairReacted && !pointer.pressed
                && cursorTracker.running && character.pose === PetSprite.Idle
            onTriggered: {
                pointer.hairReacted = true
                character.react("head")
            }
        }
    }

    Menu {
        id: petMenu
        objectName: "petMenu"
        Component.onCompleted: {
            if ("popupType" in petMenu)
                petMenu.popupType = Popup.Window
        }
        MenuItem { text: "打开聊天"; onTriggered: pet.openChat("click") }
        MenuItem { text: "专注计时"; onTriggered: pet.openFocus() }
        MenuItem { text: "模型设置"; onTriggered: pet.openSettings() }
        MenuSeparator {}
        MenuItem {
            text: "窗口置顶"
            checkable: true
            checked: pet.companion.alwaysOnTop
            onTriggered: pet.companion.alwaysOnTop = checked
        }
        MenuItem {
            text: "游戏陪玩模式"
            checkable: true
            checked: pet.companion.gameCompanionMode
            onTriggered: pet.companion.gameCompanionMode = checked
        }
        Menu {
            id: sizeMenu
            objectName: "sizeMenu"
            title: "角色大小"
            width: petMenu.width
            Instantiator {
                model: [70, 85, 100, 125, 150, 175]
                delegate: MenuItem {
                    required property int modelData
                    text: modelData + "%"
                    checkable: true
                    checked: pet.companion.avatarSize === modelData
                    onTriggered: pet.resizeAvatar(modelData)
                }
                onObjectAdded: (index, item) => sizeMenu.insertItem(index, item)
                onObjectRemoved: (index, item) => sizeMenu.removeItem(item)
            }
        }
        Menu {
            id: motionMenu
            objectName: "motionMenu"
            title: "预览动作"
            enabled: character.avatarReady
            width: petMenu.width
            MenuItem { text: "放松站姿"; onTriggered: character.play(PetSprite.Idle, 7000, "") }
            MenuItem { text: "点头回应"; onTriggered: character.react("click") }
            MenuItem { text: "摸头回应"; onTriggered: character.react("head") }
            MenuItem { text: "捂嘴惊讶"; onTriggered: character.react("surprise") }
            MenuItem { text: "歪头疑惑"; onTriggered: character.react("confused") }
            MenuItem { text: "叉腰得意"; onTriggered: character.react("proud") }
            MenuItem { text: "抱臂生气"; onTriggered: character.react("angry") }
            MenuItem { text: "害羞捂脸"; onTriggered: character.react("shy") }
            MenuItem { text: "思考托腮"; onTriggered: character.react("ponder") }
            MenuItem { text: "挥手"; onTriggered: character.react("wave") }
            MenuItem { text: "欢呼"; onTriggered: character.react("cheer") }
            MenuItem { text: "害怕后退"; onTriggered: character.react("fear") }
            MenuItem { text: "打哈欠伸懒腰"; onTriggered: character.react("yawn") }
            MenuItem { text: "无奈摊手"; onTriggered: character.react("shrug") }
            MenuItem { text: "偷看探头"; onTriggered: character.react("peek") }
            MenuItem { text: "挠头尴尬"; onTriggered: character.react("scratch") }
            MenuItem { text: "鼓掌"; onTriggered: character.react("clap") }
            MenuItem { text: "比心"; onTriggered: character.react("heart") }
            MenuItem { text: "指人"; onTriggered: character.react("point") }
            MenuItem { text: "双手合十"; onTriggered: character.react("pray") }
            MenuItem { text: "抬手打招呼"; onTriggered: character.play(PetSprite.Greet, 1800, "") }
            MenuItem { text: "歪头思考"; onTriggered: character.play(PetSprite.Thinking, 2800, "") }
            MenuItem {
                text: "点头说话"
                onTriggered: character.speak("今天学得怎么样？一起做个小复盘吧。", "")
            }
            MenuItem { text: "答对时的回应"; onTriggered: character.speak("对了，这一步推得很好。", "correct") }
            MenuItem { text: "部分答对时的回应"; onTriggered: character.speak("这个方向对了，再核对最后一步。", "partial") }
            MenuItem { text: "纠错时的回应"; onTriggered: character.speak("等等，这里我们再算一遍。", "incorrect") }
            MenuItem { text: "需要追问时的回应"; onTriggered: character.speak("你说的是第一种情况吗？", "clarify") }
            MenuItem { text: "认真专注"; onTriggered: character.play(PetSprite.Focusing, 3400, "") }
            MenuItem { text: "专注完成"; onTriggered: character.play(PetSprite.Celebrate, 3400, "") }
        }
        Menu {
            id: presetMenu
            objectName: "presetMenu"
            title: "预设角色"
            width: petMenu.width
            enabled: character.supports3D && !pet.companion.importingAvatar
            MenuItem {
                text: "德蕾琪娜 · 默认"
                checkable: true
                checked: !pet.companion.customAvatar
                onTriggered: pet.companion.selectAvatarPreset("")
            }
            Instantiator {
                model: pet.companion.avatarPresets
                delegate: MenuItem {
                    required property var modelData
                    text: modelData.name
                    checkable: true
                    checked: pet.companion.selectedPreset === modelData.id
                    onTriggered: pet.companion.selectAvatarPreset(modelData.id)
                }
                onObjectAdded: (index, item) => presetMenu.insertItem(index + 1, item)
                onObjectRemoved: (index, item) => presetMenu.removeItem(item)
            }
        }
        MenuItem {
            text: "导入 3D 角色…"
            enabled: character.supports3D && !pet.companion.importingAvatar
            onTriggered: avatarPicker.open()
        }
        MenuItem {
            text: "恢复默认角色"
            enabled: pet.companion.customAvatar && !pet.companion.importingAvatar
            onTriggered: pet.companion.restoreAvatar()
        }
        MenuItem { text: "重置桌宠位置"; onTriggered: pet.resetPosition() }
        MenuSeparator {}
        MenuItem { text: "退出"; onTriggered: Qt.quit() }
    }

    FileDialog {
        id: avatarPicker
        title: "选择 PMX 角色模型"
        nameFilters: ["PMX 角色模型 (*.pmx *.PMX)"]
        onAccepted: {
            const error = pet.companion.importAvatar(selectedFile)
            if (error.length > 0)
                pet.showImportError(error)
        }
    }

    function showImportError(message: string) {
        appearanceError = message
        avatarError.open()
    }

    MessageDialog {
        id: avatarError
        title: "无法导入 3D 角色"
        text: pet.appearanceError
    }

    ChatWindow {
        id: chat
        companion: pet.companion
        onSettingsRequested: pet.openSettings()
        onFocusRequested: pet.openFocus()
    }

    FocusWindow {
        id: focus
        companion: pet.companion
        onReviewRequested: {
            focus.hide()
            pet.openChat("")
        }
    }

    ModelSettings {
        id: modelSettings
        companion: pet.companion
    }
}
