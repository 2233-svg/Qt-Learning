pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
import QtQuick.Window

Dialog {
    id: dialog
    required property StudyCompanion companion
    required property Window owner
    signal submitted(string initialText)
    title: qsTr("看图提问")
    anchors.centerIn: Overlay.overlay
    width: Math.min(590, owner.width - 32)
    modal: true
    padding: Theme.space16
    focus: true
    property var images: []
    property var screens: []
    property string initialText: ""
    property string errorMessage: ""
    property bool capturing: false
    property int captureScreen: 0

    function present(text) {
        initialText = text
        question.text = text
        images = []
        errorMessage = ""
        screens = Array.from(companion.visionScreens())
        screenChoice.currentIndex = Math.max(0, companion.visionScreenIndex(owner))
        open()
    }

    function add(urls) {
        const next = images.slice()
        let omitted = false
        for (const url of urls) {
            if (next.some(item => String(item) === String(url)))
                continue
            if (next.length >= 4) {
                omitted = true
                break
            }
            next.push(url)
        }
        images = next
        errorMessage = omitted ? qsTr("一轮可以加载最多四张图片。") : ""
    }

    function takeScreenshot() {
        captureScreen = screenChoice.currentIndex
        capturing = true
        close()
        owner.hide()
        captureTimer.restart()
    }

    onOpened: question.forceActiveFocus()
    onClosed: {
        if (!capturing) {
            images = []
            companion.clearVisionScreenshots()
        }
    }

    background: Rectangle { color: Theme.white; border.color: Theme.controlEdge; radius: Theme.radiusCard }
    Overlay.modal: Rectangle { color: Theme.overlay }

    FileDialog {
        id: imageFiles
        title: qsTr("选择要提问的图片")
        fileMode: FileDialog.OpenFiles
        nameFilters: [qsTr("图片 (*.png *.jpg *.jpeg *.webp *.bmp)")]
        onAccepted: dialog.add(selectedFiles)
    }

    Timer {
        id: captureTimer
        interval: 280
        onTriggered: {
            const captured = dialog.companion.captureVisionScreen(dialog.captureScreen)
            if (String(captured).length > 0)
                dialog.add([captured])
            else
                dialog.errorMessage = qsTr("无法截取所选屏幕。可重新截图或选择本机图片。")
            dialog.owner.show()
            dialog.owner.raise()
            dialog.owner.requestActivate()
            dialog.open()
            dialog.capturing = false
        }
    }

    contentItem: ColumnLayout {
        spacing: Theme.space8
        RowLayout {
            Layout.fillWidth: true
            PaperButton {
                text: qsTr("添加图片")
                enabled: dialog.images.length < 4
                onClicked: imageFiles.open()
            }
            Item { Layout.fillWidth: true }
            PaperChoice {
                id: screenChoice
                model: dialog.screens
                Layout.preferredWidth: 148
                accessibleLabel: qsTr("选择要截取的屏幕")
            }
            PaperButton {
                text: qsTr("截取屏幕")
                enabled: screenChoice.currentIndex >= 0 && dialog.images.length < 4
                onClicked: dialog.takeScreenshot()
            }
        }

        RowLayout {
            Layout.fillWidth: true
            visible: dialog.images.length > 0
            Repeater {
                model: dialog.images
                delegate: ColumnLayout {
                    id: tile
                    required property int index
                    required property url modelData
                    Layout.fillWidth: true
                    Image {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 80
                        source: tile.modelData
                        sourceSize: Qt.size(200, 120)
                        fillMode: Image.PreserveAspectFit
                        cache: false
                        asynchronous: true
                        Accessible.name: qsTr("第 %1 张图片预览").arg(tile.index + 1)
                    }
                    PaperButton {
                        Layout.alignment: Qt.AlignHCenter
                        compact: true
                        quiet: true
                        text: qsTr("移除")
                        accessibleLabel: qsTr("移除第 %1 张图片").arg(tile.index + 1)
                        onClicked: {
                            const next = dialog.images.slice()
                            next.splice(tile.index, 1)
                            dialog.images = next
                        }
                    }
                }
            }
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.preferredHeight: 94
            ScrollBar.vertical: PaperScrollBar {}
            TextArea {
                id: question
                placeholderText: qsTr("想问图片里的什么？留空则请模型解释图片")
                Accessible.name: qsTr("图片问题")
                color: Theme.ink
                placeholderTextColor: Theme.weak
                wrapMode: TextEdit.Wrap
                selectByMouse: true
                background: Rectangle { color: Theme.paper; border.color: Theme.controlEdge; radius: Theme.radiusSmall }
            }
        }

        PaperNotice {
            Layout.fillWidth: true
            text: dialog.companion.configured
                ? (dialog.companion.modelDestinationLocal ? qsTr("发送到本机模型") : qsTr("发送到远程模型"))
                    + "\n" + dialog.companion.modelDestination
                : qsTr("请先在模型设置中配置支持图片输入的模型。")
        }
        PaperNotice {
            Layout.fillWidth: true
            visible: text.length > 0
            text: dialog.errorMessage
            stateName: "error"
        }
        RowLayout {
            Layout.alignment: Qt.AlignRight
            PaperButton { text: qsTr("取消"); onClicked: dialog.close() }
            PaperButton {
                primary: true
                text: qsTr("发送图片提问")
                enabled: dialog.images.length > 0 && dialog.companion.configured && !dialog.companion.chatBlocked
                    && question.length <= 3900
                onClicked: {
                    if (dialog.companion.sendVisionQuestion(question.text, dialog.images, dialog.companion.modelDestination)) {
                        dialog.submitted(dialog.initialText)
                        dialog.close()
                    } else {
                        dialog.errorMessage = qsTr("无法发送图片，请确认模型和当前对话状态。")
                    }
                }
            }
        }
    }
}
