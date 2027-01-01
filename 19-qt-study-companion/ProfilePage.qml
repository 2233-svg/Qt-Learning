pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}

    Dialog {
        id: switchConfirmation
        property string profileId: ""
        title: qsTr("切换用户配置")
        anchors.centerIn: Overlay.overlay
        modal: true
        width: Math.min(390, Overlay.overlay ? Overlay.overlay.width - 32 : 390)
        height: Math.min(210, Overlay.overlay ? Overlay.overlay.height - 32 : 210)
        contentItem: Label {
            text: qsTr("桌宠会关闭当前窗口并以「%1」重新打开。当前配置的数据已分别保存在自己的目录中。").arg(switchConfirmation.profileId)
            wrapMode: Text.Wrap
            color: Theme.ink
        }
        standardButtons: Dialog.Cancel | Dialog.Ok
        onAccepted: root.companion.switchProfile(switchConfirmation.profileId)
    }

    ColumnLayout {
        x: 16
        y: 12
        width: Math.max(0, root.availableWidth - 32)
        spacing: Theme.space12

        Label {
            Layout.fillWidth: true
            text: qsTr("用户配置")
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        Label {
            Layout.fillWidth: true
            text: qsTr("每个用户配置独立保存聊天记录、知识库、记忆、技能、设置、语音素材与备份。默认用户继续使用原来的数据位置；命名用户保存到 data/profiles 下的独立目录。")
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperField {
                id: newProfileName
                objectName: "newProfileName"
                Layout.fillWidth: true
                placeholderText: qsTr("新配置名称（英文字母、数字、下划线或连字符）")
                maximumLength: 32
                Accessible.name: placeholderText
            }
            PaperButton {
                objectName: "createProfileButton"
                text: qsTr("创建配置")
                primary: true
                enabled: newProfileName.text.trim().length > 0
                onClicked: {
                    if (root.companion.createProfile(newProfileName.text))
                        newProfileName.clear()
                }
            }
        }
        Label {
            Layout.fillWidth: true
            objectName: "profileStatusLabel"
            visible: text.length > 0
            text: root.companion.profileStatus
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Repeater {
            model: root.companion.profiles
            delegate: Rectangle {
                required property var modelData
                objectName: "profileRow_" + modelData.id
                Layout.fillWidth: true
                implicitHeight: 54
                radius: Theme.radiusCard
                color: Theme.paper
                border.color: modelData.active ? Theme.focus : Theme.edge
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    Label {
                        Layout.fillWidth: true
                        text: modelData.label
                        color: Theme.ink
                        font.weight: modelData.active ? Font.DemiBold : Font.Normal
                    }
                    Label {
                        visible: modelData.active
                        text: qsTr("当前")
                        color: Theme.focus
                    }
                    PaperButton {
                        objectName: "switchProfile_" + modelData.id
                        visible: !modelData.active
                        text: qsTr("切换")
                        onClicked: {
                            switchConfirmation.profileId = modelData.id
                            switchConfirmation.open()
                        }
                    }
                }
            }
        }
        Label {
            Layout.fillWidth: true
            text: qsTr("同一配置同时只能由一个桌宠实例使用。切换前请结束正在进行的聊天、资料导入与后台任务；切换过程中不会移动或合并默认用户的数据。")
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Item { Layout.preferredHeight: 12 }
    }
}
