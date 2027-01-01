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
    property string routeStatus: ""
    property string budgetStatus: ""
    readonly property var providerNames: Array.from(companion.modelProviders).map(function(provider) {
        return String(provider.name || "")
    }).filter(function(name) { return name.length > 0 })
    readonly property var routeOptions: ["当前模型（默认）"].concat(providerNames)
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

    function routeSelection(index) {
        return index > 0 && index <= providerNames.length ? providerNames[index - 1] : ""
    }

    function routeOptionIndex(name) {
        const index = providerNames.indexOf(String(name || ""))
        return index >= 0 ? index + 1 : 0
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
            routeStatus = ""
            budgetStatus = ""
            dailyBudget.text = String(companion.dailyTokenBudget)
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
        anchors.margins: Theme.space16
        spacing: Theme.space12

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.space4
            Text {
                text: "模型与推理设置"
                color: Theme.ink
                font.pixelSize: Theme.sectionSize
                font.weight: Font.DemiBold
            }
            Text {
                Layout.fillWidth: true
                text: "连接模型服务、调整思考强度，并设置当前角色的说话方式。"
                color: Theme.muted
                font.pixelSize: Theme.metaSize
                wrapMode: Text.Wrap
            }
        }

        ScrollView {
            id: settingsScroll
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
            ScrollBar.vertical: PaperScrollBar {}
            contentWidth: availableWidth

            ColumnLayout {
                width: settingsScroll.availableWidth - 8
                spacing: Theme.space12

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: connectionContent.implicitHeight + 30
                    radius: Theme.radiusCard
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: connectionContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: Theme.space8

                        Text {
                            text: "模型连接"
                            color: Theme.ink
                            font.pixelSize: Theme.sectionSize
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "供应商名称"
                            color: Theme.ink
                            font.pixelSize: Theme.bodySize
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: Theme.space8
                            PaperField {
                                id: providerName
                                Accessible.name: "供应商名称"
                                Layout.fillWidth: true
                                maximumLength: 80
                                placeholderText: "例如 My Relay"
                            }
                            PaperChoice {
                                id: savedProviders
                                Layout.preferredWidth: 176
                                Layout.maximumWidth: 176
                                accessibleLabel: "已保存的供应商"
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
                            font.pixelSize: Theme.bodySize
                        }
                        PaperField {
                            id: address
                            objectName: "modelAddress"
                            Accessible.name: "接口地址"
                            invalid: error.text.startsWith("请输入有效的 HTTP") || error.text.startsWith("请填写有效的 HTTP")
                            Layout.fillWidth: true
                            maximumLength: 2048
                            placeholderText: "https://api.example.com/v1"
                            onTextEdited: if (invalid) error.text = ""
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "接口协议"
                            color: Theme.ink
                            font.pixelSize: Theme.bodySize
                        }
                        PaperChoice {
                            id: protocol
                            objectName: "modelProtocol"
                            Layout.fillWidth: true
                            accessibleLabel: "接口协议"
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
                            font.pixelSize: Theme.metaSize
                        }
                        Text {
                            Layout.topMargin: 3
                            text: "模型名称"
                            color: Theme.ink
                            font.pixelSize: Theme.bodySize
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: Theme.space8
                            PaperField {
                                id: modelName
                                objectName: "modelName"
                                Accessible.name: "模型名称"
                                invalid: error.text.startsWith("请填写模型名称")
                                Layout.fillWidth: true
                                maximumLength: 200
                                placeholderText: "模型 ID，例如 gpt-4o-mini"
                                onTextEdited: if (invalid) error.text = ""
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
                        PaperChoice {
                            id: availableModels
                            Layout.fillWidth: true
                            visible: settingsWindow.companion.availableModels.length > 0
                            model: settingsWindow.companion.availableModels
                            displayText: "选择服务返回的模型 ID"
                            onActivated: function(index) {
                                const models = settingsWindow.companion.availableModels
                                if (index >= 0 && index < models.length)
                                    modelName.text = models[index]
                            }
                        }
                        PaperNotice {
                            Layout.fillWidth: true
                            visible: settingsWindow.companion.modelOperationStatus.length > 0
                            text: settingsWindow.companion.modelOperationStatus
                            stateName: settingsWindow.companion.modelOperationBusy ? "busy"
                                : text.startsWith("连接成功") || text.startsWith("已获取") ? "done" : "error"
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
                            font.pixelSize: Theme.bodySize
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
                        PaperCheck {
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
                            font.pixelSize: Theme.metaSize
                            lineHeight: 1.15
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: reasoningContent.implicitHeight + 30
                    radius: Theme.radiusCard
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: reasoningContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: Theme.space8

                        Text {
                            text: "生成与推理"
                            color: Theme.ink
                            font.pixelSize: Theme.sectionSize
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "推理强度"
                            color: Theme.ink
                            font.pixelSize: Theme.bodySize
                        }
                        PaperChoice {
                            id: effortSelector
                            objectName: "reasoningEffortSelector"
                            Accessible.name: "推理强度"
                            Layout.fillWidth: true
                            model: settingsWindow.effortLabels
                            currentIndex: 0
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "自动会沿用服务默认。使用 Numes 的 DeepSeek 免费模型时，"
                                + "选择“中 / 高 / 最高”才会显式开启并返回思考过程。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: Theme.metaSize
                            lineHeight: 1.15
                        }
                        PaperCheck {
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
                            font.pixelSize: Theme.metaSize
                            lineHeight: 1.15
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: routingContent.implicitHeight + 30
                    radius: Theme.radiusCard
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: routingContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: Theme.space8

                        Text {
                            text: "任务路由与失败回退"
                            color: Theme.ink
                            font.pixelSize: Theme.sectionSize
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "不同任务可使用不同供应商。每个任务先尝试主模型，再尝试备用模型，仍失败时回退到当前模型。"
                                + "未选择的项保持默认。供应商复用这里保存的连接和本机凭据。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: Theme.metaSize
                            lineHeight: 1.15
                        }
                        Repeater {
                            model: settingsWindow.companion.modelRouting
                            delegate: ColumnLayout {
                                id: routeRow
                                required property var modelData
                                required property int index
                                Layout.fillWidth: true
                                spacing: Theme.space4

                                Text {
                                    text: routeRow.modelData.label || ""
                                    color: Theme.ink
                                    font.pixelSize: Theme.bodySize
                                    font.weight: Font.DemiBold
                                }
                                RowLayout {
                                    Layout.fillWidth: true
                                    spacing: Theme.space8
                                    PaperChoice {
                                        id: primaryChoice
                                        objectName: "route_" + routeRow.modelData.key + "_primary"
                                        Layout.fillWidth: true
                                        accessibleLabel: (routeRow.modelData.label || "") + "主模型"
                                        model: settingsWindow.routeOptions
                                        currentIndex: settingsWindow.routeOptionIndex(routeRow.modelData.primary)
                                        onActivated: function(index) {
                                            const result = settingsWindow.companion.setModelRoute(
                                                routeRow.modelData.key,
                                                settingsWindow.routeSelection(index),
                                                settingsWindow.routeSelection(fallbackChoice.currentIndex))
                                            settingsWindow.routeStatus = result || "路由已保存"
                                        }
                                    }
                                    PaperChoice {
                                        id: fallbackChoice
                                        objectName: "route_" + routeRow.modelData.key + "_fallback"
                                        Layout.fillWidth: true
                                        accessibleLabel: (routeRow.modelData.label || "") + "备用模型"
                                        model: settingsWindow.routeOptions
                                        currentIndex: settingsWindow.routeOptionIndex(routeRow.modelData.fallback)
                                        onActivated: function(index) {
                                            const result = settingsWindow.companion.setModelRoute(
                                                routeRow.modelData.key,
                                                settingsWindow.routeSelection(primaryChoice.currentIndex),
                                                settingsWindow.routeSelection(index))
                                            settingsWindow.routeStatus = result || "路由已保存"
                                        }
                                    }
                                }
                                Text {
                                    Layout.fillWidth: true
                                    text: "左：主模型　右：备用模型。带 Key 的远程供应商只允许 HTTPS。"
                                    color: Theme.muted
                                    font.pixelSize: Theme.metaSize
                                    wrapMode: Text.Wrap
                                }
                            }
                        }
                        PaperNotice {
                            Layout.fillWidth: true
                            visible: text.length > 0
                            text: settingsWindow.routeStatus
                            stateName: text.indexOf("找不到") >= 0 || text.indexOf("不能") >= 0 ? "error" : "done"
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: budgetContent.implicitHeight + 30
                    radius: Theme.radiusCard
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: budgetContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: Theme.space8

                        Text {
                            text: "每日预算与告警"
                            color: Theme.ink
                            font.pixelSize: Theme.sectionSize
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.fillWidth: true
                            text: "按自然日累计输入和输出 token。达到 80% 时提醒；接近或达到上限时会限制本次输出，用尽后暂停新的模型请求。"
                                + " 0 表示不限制。"
                            wrapMode: Text.Wrap
                            color: Theme.muted
                            font.pixelSize: Theme.metaSize
                            lineHeight: 1.15
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: Theme.space8
                            PaperField {
                                id: dailyBudget
                                objectName: "dailyTokenBudget"
                                Layout.fillWidth: true
                                maximumLength: 10
                                inputMethodHints: Qt.ImhDigitsOnly
                                validator: IntValidator { bottom: 0; top: 1000000000 }
                                Accessible.name: "每日 token 预算"
                                placeholderText: "例如 200000；0 表示不限制"
                            }
                            PaperButton {
                                objectName: "saveDailyTokenBudget"
                                compact: true
                                text: "保存预算"
                                onClicked: {
                                    const value = parseInt(dailyBudget.text, 10)
                                    if (isNaN(value)) {
                                        settingsWindow.budgetStatus = "请输入 0 到 10 亿之间的整数。"
                                        return
                                    }
                                    const result = settingsWindow.companion.setDailyTokenBudget(value)
                                    settingsWindow.budgetStatus = result || "今日预算已保存"
                                }
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            text: settingsWindow.companion.dailyTokenBudget > 0
                                ? "今日已用 " + settingsWindow.companion.dailyTokensUsed.toLocaleString()
                                  + " / " + settingsWindow.companion.dailyTokenBudget.toLocaleString()
                                  + " token，剩余 " + settingsWindow.companion.dailyTokensRemaining.toLocaleString()
                                : "当前未设置每日上限；今日已用 "
                                  + settingsWindow.companion.dailyTokensUsed.toLocaleString() + " token。"
                            wrapMode: Text.Wrap
                            color: settingsWindow.companion.budgetState === "exceeded" ? Theme.error
                                : settingsWindow.companion.budgetState === "warning" ? Theme.pending : Theme.muted
                            font.pixelSize: Theme.metaSize
                        }
                        PaperNotice {
                            Layout.fillWidth: true
                            visible: settingsWindow.companion.budgetNotice.length > 0
                            text: settingsWindow.companion.budgetNotice
                            stateName: settingsWindow.companion.budgetState === "exceeded" ? "error" : "pending"
                        }
                        PaperNotice {
                            Layout.fillWidth: true
                            visible: text.length > 0
                            text: settingsWindow.budgetStatus
                            stateName: text.indexOf("请输入") >= 0 ? "error" : "done"
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: personaContent.implicitHeight + 30
                    radius: Theme.radiusCard
                    color: Theme.white
                    border.color: Theme.edge

                    ColumnLayout {
                        id: personaContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: Theme.space8

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: Theme.space8
                            Text {
                                text: "角色设定"
                                color: Theme.ink
                                font.pixelSize: Theme.sectionSize
                                font.weight: Font.DemiBold
                            }
                            Item { Layout.fillWidth: true }
                            PaperButton {
                                id: sourcesButton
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
                            radius: Theme.radiusSmall
                            color: Theme.white
                            border.width: persona.activeFocus ? 2 : 1
                            border.color: persona.activeFocus ? Theme.focus : Theme.controlEdge
                            ScrollView {
                                anchors.fill: parent
                                anchors.margins: 1
                                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                                ScrollBar.vertical: PaperScrollBar {}
                                TextArea {
                                    id: persona
                                    objectName: "personaField"
                                    Accessible.name: "角色设定"
                                    color: Theme.ink
                                    font.pixelSize: Theme.bodySize
                                    padding: Theme.space12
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

        PaperNotice {
            id: error
            Layout.fillWidth: true
            visible: text.length > 0
            stateName: "error"
        }

        RowLayout {
            Layout.fillWidth: true
            Item { Layout.fillWidth: true }
            PaperNotice { text: settingsWindow.savedStatus; stateName: "done"; visible: text.length > 0 }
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
        padding: Theme.space24
        modal: true
        focus: true
        Overlay.modal: Rectangle { color: Theme.overlay }
        onOpened: closeSources.forceActiveFocus(Qt.TabFocusReason)
        onClosed: if (settingsWindow.shown && sourcesButton.visible) sourcesButton.forceActiveFocus(Qt.TabFocusReason)
        background: Rectangle {
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.controlEdge
        }
        contentItem: ColumnLayout {
            spacing: Theme.space8
            Text {
                text: settingsWindow.companion.characterName
                color: Theme.ink
                font.pixelSize: Theme.sectionSize
                font.bold: true
            }
            Repeater {
                model: settingsWindow.companion.characterSources
                delegate: PaperButton {
                    required property var modelData
                    Layout.fillWidth: true
                    text: modelData.title
                    link: true
                    wrapLabel: true
                    onClicked: Qt.openUrlExternally(modelData.url)
                }
            }
            PaperButton { id: closeSources; text: "关闭"; Layout.alignment: Qt.AlignRight; onClicked: sources.close() }
        }
    }
}
