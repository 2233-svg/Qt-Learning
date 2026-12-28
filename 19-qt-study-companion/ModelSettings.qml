import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: settingsWindow
    required property StudyCompanion companion

    objectName: "settingsWindow"
    title: companion.characterName + " · 模型设置"
    width: 482
    height: 545
    minimumWidth: 410
    minimumHeight: 490
    color: Theme.paper
    readonly property bool hasKeyForAddress: companion.hasApiKey
        && companion.isCurrentModelAddress(address.text)

    function present() {
        if (!visible) {
            address.text = companion.baseUrl
            modelName.text = companion.model
            apiKey.clear()
            persona.text = companion.persona
            discardKey.checked = false
            error.text = ""
        }
        show()
        raise()
        requestActivate()
        address.forceActiveFocus()
    }

    onVisibleChanged: {
        if (!visible)
            apiKey.clear()
    }

    Connections {
        target: settingsWindow.companion
        function onCharacterChanged() {
            persona.text = settingsWindow.companion.persona
            sources.close()
            error.text = ""
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 9

        Text {
            text: "模型连接"
            color: Theme.ink
            font.pixelSize: 21
            font.weight: Font.DemiBold
        }
        Text { text: "API 地址"; color: Theme.ink; font.pixelSize: 13 }
        PaperField {
            id: address
            objectName: "modelAddress"
            Accessible.name: "API 地址"
            Layout.fillWidth: true
            maximumLength: 2048
            placeholderText: "http://127.0.0.1:11434/v1"
        }
        Text {
            Layout.fillWidth: true
            text: "Responses 接口请填写以 /responses 结尾的完整地址。"
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: 12
        }
        Text { text: "模型名称"; color: Theme.ink; font.pixelSize: 13 }
        PaperField {
            id: modelName
            objectName: "modelName"
            Accessible.name: "模型名称"
            Layout.fillWidth: true
            maximumLength: 200
            placeholderText: "与模型服务中的名称一致"
        }
        Text { text: "API Key"; color: Theme.ink; font.pixelSize: 13 }
        PaperField {
            id: apiKey
            objectName: "modelKey"
            Accessible.name: "API Key"
            Layout.fillWidth: true
            maximumLength: 4096
            echoMode: TextInput.Password
            placeholderText: settingsWindow.hasKeyForAddress
                ? "当前地址已有 Key，留空保留" : "本地模型可以留空"
        }
        CheckBox {
            id: discardKey
            text: "移除此地址的 Key"
            visible: settingsWindow.hasKeyForAddress && apiKey.text.length === 0
        }
        Text {
            Layout.fillWidth: true
            text: (settingsWindow.companion.localKeyStorage
                ? "Key 按接口地址保存在当前 Windows 用户的本机凭据管理器中。"
                : "Key 只在本次运行有效。") + "专注结束后，学习目标会发给已配置的模型用于复盘。"
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: 12
        }

        RowLayout {
            Layout.fillWidth: true
            Text { text: "角色设定"; color: Theme.ink; font.pixelSize: 13 }
            Item { Layout.fillWidth: true }
            PaperButton {
                text: "设定来源"
                visible: settingsWindow.companion.characterSources.length > 0
                onClicked: sources.open()
            }
            PaperButton {
                text: "恢复设定"
                onClicked: persona.text = settingsWindow.companion.defaultPersona
            }
        }
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumHeight: 66
            radius: 8
            color: Theme.white
            border.color: persona.activeFocus ? "#A77B35" : Theme.edge
            ScrollView {
                anchors.fill: parent
                anchors.margins: 1
                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                TextArea {
                    id: persona
                    Accessible.name: "角色设定"
                    color: Theme.ink
                    font.pixelSize: 13
                    padding: 9
                    wrapMode: TextEdit.Wrap
                    textFormat: TextEdit.PlainText
                    selectByMouse: true
                    background: null
                }
            }
        }
        Text {
            id: error
            Layout.fillWidth: true
            visible: text.length > 0
            color: Theme.error
            font.pixelSize: 12
            textFormat: Text.PlainText
            wrapMode: Text.Wrap
        }
        RowLayout {
            Layout.fillWidth: true
            Item { Layout.fillWidth: true }
            PaperButton { text: "关闭"; onClicked: settingsWindow.close() }
            PaperButton {
                objectName: "saveModelButton"
                text: "保存"
                primary: true
                onClicked: {
                    error.text = settingsWindow.companion.saveModel(address.text, modelName.text,
                                                                   apiKey.text, discardKey.visible && discardKey.checked,
                                                                   persona.text)
                    if (error.text.length === 0)
                        settingsWindow.close()
                }
            }
        }
    }

    Popup {
        id: sources
        anchors.centerIn: Overlay.overlay
        width: Math.min(settingsWindow.width - 36, 390)
        padding: 14
        modal: true
        background: Rectangle {
            radius: 8
            color: Theme.paper
            border.color: Theme.edge
        }
        contentItem: ColumnLayout {
            Text {
                text: settingsWindow.companion.characterName
                color: Theme.ink
                font.pixelSize: 18
                font.bold: true
            }
            Repeater {
                model: settingsWindow.companion.characterSources
                delegate: Button {
                    id: sourceLink
                    required property var modelData
                    Layout.fillWidth: true
                    text: modelData.title
                    contentItem: Text {
                        text: sourceLink.text
                        textFormat: Text.PlainText
                        wrapMode: Text.Wrap
                        color: Theme.ink
                        font.pixelSize: 13
                    }
                    onClicked: Qt.openUrlExternally(modelData.url)
                }
            }
            PaperButton { text: "关闭"; Layout.alignment: Qt.AlignRight; onClicked: sources.close() }
        }
    }
}
