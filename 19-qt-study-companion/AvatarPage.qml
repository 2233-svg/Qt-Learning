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
    signal resizeRequested(int percent)
    signal previewRequested(var action)
    property string importError: ""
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
                model: [70, 85, 100, 125, 150, 175]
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
                enabled: root.ready && motion.currentIndex >= 0
                onClicked: root.previewRequested(root.actions[motion.currentIndex])
            }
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
