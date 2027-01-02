pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    required property bool supports3D
    required property bool ready
    required property var actions
    required property var capabilities
    required property bool reducedMotion
    signal resizeRequested(int percent)
    signal previewRequested(var action)
    property string importError: ""
    readonly property var selectedAction: motion.currentIndex >= 0 ? actions[motion.currentIndex] : null
    readonly property string previewNotice: {
        if (!ready || !selectedAction)
            return ""
        if (reducedMotion)
            return "系统已开启减弱动效。"
        const name = selectedAction.reaction
        if (name === "heart" && !capabilities.heart)
            return "当前模型缺少完整的手指骨骼，比心以双手靠拢和表情呈现。"
        if (["clap", "pray", "angry"].includes(name) && !(capabilities.leftArm && capabilities.rightArm))
            return "当前模型缺少完整的双臂骨骼，只能播放可用关节。"
        if (["wave", "ponder", "point", "scratch"].includes(name) && !(capabilities.leftArm || capabilities.rightArm))
            return "当前模型缺少手臂骨骼，只能播放头部和表情。"
        if (selectedAction.speech && !capabilities.speech)
            return "当前模型缺少张口表情，预览仍会播放头部和肢体动作。"
        return ""
    }
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}

    FileDialog {
        id: picker
        title: "选择 PMX 角色模型"
        nameFilters: ["PMX 角色模型 (*.pmx *.PMX)"]
        onAccepted: root.importError = root.companion.importAvatar(selectedFile)
    }

    ColumnLayout {
        x: 16
        y: 12
        width: Math.max(0, root.availableWidth - 32)
        spacing: Theme.space12

        Label {
            Layout.fillWidth: true
            text: root.companion.avatarName
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        StatusLabel {
            visible: root.companion.importingAvatar || !root.supports3D
            stateName: root.companion.importingAvatar ? "busy" : "error"
            text: root.companion.importingAvatar ? "正在导入 3D 模型" : "当前图形后端不支持 3D"
        }
        PaperNotice {
            Layout.fillWidth: true
            text: root.importError
            visible: text.length > 0
            stateName: "error"
        }
        RowLayout {
            Layout.fillWidth: true
            PaperButton {
                text: "导入 PMX…"
                primary: true
                enabled: root.supports3D && !root.companion.importingAvatar
                onClicked: {
                    root.importError = ""
                    picker.open()
                }
            }
            PaperButton {
                text: "恢复默认角色"
                enabled: root.companion.customAvatar && !root.companion.importingAvatar
                onClicked: root.companion.restoreAvatar()
            }
        }
        RowLayout {
            Layout.fillWidth: true
            Label { text: "角色大小"; color: Theme.ink }
            PaperChoice {
                id: sizeChoice
                Accessible.name: "角色大小"
                model: [70, 85, 100, 125, 150, 175, 200, 225, 250, 275,
                        root.companion.avatarSizeMaximum]
                currentIndex: model.indexOf(root.companion.avatarSize)
                displayText: root.companion.avatarSize + "%"
                optionSuffix: "%"
                onActivated: root.resizeRequested(model[currentIndex])
            }
            PaperCheck {
                text: "桌宠置顶"
                checked: root.companion.alwaysOnTop
                onToggled: root.companion.alwaysOnTop = checked
            }
            PaperCheck {
                text: "游戏陪玩"
                checked: root.companion.gameCompanionMode
                onToggled: root.companion.gameCompanionMode = checked
            }
        }
        RowLayout {
            Layout.fillWidth: true
            PaperChoice {
                id: motion
                Layout.fillWidth: true
                Accessible.name: "预览动作"
                model: root.actions
                textRole: "name"
            }
            PaperButton {
                text: "预览动作"
                enabled: root.ready && !root.reducedMotion && !!root.selectedAction
                onClicked: root.previewRequested(root.selectedAction)
            }
        }
        PaperNotice {
            Layout.fillWidth: true
            visible: text.length > 0
            text: root.previewNotice
        }
        Label {
            Layout.topMargin: 4
            text: "陪伴状态"
            font.pixelSize: Theme.sectionSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            StatusLabel {
                objectName: "companionMoodLabel"
                stateName: root.companion.companionMood === "concerned" ? "error"
                    : root.companion.companionMood === "curious" ? "busy" : "neutral"
                text: root.companion.companionMoodLabel
            }
            Label {
                objectName: "relationshipLabel"
                Layout.fillWidth: true
                text: "关系 · " + root.companion.relationshipStage + "（" + root.companion.bondPoints + " 点）"
                font.pixelSize: Theme.metaSize
                color: Theme.muted
                elide: Text.ElideRight
            }
        }
        Label {
            Layout.fillWidth: true
            text: root.companion.relationshipStageHint
            wrapMode: Text.Wrap
            font.pixelSize: Theme.metaSize
            color: Theme.muted
        }
        PaperCheck {
            objectName: "autonomousBehaviorCheck"
            text: "允许桌宠按作息自主活动（问候、休息、探索与回想）"
            checked: root.companion.autonomousBehavior
            onToggled: root.companion.autonomousBehavior = checked
        }
        Label {
            Layout.fillWidth: true
            text: root.reducedMotion
                ? "系统已开启「减少动效」：桌宠保持静态姿态，并停用光标跟随与悬浮动画。"
                : "动效跟随系统设置；可在 Windows 设置 → 辅助功能 → 视觉效果 中调整动画效果。"
            wrapMode: Text.Wrap
            font.pixelSize: Theme.metaSize
            color: Theme.muted
            objectName: "reducedMotionHint"
        }
        Label {
            Layout.fillWidth: true
            text: "键盘：聚焦桌宠后方向键移动（按住 Shift 大步移动），回车打开聊天，F1 专注，菜单键打开功能菜单；在任意本应用窗口可按 Ctrl+Alt+C 打开聊天、Ctrl+Alt+F 专注、Ctrl+Alt+M 打开桌宠菜单。"
            wrapMode: Text.Wrap
            font.pixelSize: Theme.metaSize
            color: Theme.muted
            objectName: "keyboardHint"
        }
        Label {
            text: "预设角色"
            font.pixelSize: Theme.sectionSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        GridLayout {
            Layout.fillWidth: true
            columns: root.availableWidth >= 600 ? 3 : 2
            columnSpacing: 8
            rowSpacing: 8
            PaperButton {
                Layout.fillWidth: true
                text: "德蕾琪娜 · 默认"
                selected: root.companion.selectedPreset.length === 0 && !root.companion.customAvatar
                enabled: root.supports3D && !root.companion.importingAvatar
                onClicked: root.companion.selectAvatarPreset("")
            }
            Repeater {
                model: root.companion.avatarPresets
                delegate: PaperButton {
                    required property var modelData
                    Layout.fillWidth: true
                    text: modelData.name
                    selected: root.companion.selectedPreset === modelData.id
                    enabled: root.supports3D && !root.companion.importingAvatar
                    onClicked: root.companion.selectAvatarPreset(modelData.id)
                }
            }
        }
        Item { Layout.preferredHeight: 12 }
    }
}
