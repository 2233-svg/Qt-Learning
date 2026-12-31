pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    property string selectedId: ""
    property string notice: ""
    property bool error: false
    readonly property var entries: companion.promptLibrary
    readonly property var choices: entries.map(entry => ({
        id: entry.id, label: (entry.enabled ? "已启用 · " : "已停用 · ") + entry.title
    }))
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}
    objectName: "promptLibrary"

    function select(entry) {
        selectedId = entry ? entry.id : ""
        promptName.text = entry ? entry.title : ""
        promptBody.text = entry ? entry.body : ""
        promptEnabled.checked = entry ? entry.enabled : true
        notice = ""
    }

    function save() {
        const existing = selectedId
        const issue = companion.savePrompt(selectedId, promptName.text, promptBody.text, promptEnabled.checked)
        error = issue.length > 0
        if (error) {
            notice = issue
            return
        }
        select(existing ? entries.find(entry => entry.id === existing) : entries[entries.length - 1])
        notice = "已保存。启用的规范会从下一条模型对话开始生效。"
    }

    FileDialog {
        id: picker
        title: "导入文本提示词"
        fileMode: FileDialog.OpenFiles
        nameFilters: ["提示词文件 (*.txt *.md *.markdown *.rst)"]
        onAccepted: {
            const issue = root.companion.importPrompts(Array.from(selectedFiles))
            root.error = issue.length > 0
            if (!root.error)
                root.select(root.entries[root.entries.length - 1])
            root.notice = issue || "已导入到仓库。检查内容后，勾选「启用此提示词」并保存。"
        }
    }

    PaperDialog {
        id: removeDialog
        title: "删除这条提示词？"
        acceptLabel: "删除"
        destructive: true
        implicitHeight: 190
        contentItem: PaperNotice { text: "删除后，这条规范将从仓库移除。" }
        onAccepted: {
            const issue = root.companion.removePrompt(root.selectedId)
            root.error = issue.length > 0
            if (!root.error)
                root.select(null)
            root.notice = issue || "已删除提示词。"
        }
    }

    ColumnLayout {
        x: Theme.space16
        y: Theme.space16
        width: Math.max(0, root.availableWidth - 2 * Theme.space16)
        spacing: Theme.space12

        Label {
            text: "提示词仓库"
            color: Theme.ink
            font.pixelSize: Theme.sectionSize
            font.weight: Font.DemiBold
        }
        PaperNotice {
            Layout.fillWidth: true
            text: "在这里写下回答风格、学习规则或项目规范。保存后会在后续模型对话中复用，库内资料检索继续按来源核对。"
        }
        Flow {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperButton {
                text: "新增提示词"
                objectName: "newPromptButton"
                onClicked: {
                    root.select(null)
                    promptName.forceActiveFocus()
                }
            }
            PaperButton {
                text: "从文件导入"
                onClicked: picker.open()
            }
        }
        PaperChoice {
            id: choice
            Layout.fillWidth: true
            visible: root.entries.length > 0
            model: root.choices
            textRole: "label"
            valueRole: "id"
            currentIndex: root.choices.findIndex(entry => entry.id === root.selectedId)
            displayText: currentIndex < 0 ? "选择已保存的提示词" : currentText
            accessibleLabel: "选择已保存的提示词"
            onActivated: {
                root.select(root.entries.find(entry => entry.id === choice.currentValue))
                currentIndex = Qt.binding(() => root.choices.findIndex(entry => entry.id === root.selectedId))
            }
        }
        PaperField {
            id: promptName
            objectName: "promptTitle"
            Layout.fillWidth: true
            placeholderText: "名称，例如：我的学习规范"
            Accessible.name: "提示词名称"
            maximumLength: 100
        }
        ScrollView {
            Layout.fillWidth: true
            Layout.preferredHeight: 224
            contentWidth: availableWidth
            clip: true
            ScrollBar.vertical: PaperScrollBar {}
            TextArea {
                id: promptBody
                objectName: "promptBody"
                color: Theme.ink
                placeholderText: "在这里手动输入或粘贴你的规范"
                padding: Theme.space12
                selectByMouse: true
                wrapMode: TextEdit.Wrap
                textFormat: TextEdit.PlainText
                Accessible.name: "提示词正文"
                background: Rectangle {
                    color: Theme.white
                    radius: Theme.radiusSmall
                    border.width: promptBody.activeFocus ? 2 : 1
                    border.color: promptBody.activeFocus ? Theme.focus : Theme.controlEdge
                }
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperCheck {
                id: promptEnabled
                text: "启用此提示词"
                checked: true
            }
            Item { Layout.fillWidth: true }
            PaperButton {
                text: "删除…"
                visible: root.selectedId.length > 0
                danger: true
                onClicked: removeDialog.open()
            }
            PaperButton {
                text: "保存提示词"
                objectName: "savePromptButton"
                primary: true
                enabled: promptName.text.trim().length > 0 && promptBody.text.trim().length > 0
                onClicked: root.save()
            }
        }
        PaperCheck {
            id: sharePrompts
            visible: root.companion.modelDestination.length > 0 && !root.companion.modelDestinationLocal
            checked: root.companion.promptLibraryRemoteAllowed
            text: "允许当前非本机模型读取已启用的规范"
            onToggled: {
                const issue = root.companion.setPromptLibraryRemoteAllowed(checked)
                if (issue.length) {
                    root.notice = issue
                    root.error = true
                }
                checked = Qt.binding(() => root.companion.promptLibraryRemoteAllowed)
            }
        }
        PaperNotice {
            Layout.fillWidth: true
            visible: sharePrompts.visible
            text: "当前模型地址  " + root.companion.modelDestination
        }
        PaperNotice {
            Layout.fillWidth: true
            visible: root.notice.length > 0
            text: root.notice
            stateName: root.error ? "error" : "done"
        }
        Item { Layout.preferredHeight: Theme.space16 }
    }
}
