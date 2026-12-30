pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: settingsWindow
    required property StudyCompanion companion

    objectName: "settingsWindow"
    property bool shown: false
    property string savedStatus: ""
    readonly property bool hasKeyForAddress: companion.hasApiKey
        && companion.isCurrentModelAddress(address.text)
    readonly property var effortValues: ["auto", "none", "low", "medium", "high", "max"]
    readonly property var effortLabels: [
        "自动（沿用服务默认）",
        "关闭",
        "低",
        "中",
        "高",
        "最高"
    ]

    function effortIndex(value) {
        const index = effortValues.indexOf(value)
        return index >= 0 ? index : 0
    }

    function selectedEffort() {
        const index = effortSelector.currentIndex
        return index >= 0 && index < effortValues.length ? effortValues[index] : "auto"
    }

    function loadProvider(index) {
        const provider = companion.modelProviderAt(index)
        if (!provider.name)
            return
        providerName.text = provider.name
        address.text = provider.baseUrl
        modelName.text = provider.model
        protocol.currentIndex = provider.baseUrl.replace(/\/+$/, "").endsWith("/responses") ? 1 : 0
        apiKey.clear()
        discardKey.checked = false
        error.text = ""
    }

    onShownChanged: {
        apiKey.clear()
        discardKey.checked = false
        if (shown) {
            address.text = companion.baseUrl
            protocol.currentIndex = companion.baseUrl.replace(/\/+$/, "").endsWith("/responses") ? 1 : 0
            providerName.clear()
            savedProviders.currentIndex = -1
            modelName.text = companion.model
            persona.text = companion.persona
            effortSelector.currentIndex = effortIndex(companion.reasoningEffort)
            showReasoning.checked = companion.showReasoning
            error.text = ""
            savedStatus = ""
        } else {
            sources.close()
        }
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
        anchors.margins: 18
        spacing: 10

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2
            Text {
                text: "模型与推理设置"
                color: Theme.ink
                font.pixelSize: 21
                font.weight: Font.DemiBold
            }
            Text {
                Layout.fillWidth: true
                text: "连接模型服务、调整思考强度，并设置当前角色的说话方式。"
                color: Theme.muted
                font.pixelSize: 12
                wrapMode: Text.Wrap
            }
        }

        ScrollView {
            id: settingsScroll
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
            contentWidth: availableWidth

            ColumnLayout {
                width: settingsScroll.availableWidth - 8
                spacing: 14

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: connectionContent.implicitHeight + 30
                    radius: 11
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: connectionContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 7

                        Text {
                            text: "模型连接"
                            color: Theme.ink
                            font.pixelSize: 16
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "供应商名称"
                            color: Theme.ink
                            font.pixelSize: 13
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 6
                            PaperField {
                                id: providerName
                                Layout.fillWidth: true
                                maximumLength: 80
                                placeholderText: "例如 My Relay"
                            }
                            ComboBox {
                                id: savedProviders
                                Layout.preferredWidth: 176
                                Layout.maximumWidth: 176
                                implicitHeight: 36
                                textRole: "name"
                                model: settingsWindow.companion.modelProviders
                                displayText: currentIndex < 0 ? "已保存的供应商" : currentText
                                onActivated: function(index) { settingsWindow.loadProvider(index) }
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "接口地址"
                            color: Theme.ink
                            font.pixelSize: 13
                        }
                        PaperField {
                            id: address
                            objectName: "modelAddress"
                            Accessible.name: "接口地址"
                            Layout.fillWidth: true
                            maximumLength: 2048
                            placeholderText: "https://api.example.com/v1"
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "接口协议"
                            color: Theme.ink
                            font.pixelSize: 13
                        }
                        ComboBox {
                            id: protocol
                            objectName: "modelProtocol"
                            Layout.fillWidth: true
                            implicitHeight: 36
                            model: ["OpenAI 兼容 · Chat Completions", "OpenAI · Responses"]
                            currentIndex: 0
                            onActivated: function(index) {
                                var value = address.text.trim().replace(/\/+$/, "")
                                value = value.replace(/\/(chat\/completions|responses)$/, "")
                                address.text = index === 1 ? value + "/responses" : value
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "Chat Completions 适用于 OpenAI 兼容服务。Responses 请填写支持该接口的地址。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: 12
                        }
                        Text {
                            Layout.topMargin: 3
                            text: "模型名称"
                            color: Theme.ink
                            font.pixelSize: 13
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 6
                            PaperField {
                                id: modelName
                                objectName: "modelName"
                                Accessible.name: "模型名称"
                                Layout.fillWidth: true
                                maximumLength: 200
                                placeholderText: "模型 ID，例如 gpt-4o-mini"
                            }
                            PaperButton {
                                compact: true
                                text: settingsWindow.companion.modelOperationBusy ? "获取中…" : "获取模型"
                                enabled: !settingsWindow.companion.modelOperationBusy
                                onClicked: settingsWindow.companion.fetchAvailableModels(
                                    address.text, apiKey.text)
                            }
                            PaperButton {
                                compact: true
                                text: settingsWindow.companion.modelOperationBusy ? "测试中…" : "测试连接"
                                enabled: !settingsWindow.companion.modelOperationBusy
                                onClicked: settingsWindow.companion.testModelConnection(
                                    address.text, modelName.text, apiKey.text)
                            }
                        }
                        ComboBox {
                            id: availableModels
                            Layout.fillWidth: true
                            visible: settingsWindow.companion.availableModels.length > 0
                            implicitHeight: 34
                            model: settingsWindow.companion.availableModels
                            displayText: "选择服务返回的模型 ID"
                            onActivated: function(index) {
                                const models = settingsWindow.companion.availableModels
                                if (index >= 0 && index < models.length)
                                    modelName.text = models[index]
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            visible: settingsWindow.companion.modelOperationStatus.length > 0
                            text: settingsWindow.companion.modelOperationStatus
                            color: text.startsWith("连接成功") || text.startsWith("已获取")
                                ? Theme.muted : Theme.error
                            font.pixelSize: 12
                            wrapMode: Text.Wrap
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Item { Layout.fillWidth: true }
                            PaperButton {
                                compact: true
                                text: "保存供应商"
                                enabled: !settingsWindow.companion.modelOperationBusy
                                onClicked: {
                                    error.text = settingsWindow.companion.saveModelProvider(
                                        providerName.text, address.text, modelName.text)
                                    if (error.text.length === 0) {
                                        const providers = settingsWindow.companion.modelProviders
                                        for (let index = 0; index < providers.length; ++index) {
                                            if (providers[index].name.toLowerCase()
                                                === providerName.text.trim().toLowerCase()) {
                                                savedProviders.currentIndex = index
                                                break
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        Text {
                            Layout.topMargin: 3
                            text: "API Key"
                            color: Theme.ink
                            font.pixelSize: 13
                        }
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
                                : "Key 只在本次运行有效。")
                                + "专注结束后，学习目标会发给已配置的模型用于复盘。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: 12
                            lineHeight: 1.15
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: reasoningContent.implicitHeight + 30
                    radius: 11
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: reasoningContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 8

                        Text {
                            text: "生成与推理"
                            color: Theme.ink
                            font.pixelSize: 16
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "推理强度"
                            color: Theme.ink
                            font.pixelSize: 13
                        }
                        ComboBox {
                            id: effortSelector
                            objectName: "reasoningEffortSelector"
                            Accessible.name: "推理强度"
                            Layout.fillWidth: true
                            implicitHeight: 38
                            model: settingsWindow.effortLabels
                            currentIndex: 0
                            font.pixelSize: 13
                            background: Rectangle {
                                radius: 7
                                color: Theme.white
                                border.color: effortSelector.activeFocus
                                    ? "#A77B35" : Theme.edge
                            }
                            contentItem: Text {
                                leftPadding: 10
                                rightPadding: 34
                                text: effortSelector.displayText
                                color: Theme.ink
                                font: effortSelector.font
                                verticalAlignment: Text.AlignVCenter
                                elide: Text.ElideRight
                            }
                            indicator: Text {
                                x: effortSelector.width - width - 12
                                y: (effortSelector.height - height) / 2
                                text: "▾"
                                color: Theme.muted
                                font.pixelSize: 14
                            }
                            delegate: ItemDelegate {
                                required property var modelData
                                required property int index
                                width: effortSelector.width
                                highlighted: effortSelector.highlightedIndex === index
                                text: modelData
                                font.pixelSize: 13
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "自动会沿用服务默认。使用 Numes 的 DeepSeek 免费模型时，"
                                + "选择“中 / 高 / 最高”才会显式开启并返回思考过程。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: 12
                            lineHeight: 1.15
                        }
                        CheckBox {
                            id: showReasoning
                            objectName: "showReasoningToggle"
                            text: "显示思考过程"
                            checked: settingsWindow.companion.showReasoning
                        }
                        Text {
                            Layout.fillWidth: true
                            Layout.leftMargin: 26
                            text: "仅展示模型实际返回的思考内容；关闭后仍可正常对话，"
                                + "历史消息中的思考也会隐藏。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: 12
                            lineHeight: 1.15
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: personaContent.implicitHeight + 30
                    radius: 11
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: personaContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 8

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 7
                            Text {
                                text: "角色设定"
                                color: Theme.ink
                                font.pixelSize: 16
                                font.weight: Font.DemiBold
                            }
                            Item { Layout.fillWidth: true }
                            PaperButton {
                                compact: true
                                quiet: true
                                text: "设定来源"
                                visible: settingsWindow.companion.characterSources.length > 0
                                onClicked: sources.open()
                            }
                            PaperButton {
                                compact: true
                                quiet: true
                                text: "恢复设定"
                                onClicked: persona.text = settingsWindow.companion.defaultPersona
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 166
                            radius: 8
                            color: Theme.paper
                            border.color: persona.activeFocus ? "#A77B35" : Theme.edge
                            ScrollView {
                                anchors.fill: parent
                                anchors.margins: 1
                                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                                TextArea {
                                    id: persona
                                    objectName: "personaField"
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
                    }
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
            Label { text: settingsWindow.savedStatus; color: Theme.success; visible: text.length > 0 }
            PaperButton {
                objectName: "saveModelButton"
                text: "保存"
                primary: true
                onClicked: {
                    error.text = settingsWindow.companion.saveModel(
                        address.text,
                        modelName.text,
                        apiKey.text,
                        discardKey.visible && discardKey.checked,
                        persona.text,
                        settingsWindow.selectedEffort(),
                        showReasoning.checked)
                    if (error.text.length === 0) {
                        apiKey.clear()
                        discardKey.checked = false
                        settingsWindow.savedStatus = "设置已保存"
                    } else {
                        settingsWindow.savedStatus = ""
                    }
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
