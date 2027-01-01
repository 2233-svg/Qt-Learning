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

    ColumnLayout {
        x: 16
        y: 12
        width: Math.max(0, root.availableWidth - 32)
        spacing: Theme.space12

        Label {
            Layout.fillWidth: true
            text: "技能"
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        Label {
            Layout.fillWidth: true
            text: "技能是只包含说明文字的 Markdown 文件（SKILL.md，支持开头的 name 与 description 字段）。启用的技能会作为额外参考随对话发送给模型；这里不会运行任何代码。"
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperButton {
                objectName: "installSkillFileButton"
                text: "安装技能文件…"
                primary: true
                onClicked: root.companion.installSkillFile()
            }
            PaperButton {
                objectName: "installSkillFolderButton"
                text: "安装技能文件夹…"
                onClicked: root.companion.installSkillFolder()
            }
        }
        Label {
            Layout.fillWidth: true
            objectName: "skillStatusLabel"
            visible: text.length > 0
            text: root.companion.skillStatus
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Label {
            Layout.fillWidth: true
            visible: root.companion.skills.length === 0
            text: "还没有安装技能。"
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Repeater {
            model: root.companion.skills
            delegate: Rectangle {
                required property var modelData
                Layout.fillWidth: true
                implicitHeight: column.implicitHeight + 20
                radius: Theme.radiusCard
                color: Theme.paper
                border.color: Theme.edge
                ColumnLayout {
                    id: column
                    x: 12
                    y: 10
                    width: parent.width - 24
                    spacing: 4
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: Theme.space8
                        Label {
                            Layout.fillWidth: true
                            text: modelData.name
                            font.weight: Font.DemiBold
                            color: Theme.ink
                            elide: Text.ElideRight
                        }
                        PaperCheck {
                            objectName: "skillEnabled_" + modelData.id
                            text: "启用"
                            checked: modelData.enabled
                            onToggled: root.companion.setSkillEnabled(modelData.id, checked)
                        }
                        PaperButton {
                            objectName: "skillRemove_" + modelData.id
                            text: "移除"
                            onClicked: root.companion.removeSkill(modelData.id)
                        }
                    }
                    Label {
                        Layout.fillWidth: true
                        visible: modelData.description.length > 0
                        text: modelData.description
                        wrapMode: Text.Wrap
                        color: Theme.muted
                        font.pixelSize: Theme.metaSize
                    }
                    Label {
                        Layout.fillWidth: true
                        text: "内容 " + Math.max(0.1, Math.round(modelData.size / 1024 * 10) / 10) + " KB"
                        color: Theme.muted
                        font.pixelSize: Theme.metaSize
                    }
                }
            }
        }
        Item { Layout.preferredHeight: 12 }
    }
}
