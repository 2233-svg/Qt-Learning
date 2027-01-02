pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: chatWindow
    required property StudyCompanion companion
    required property WorkspaceStatus workspaceStatus
    signal openStatusRequested(string target)
    signal resizeAvatarRequested(int percent)
    signal previewRequested(var action)
    signal gameScreenQuestionRequested(string prompt, int screenIndex)
    property bool avatarSupported: true
    property bool avatarReady: false
    property var avatarCapabilities: ({})
    property bool reducedMotion: false
    required property var avatarActions

    objectName: "chatWindow"
    title: companion.avatarName + " · 学习工作区"
    width: 1040
    height: 720
    minimumWidth: 560
    minimumHeight: 480
    color: Theme.paper
    flags: Qt.Window | (panelPinned ? Qt.WindowStaysOnTopHint : 0)
    property bool panelPinned: false
    property bool collapsed: false
    property bool detailsOpen: false
    property bool liveDetailsOpen: false
    readonly property bool narrow: width < 900
    readonly property bool compactNav: collapsed || width < 760
    readonly property int cppPracticePageIndex: 5
    readonly property var pages: [
        { name: "对话", short: "话" }, { name: "知识库", short: "知" },
        { name: "Agent", short: "任" }, { name: "专注", short: "专" },
        { name: "工具与设置", short: "设" }, { name: "C++ 练习", short: "练" },
        { name: "游戏陪玩", short: "游" }
    ]
    readonly property bool screenSendActive: companion.gameCompanionMode && companion.gameScreenAware
    property var expandedReasoning: ({})
    property int currentPage: 0
    property var selectedAttachments: []
    readonly property var pinnedMessages: companion.chatPins
    readonly property var branchChoices: [{ id: "", title: qsTr("主对话") }].concat(Array.from(companion.chatBranches))
    readonly property string conversationKey: companion.activeChatBranch || companion.characterId

    palette.window: Theme.paper
    palette.windowText: Theme.ink
    palette.text: Theme.ink
    palette.base: Theme.white
    palette.button: Theme.white
    palette.buttonText: Theme.ink
    palette.highlight: Theme.ink
    palette.highlightedText: Theme.lightText

    onCurrentPageChanged: updateLearningActivity()
    onVisibleChanged: updateLearningActivity()
    onActiveChanged: updateLearningActivity()
    onActiveFocusItemChanged: Qt.callLater(revealKeyboardFocus)

    function updateLearningActivity() {
        if (companion)
            companion.setLearningPageVisible(visible && active && currentPage === 1)
    }

    function revealKeyboardFocus() {
        const focused = activeFocusItem
        if (!visible || !focused || focused.height <= 0)
            return
        let control = focused
        while (control && !("focusReason" in control))
            control = control.parent
        if (!control || (control.focusReason !== Qt.TabFocusReason
                        && control.focusReason !== Qt.BacktabFocusReason))
            return
        for (let view = focused.parent; view; view = view.parent) {
            if (!(view instanceof Flickable) || view.contentHeight <= view.height)
                continue
            const top = focused.mapToItem(view.contentItem, 0, 0).y
            const bottom = top + focused.height
            let target = view.contentY
            if (top < target + Theme.space4)
                target = top - Theme.space4
            else if (bottom > target + view.height - Theme.space4)
                target = bottom - view.height + Theme.space4
            view.contentY = Math.max(view.originY, Math.min(target, view.originY + view.contentHeight - view.height))
        }
    }

    function showGameNotice(message, state) {
        if (gamePage) {
            gamePage.notice = String(message || "")
            gamePage.noticeState = state || "neutral"
        }
    }

    function present(page, section) {
        if (page !== undefined && page >= 0)
            currentPage = page
        if (currentPage === 4 && section !== undefined)
            settingsTabs.currentIndex = section
        show()
        raise()
        requestActivate()
        if (currentPage === 0)
            composer.forceActiveFocus()
        else
            pageHeading.forceActiveFocus()
    }

    function showKnowledgeEvidence(message) {
        present(1)
        knowledgePage.showEvidence(message, message ? message.evidence || [] : [])
    }

    function showKnowledgeReview() {
        present(1)
        knowledgePage.showPending()
    }

    function showKnowledgeLibrary() {
        present(1)
        knowledgePage.showLibrary()
    }

    function showKnowledgeImport() {
        present(1)
        knowledgePage.showImport()
    }

    function showKnowledgeKeywords() {
        present(1)
        knowledgePage.showKeywords()
    }

    function showKnowledgeMemory() {
        present(1)
        knowledgePage.showMemory()
    }

    function showStudyPlan() {
        present(1)
        knowledgePage.showStudyPlan(false)
    }

    function showReminderSettings() {
        present(1)
        knowledgePage.showStudyPlan(true)
    }

    function showIdleReview(review) {
        present(1)
        knowledgePage.showIdleReview(review)
    }

    function showAvatarError(message) {
        avatarPage.importError = message
    }

    function closeDetails() {
        detailsOpen = false
        detailToggle.forceActiveFocus()
    }

    function toggleRequestDetails() {
        if (detailsOpen) {
            closeDetails()
        } else {
            detailsOpen = true
            Qt.callLater(function() { requestDetails.focusHeading() })
        }
    }

    function contentInset() {
        return Theme.space16
    }

    Shortcut {
        sequence: "Escape"
        enabled: chatWindow.active && chatWindow.currentPage !== chatWindow.cppPracticePageIndex
            && !clearConversation.visible && !attachmentMenu.visible && !historyBrowser.visible
            && !branchDialog.visible && !deleteBranchDialog.visible && !messageMenu.visible && !visionQuestion.visible
        onActivated: {
            if (chatWindow.detailsOpen && chatWindow.currentPage === 0)
                chatWindow.closeDetails()
            else if (!attachmentMenu.visible)
                chatWindow.hide()
        }
    }

    Shortcut {
        sequence: "Ctrl+F"
        enabled: chatWindow.active && chatWindow.currentPage === 0 && !historyBrowser.visible
        onActivated: historyBrowser.open()
    }

    Dialog {
        id: historyBrowser
        title: qsTr("聊天历史")
        anchors.centerIn: Overlay.overlay
        width: Math.min(chatWindow.width - 40, 760)
        height: Math.min(chatWindow.height - 40, 600)
        modal: true
        standardButtons: Dialog.Close
        property int offset: 0
        property string notice: ""
        property string selectedSequence: ""
        property var excerpt: ({})
        readonly property var search: chatWindow.companion.chatSearch
        readonly property bool searching: historyQuery.text.trim().length > 0

        function refresh() {
            if (visible)
                chatWindow.companion.searchChatHistory(historyQuery.text, allRoles.checked, offset)
        }

        function openExcerpt(character, sequence) {
            excerpt = chatWindow.companion.chatHistoryAround(character, sequence)
            if (!excerpt.messages) {
                notice = qsTr("找不到这条消息。")
                return
            }
            notice = ""
            selectedSequence = sequence
            Qt.callLater(function() {
                const index = Array.from(historyBrowser.excerpt.messages || []).findIndex(item => String(item.sequence) === sequence)
                if (index >= 0)
                    historyContext.positionViewAtIndex(index, ListView.Center)
            })
        }

        onOpened: {
            refresh()
            historyQuery.forceActiveFocus()
        }
        onClosed: {
            excerpt = ({})
            notice = ""
            chatWindow.companion.searchChatHistory("", false, 0)
        }

        contentItem: ColumnLayout {
            spacing: Theme.space8
            RowLayout {
                Layout.fillWidth: true
                visible: !historyBrowser.excerpt.messages
                PaperField {
                    id: historyQuery
                    Layout.fillWidth: true
                    maximumLength: 240
                    placeholderText: qsTr("搜索消息，多词用空格分隔")
                    Accessible.name: placeholderText
                    onTextChanged: {
                        historyBrowser.offset = 0
                        historyDebounce.restart()
                    }
                    onAccepted: { historyDebounce.stop(); historyBrowser.refresh() }
                    Timer { id: historyDebounce; interval: 240; onTriggered: historyBrowser.refresh() }
                }
                PaperCheck {
                    id: allRoles
                    text: qsTr("全部角色")
                    onToggled: { historyBrowser.offset = 0; historyBrowser.refresh() }
                }
            }
            PaperNotice {
                Layout.fillWidth: true
                visible: text.length > 0 && !historyBrowser.excerpt.messages
                stateName: historyBrowser.search.failed ? "error" : historyBrowser.search.running ? "busy" : "neutral"
                text: historyBrowser.notice || (!historyBrowser.searching
                    ? qsTr("已固定 %1 / 8 条。普通聊天片段可作为后续对话的背景。").arg(chatWindow.pinnedMessages.length)
                    : historyBrowser.search.running ? qsTr("正在本机搜索…")
                    : historyBrowser.search.failed ? qsTr("读取历史失败。")
                    : (historyBrowser.search.rows || []).length === 0 ? qsTr("没有匹配的消息。") : "")
            }
            ListView {
                id: historyResults
                Layout.fillWidth: true
                Layout.fillHeight: true
                visible: !historyBrowser.excerpt.messages
                clip: true
                spacing: Theme.space8
                ScrollBar.vertical: PaperScrollBar {}
                model: historyBrowser.searching ? historyBrowser.search.rows || [] : chatWindow.pinnedMessages
                delegate: Frame {
                    id: resultRow
                    required property var modelData
                    width: historyResults.width
                    padding: Theme.space8
                    background: Rectangle { color: Theme.white; border.color: Theme.edge; radius: Theme.radiusSmall }
                    contentItem: ColumnLayout {
                        Label {
                            Layout.fillWidth: true
                            text: (resultRow.modelData.characterName || chatWindow.companion.characterName) + " · "
                                + (resultRow.modelData.branchTitle ? resultRow.modelData.branchTitle + " · " : "")
                                + new Date(resultRow.modelData.time).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm")
                            color: Theme.muted
                            textFormat: Text.PlainText
                        }
                        Label {
                            Layout.fillWidth: true
                            text: resultRow.modelData.excerpt || resultRow.modelData.text
                            maximumLineCount: 3
                            wrapMode: Text.WrapAnywhere
                            elide: Text.ElideRight
                            color: Theme.ink
                            textFormat: Text.PlainText
                        }
                        RowLayout {
                            PaperButton {
                                compact: true
                                text: qsTr("查看上下文")
                                onClicked: historyBrowser.openExcerpt(resultRow.modelData.character || chatWindow.conversationKey,
                                    resultRow.modelData.sequence)
                            }
                            PaperButton {
                                compact: true
                                visible: !historyBrowser.searching
                                text: qsTr("取消固定")
                                onClicked: chatWindow.changePin(resultRow.modelData.sequence, false)
                            }
                        }
                    }
                }
            }
            RowLayout {
                visible: historyBrowser.searching && !historyBrowser.excerpt.messages && (historyBrowser.offset > 0 || !!historyBrowser.search.more)
                PaperButton {
                    text: qsTr("上一页")
                    enabled: historyBrowser.offset > 0 && !historyBrowser.search.running
                    onClicked: { historyBrowser.offset -= 20; historyBrowser.refresh() }
                }
                PaperButton {
                    text: qsTr("下一页")
                    enabled: !!historyBrowser.search.more && !historyBrowser.search.running
                    onClicked: { historyBrowser.offset += 20; historyBrowser.refresh() }
                }
            }
            RowLayout {
                visible: !!historyBrowser.excerpt.messages
                Layout.fillWidth: true
                PaperButton { text: qsTr("返回历史"); onClicked: historyBrowser.excerpt = ({}) }
                Label {
                    Layout.fillWidth: true
                    text: historyBrowser.excerpt.name || ""
                    textFormat: Text.PlainText
                    elide: Text.ElideRight
                }
            }
            ListView {
                id: historyContext
                visible: !!historyBrowser.excerpt.messages
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                spacing: Theme.space8
                ScrollBar.vertical: PaperScrollBar {}
                model: historyBrowser.excerpt.messages || []
                delegate: Frame {
                    id: contextRow
                    required property var modelData
                    width: historyContext.width
                    padding: Theme.space8
                    background: Rectangle {
                        color: String(contextRow.modelData.sequence) === historyBrowser.selectedSequence ? Theme.goldPale : Theme.white
                        border.color: Theme.edge
                        radius: Theme.radiusSmall
                    }
                    contentItem: ColumnLayout {
                        Label {
                            Layout.fillWidth: true
                            text: contextRow.modelData.kind.endsWith("user") ? qsTr("你")
                                : contextRow.modelData.kind === "note" ? qsTr("记录") : historyBrowser.excerpt.name || ""
                            color: Theme.muted
                            textFormat: Text.PlainText
                        }
                        TextEdit {
                            Layout.fillWidth: true
                            Layout.preferredHeight: contentHeight
                            text: contextRow.modelData.text
                            readOnly: true
                            selectByMouse: true
                            wrapMode: TextEdit.WrapAnywhere
                            textFormat: TextEdit.PlainText
                            color: Theme.ink
                        }
                        PaperButton {
                            compact: true
                            visible: historyBrowser.excerpt.character === chatWindow.conversationKey && contextRow.modelData.kind !== "note"
                            text: qsTr("从此处创建分支")
                            onClicked: {
                                const entry = contextRow.modelData
                                historyBrowser.close()
                                Qt.callLater(function() { chatWindow.openBranchDialog("fork", entry) })
                            }
                        }
                    }
                }
            }
        }
    }

    function changePin(sequence, pinned) {
        if (companion.setChatPinned(String(sequence), pinned)) {
            pinNotice = ""
            historyBrowser.notice = ""
        } else {
            pinNotice = qsTr("无法更新固定消息。每个对话最多固定八条已保存的消息。")
            historyBrowser.notice = pinNotice
        }
    }

    property string pinNotice: ""
    property string branchNotice: ""

    function openBranchDialog(mode, entry) {
        branchDialog.mode = mode
        branchDialog.sequence = entry ? String(entry.sequence) : "-1"
        branchTitle.text = mode === "rename" ? branchChoice.displayText
            : mode === "new" ? qsTr("新对话") : qsTr("分支 %1").arg(new Date().toLocaleTimeString(Qt.locale(), "HH:mm"))
        editedMessage.text = mode === "edit" && entry ? entry.text : ""
        branchDialog.errorMessage = ""
        branchDialog.open()
    }

    function syncBranchChoice() {
        branchChoice.currentIndex = Math.max(0, branchChoice.indexOfValue(companion.activeChatBranch))
    }

    PaperMenu {
        id: messageMenu
        property var entry: ({})
        MenuItem {
            text: qsTr("从此处创建分支")
            enabled: !chatWindow.companion.busy
            onTriggered: chatWindow.openBranchDialog("fork", messageMenu.entry)
        }
        MenuItem {
            text: qsTr("编辑后在分支重发")
            visible: (messageMenu.entry.kind || "").endsWith("user")
            enabled: !chatWindow.companion.busy
            onTriggered: chatWindow.openBranchDialog("edit", messageMenu.entry)
        }
    }

    Dialog {
        id: branchDialog
        property string mode: "new"
        property string sequence: "-1"
        property string errorMessage: ""
        title: mode === "edit" ? qsTr("编辑并在分支重发") : mode === "rename" ? qsTr("重命名分支")
            : mode === "new" ? qsTr("新对话") : qsTr("创建分支")
        width: Math.min(chatWindow.width - 40, 560)
        anchors.centerIn: Overlay.overlay
        modal: true
        onOpened: if (mode === "edit") editedMessage.forceActiveFocus(); else branchTitle.forceActiveFocus()
        contentItem: ColumnLayout {
            spacing: Theme.space8
            PaperField {
                id: branchTitle
                Layout.fillWidth: true
                placeholderText: qsTr("分支名称")
                maximumLength: 80
                Accessible.name: placeholderText
            }
            PaperNotice {
                Layout.fillWidth: true
                visible: branchDialog.mode === "edit" || branchDialog.mode === "fork"
                text: branchDialog.mode === "edit" ? qsTr("在新分支发送修改后的消息。原对话会保留。")
                    : qsTr("复制到这条消息为止的记录，在新分支继续。")
            }
            ScrollView {
                Layout.fillWidth: true
                Layout.preferredHeight: 142
                visible: branchDialog.mode === "edit"
                clip: true
                contentWidth: availableWidth
                ScrollBar.vertical: PaperScrollBar {}
                TextArea {
                    id: editedMessage
                    Accessible.name: qsTr("编辑后的消息")
                    wrapMode: TextEdit.WrapAnywhere
                    textFormat: TextEdit.PlainText
                    selectByMouse: true
                }
            }
            PaperNotice {
                Layout.fillWidth: true
                visible: text.length > 0
                text: branchDialog.errorMessage
                stateName: "error"
            }
            RowLayout {
                Layout.alignment: Qt.AlignRight
                PaperButton { text: qsTr("取消"); onClicked: branchDialog.close() }
                PaperButton {
                    primary: true
                    text: branchDialog.mode === "edit" ? qsTr("在分支发送")
                        : branchDialog.mode === "rename" ? qsTr("保存") : qsTr("创建")
                    enabled: !chatWindow.companion.busy && branchTitle.text.trim().length > 0
                        && (branchDialog.mode !== "edit" || editedMessage.text.trim().length > 0)
                    onClicked: {
                        const saved = branchDialog.mode === "rename"
                            ? chatWindow.companion.renameChatBranch(chatWindow.companion.activeChatBranch, branchTitle.text)
                            : chatWindow.companion.forkChat(branchDialog.sequence, branchTitle.text,
                                branchDialog.mode === "edit" ? editedMessage.text : "")
                        if (saved) {
                            branchDialog.close()
                        } else {
                            branchDialog.errorMessage = chatWindow.companion.chatError || qsTr("操作未完成。请检查保存状态和模型设置。");
                        }
                    }
                }
            }
        }
    }

    PaperDialog {
        id: deleteBranchDialog
        property string branch: ""
        property string branchName: ""
        title: qsTr("永久删除分支？")
        implicitHeight: 225
        destructive: true
        acceptLabel: qsTr("删除分支")
        contentItem: Label {
            text: qsTr("将删除「%1」中的消息和固定记录。").arg(deleteBranchDialog.branchName)
            wrapMode: Text.WrapAnywhere
            textFormat: Text.PlainText
        }
        onAccepted: chatWindow.branchNotice = chatWindow.companion.deleteChatBranch(branch) ? "" : qsTr("无法删除分支。")
    }

    function send() {
        const learning = selectedAttachments.length > 0
        if (screenSendActive && !learning && composer.text.trim().length > 0) {
            if (!companion.configured || companion.chatBlocked)
                return
            const prompt = composer.text.trim()
            composer.clear()
            gameScreenQuestionRequested(prompt, companion.gameScreenIndex)
            return
        }
        const sent = learning
            ? companion.learnChatAttachments(selectedAttachments.map(item => item.path), composer.text.trim())
            : companion.sendMessage(composer.text.trim())
        if (sent) {
            composer.clear()
            selectedAttachments = []
        }
    }

    function reasoningKey(message) {
        return String(message.time || "") + ":" + String(message.text || "").slice(0, 36)
    }

    function showReplyReasoning() {
        if (companion.reasoningAvailable) {
            liveDetailsOpen = true
            return
        }
        const reply = Array.from(companion.chat).reverse().find(message => message.kind === "assistant")
        if (reply && reply.reasoning) {
            const next = Object.assign({}, expandedReasoning)
            next[reasoningKey(reply)] = true
            expandedReasoning = next
            Qt.callLater(() => transcript.positionViewAtEnd())
        }
    }

    function toggleReasoning(key) {
        const next = Object.assign({}, expandedReasoning)
        next[key] = !next[key]
        expandedReasoning = next
    }

    function localPath(url) {
        const value = String(url || "")
        return value.startsWith("file:///")
            ? decodeURIComponent(value.slice(8)) : value
    }

    function addAttachmentPaths(paths, kind) {
        const next = selectedAttachments.slice()
        for (const path of paths) {
            const cleanPath = String(path || "").trim()
            if (cleanPath.length === 0 || next.some(item => item.path === cleanPath))
                continue
            next.push({path: cleanPath, kind: kind})
        }
        selectedAttachments = next
    }

    function attachmentPrompt() {
        if (selectedAttachments.length === 0)
            return ""
        return "\n\n附件路径：\n" + selectedAttachments
            .map(item => "- " + item.path).join("\n")
    }

    function prepareDailyCommand(command) {
        attachmentMenu.close()
        composer.text = command + " "
        composer.forceActiveFocus()
    }

    PaperMenu {
        id: attachmentMenu
        objectName: "attachmentMenu"
        PaperMenuItem {
            text: "添加文件"
            onTriggered: attachmentFileDialog.open()
        }
        PaperMenuItem {
            text: "添加文件夹"
            onTriggered: attachmentFolderDialog.open()
        }
        PaperMenuItem {
            visible: chatWindow.currentPage === 0
            text: qsTr("看图提问…")
            onTriggered: visionQuestion.present(composer.text.trim())
        }
        ToolMenuSeparator {}
        PaperMenuItem {
            text: qsTr("今日日程")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: {
                attachmentMenu.close()
                chatWindow.companion.runDailyTool("agenda")
            }
        }
        PaperMenuItem {
            text: qsTr("添加待办…")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: chatWindow.prepareDailyCommand("/待办")
        }
        PaperMenuItem {
            text: qsTr("查询天气…")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: chatWindow.prepareDailyCommand("/天气")
        }
        PaperMenuItem {
            text: qsTr("搜索维基百科…")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: chatWindow.prepareDailyCommand("/搜索")
        }
        PaperMenuItem {
            text: qsTr("系统信息")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: {
                attachmentMenu.close()
                chatWindow.companion.runDailyTool("system")
            }
        }
        PaperMenuItem {
            objectName: "dailyFilePropertiesMenuItem"
            text: qsTr("本机文件属性…")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: {
                attachmentMenu.close()
                Qt.callLater(function() { chatWindow.companion.inspectDailyFile() })
            }
        }
        PaperMenuItem {
            objectName: "dailyDocumentsMenuItem"
            text: qsTr("打开文档文件夹")
            onTriggered: {
                attachmentMenu.close()
                chatWindow.companion.openDailyLocation("documents")
            }
        }
        PaperMenuItem {
            objectName: "dailyDownloadsMenuItem"
            text: qsTr("打开下载文件夹")
            onTriggered: {
                attachmentMenu.close()
                chatWindow.companion.openDailyLocation("downloads")
            }
        }
        PaperMenuItem {
            objectName: "dailyBrowserSearchMenuItem"
            text: qsTr("用浏览器搜索…")
            enabled: !chatWindow.companion.chatBlocked
            onTriggered: {
                attachmentMenu.close()
                dailySearchInput.text = ""
                dailySearch.returnFocus = attachmentButton
                dailySearch.open()
            }
        }
    }

    PaperDialog {
        id: dailySearch
        objectName: "dailySearchDialog"
        title: qsTr("用浏览器搜索公开内容")
        acceptLabel: qsTr("打开浏览器")
        implicitHeight: 190
        contentItem: ColumnLayout {
            spacing: Theme.space8
            Text {
                Layout.fillWidth: true
                text: qsTr("关键词会发送到必应，请勿输入密码或私人资料。")
                wrapMode: Text.Wrap
                color: Theme.muted
                font.pixelSize: Theme.metaSize
            }
            PaperField {
                id: dailySearchInput
                Layout.fillWidth: true
                maximumLength: 180
                placeholderText: qsTr("输入公开关键词")
                Accessible.name: qsTr("浏览器搜索关键词")
            }
        }
        onAccepted: {
            if (chatWindow.companion.openDailyLocation("browserSearch", dailySearchInput.text))
                dailySearchInput.text = ""
        }
        onOpened: dailySearchInput.forceActiveFocus()
    }

    component ToolMenuSeparator: MenuSeparator {
        padding: Theme.space4
        leftPadding: Theme.space12
        rightPadding: Theme.space12
        contentItem: Rectangle { implicitHeight: 1; color: Theme.edge }
    }

    VisionQuestion {
        id: visionQuestion
        owner: chatWindow
        companion: chatWindow.companion
        onSubmitted: seed => { if (composer.text.trim() === seed) composer.clear() }
    }

    FileDialog {
        id: attachmentFileDialog
        title: "选择要附加的文件"
        fileMode: FileDialog.OpenFiles
        onAccepted: {
            chatWindow.addAttachmentPaths(selectedFiles.map(file => chatWindow.localPath(file)),
                                          "file")
        }
    }

    FolderDialog {
        id: attachmentFolderDialog
        title: "选择要附加的文件夹"
        onAccepted: {
            chatWindow.addAttachmentPaths([chatWindow.localPath(selectedFolder)], "folder")
        }
    }

    PaperDialog {
        id: confirmAgent
        title: "运行本机 Agent 任务？"
        implicitHeight: 285
        acceptLabel: "运行 Agent"
        returnFocus: composer
        property string request: ""
        property string directory: ""
        property string sandbox: ""
        contentItem: ColumnLayout {
            Label {
                Layout.fillWidth: true
                wrapMode: Text.WrapAnywhere
                text: "工作目录\n" + confirmAgent.directory + "\n权限  "
                    + (confirmAgent.sandbox === "read-only" ? "只读" : "可写入工作区")
                textFormat: Text.PlainText
                color: Theme.ink
            }
            ScrollView {
                id: agentRequestScroll
                Layout.fillWidth: true
                Layout.preferredHeight: Math.min(112, agentRequestText.implicitHeight + 16)
                contentWidth: availableWidth
                clip: true
                Label {
                    id: agentRequestText
                    width: agentRequestScroll.availableWidth
                    text: confirmAgent.request
                    wrapMode: Text.WrapAnywhere
                    textFormat: Text.PlainText
                    color: Theme.muted
                }
            }
        }
        onAccepted: {
            if (chatWindow.companion.agentSandboxMode === sandbox && chatWindow.companion.agentWorkspace === directory
                    && chatWindow.companion.maintainProject(request)) {
                composer.clear()
                chatWindow.selectedAttachments = []
            }
            request = ""
        }
        onRejected: request = ""
    }

    PaperDialog {
        id: clearConversation
        title: qsTr("清空当前对话")
        width: Math.min(chatWindow.width - 32, 380)
        destructive: true
        acceptLabel: "确认清空"
        contentItem: Label {
            text: qsTr("将清空当前对话的消息、固定记录和上下文。")
            color: Theme.ink
            font.pixelSize: Theme.bodySize
            wrapMode: Text.Wrap
        }
        onAccepted: if (!chatWindow.companion.busy) chatWindow.companion.clearChat()
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.preferredWidth: chatWindow.compactNav ? 52 : 184
            Layout.fillHeight: true
            color: Theme.sidebar
            border.color: Theme.edge

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: chatWindow.compactNav ? Theme.space4 : Theme.space12
                spacing: Theme.space8

                PaperButton {
                    Layout.fillWidth: true
                    text: chatWindow.compactNav ? "☰" : "收拢导航"
                    glyph: chatWindow.compactNav ? "menu" : ""
                    accessibleLabel: chatWindow.compactNav ? "展开导航" : "收拢导航"
                    quiet: true
                    onClicked: chatWindow.collapsed = !chatWindow.collapsed
                    enabled: chatWindow.width >= 760
                }

                Repeater {
                    model: chatWindow.pages
                    delegate: PaperButton {
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        selected: chatWindow.currentPage === index
                        quiet: !selected
                        accessibleLabel: modelData.name
                        text: {
                            if (chatWindow.compactNav)
                                return modelData.short
                            const count = chatWindow.companion.knowledgeConflictCount
                                + chatWindow.companion.relationshipChanges.length
                            return index === 1 && count > 0 ? modelData.name + "  " + count : modelData.name
                        }
                        onClicked: chatWindow.currentPage = index
                    }
                }
                Item { Layout.fillHeight: true }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 64
                color: Theme.white
                border.color: Theme.edge

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 12
                    spacing: Theme.space8

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2
                        Label {
                            id: pageHeading
                            objectName: "workspaceHeading"
                            Layout.fillWidth: true
                            text: chatWindow.pages[chatWindow.currentPage].name
                            color: Theme.ink
                            font.pixelSize: Theme.titleSize
                            font.weight: Font.DemiBold
                            elide: Text.ElideRight
                            Accessible.role: Accessible.Heading
                            Accessible.name: text
                        }
                        Label {
                            Layout.fillWidth: true
                            text: chatWindow.companion.avatarName
                            color: Theme.muted
                            font.pixelSize: Theme.metaSize
                            elide: Text.ElideRight
                        }
                    }

                    Button {
                        id: workspaceActivityButton
                        objectName: "workspaceActivityButton"
                        visible: chatWindow.width >= 620 || enabled
                        enabled: !!chatWindow.workspaceStatus.current.target
                        Layout.maximumWidth: chatWindow.narrow ? 122 : 188
                        padding: 0
                        text: chatWindow.workspaceStatus.current.title
                        Accessible.name: text
                        focusPolicy: Qt.StrongFocus
                        contentItem: StatusLabel {
                            text: workspaceActivityButton.text
                            stateName: chatWindow.workspaceStatus.current.tone
                            elide: Text.ElideRight
                        }
                        background: Rectangle {
                            color: "transparent"
                            radius: Theme.radiusSmall
                            border.width: workspaceActivityButton.visualFocus ? 2 : 0
                            border.color: Theme.focus
                        }
                        ToolTip.visible: hovered && enabled
                        ToolTip.text: chatWindow.workspaceStatus.current.detail || text
                        onClicked: chatWindow.openStatusRequested(chatWindow.workspaceStatus.current.target)
                    }
                    PaperButton {
                        compact: true
                        text: qsTr("聊天历史")
                        visible: chatWindow.currentPage === 0
                        onClicked: historyBrowser.open()
                    }
                    PaperButton {
                        id: detailToggle
                        objectName: "requestDetailsButton"
                        text: chatWindow.detailsOpen ? "关闭详情" : "请求详情"
                        compact: true
                        visible: chatWindow.currentPage === 0
                        onClicked: chatWindow.toggleRequestDetails()
                    }
                    PaperButton {
                        compact: true
                        text: chatWindow.panelPinned ? "取消面板置顶" : "面板置顶"
                        accessibleLabel: text
                        onClicked: chatWindow.panelPinned = !chatWindow.panelPinned
                    }
                    PaperButton {
                        compact: true
                        quiet: true
                        text: "隐藏"
                        onClicked: chatWindow.hide()
                    }
                }
            }

            GridLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                columns: chatWindow.narrow ? 1 : 2
                rowSpacing: 0
                columnSpacing: 0

             StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumWidth: 0
                currentIndex: chatWindow.currentPage

            ColumnLayout {
                spacing: 0

                PaperNotice {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    visible: text.length > 0
                    text: chatWindow.companion.chatStorageStatus
                    stateName: "error"
                }
                PaperNotice {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    visible: text.length > 0
                    text: chatWindow.pinNotice
                    stateName: "error"
                }
                RowLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    PaperChoice {
                        id: branchChoice
                        Layout.fillWidth: true
                        Layout.maximumWidth: 360
                        model: chatWindow.branchChoices
                        textRole: "title"
                        valueRole: "id"
                        enabled: !chatWindow.companion.busy
                        accessibleLabel: qsTr("选择对话分支")
                        onActivated: {
                            chatWindow.branchNotice = chatWindow.companion.switchChatBranch(currentValue) ? "" : qsTr("无法切换对话。");
                            chatWindow.syncBranchChoice()
                        }
                        Component.onCompleted: chatWindow.syncBranchChoice()
                    }
                    PaperButton {
                        compact: true
                        text: qsTr("新对话")
                        enabled: !chatWindow.companion.busy
                        onClicked: chatWindow.openBranchDialog("new", null)
                    }
                    PaperButton {
                        compact: true
                        text: qsTr("重命名")
                        visible: chatWindow.companion.activeChatBranch.length > 0
                        enabled: !chatWindow.companion.busy
                        onClicked: chatWindow.openBranchDialog("rename", null)
                    }
                    PaperButton {
                        compact: true
                        quiet: true
                        text: qsTr("删除分支")
                        visible: chatWindow.companion.activeChatBranch.length > 0
                        enabled: !chatWindow.companion.busy
                        onClicked: {
                            deleteBranchDialog.branch = chatWindow.companion.activeChatBranch
                            deleteBranchDialog.branchName = branchChoice.displayText
                            deleteBranchDialog.open()
                        }
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: chatWindow.branchNotice
                    stateName: "error"
                }
                PaperButton {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: Theme.space8
                    compact: true
                    text: "加载更早的聊天"
                    visible: chatWindow.companion.hasOlderChat
                    onClicked: {
                        transcript.prependingHistory = true
                        const count = chatWindow.companion.loadOlderChat()
                        Qt.callLater(function() {
                            if (count > 0)
                                transcript.positionViewAtIndex(count - 1, ListView.Beginning)
                            transcript.prependingHistory = false
                        })
                    }
                }
                ListView {
                    id: transcript
                    property bool prependingHistory: false
                    objectName: "transcript"
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.topMargin: 16
                    Layout.bottomMargin: 12
                    spacing: Theme.space8
                    clip: true
                    boundsBehavior: Flickable.StopAtBounds
                    model: chatWindow.companion.chat
                    ScrollBar.vertical: PaperScrollBar {}
                    onContentHeightChanged: {
                        if (!prependingHistory && atYEnd)
                            Qt.callLater(positionViewAtEnd)
                    }
                    onCountChanged: if (!prependingHistory) Qt.callLater(positionViewAtEnd)

                    delegate: Item {
                        id: row
                        required property int index
                        required property var modelData
                        readonly property bool own: modelData.kind === "user" || modelData.kind === "local-user"
                        readonly property bool localText: modelData.kind === "local-user" || modelData.kind === "local-assistant"
                        readonly property bool note: modelData.kind === "note"
                        readonly property string reasoning: String(modelData.reasoning || "")
                        readonly property string reasoningKey: chatWindow.reasoningKey(modelData)
                        readonly property bool reasoningOpen: chatWindow.expandedReasoning[reasoningKey] === true
                        readonly property bool pinned: chatWindow.pinnedMessages.some(pin => pin.sequence === String(modelData.sequence))
                        width: transcript.width
                        height: bubble.height

                        Rectangle {
                            id: bubble
                            x: row.note ? (row.width - width) / 2
                                : row.own ? row.width - width - 4 : 0
                            width: row.note ? Math.min(row.width - 20, body.implicitWidth + 20)
                                : row.own
                                    ? Math.min(680, Math.max(150, row.width * 0.72))
                                    : Math.min(820, row.width - 12)
                            height: contentColumn.implicitHeight + 20
                            radius: Theme.radiusCard
                            color: row.note ? "transparent" : row.own ? Theme.goldPale : Theme.white
                            border.width: row.note ? 0 : 1
                            border.color: Theme.edge

                            ColumnLayout {
                                id: contentColumn
                                anchors.fill: parent
                                anchors.margins: 10
                                spacing: Theme.space8

                                PaperButton {
                                    objectName: "reasoningToggle"
                                    Layout.fillWidth: true
                                    compact: true
                                    link: true
                                    visible: !row.own && !row.note
                                        && chatWindow.companion.showReasoning
                                        && row.reasoning.length > 0
                                    accessibleLabel: row.reasoningOpen ? "收起思考过程" : "展开思考过程"
                                    leadingGlyph: row.reasoningOpen ? "down" : "right"
                                    text: "思考过程 · " + row.reasoning.length + " 字"
                                    onClicked: chatWindow.toggleReasoning(row.reasoningKey)
                                }

                                Rectangle {
                                    objectName: "reasoningPanel"
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: Math.min(190, reasoningText.contentHeight + 2 * Theme.space8)
                                    visible: !row.own && !row.note
                                        && chatWindow.companion.showReasoning
                                        && row.reasoning.length > 0 && row.reasoningOpen
                                    radius: Theme.radiusSmall
                                    color: Theme.paper
                                    border.color: Theme.edge

                                    ScrollView {
                                        anchors.fill: parent
                                        anchors.margins: Theme.space8
                                        clip: true
                                        contentWidth: availableWidth
                                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                                        ScrollBar.vertical: PaperScrollBar {}
                                        TextArea {
                                            id: reasoningText
                                            text: row.reasoning
                                            textFormat: TextEdit.MarkdownText
                                            readOnly: true
                                            selectByMouse: true
                                            wrapMode: TextEdit.Wrap
                                            color: Theme.ink
                                            font.pixelSize: Theme.metaSize
                                            padding: 0
                                            background: null
                                        }
                                    }
                                }

                                TextEdit {
                                    id: body
                                    Layout.fillWidth: true
                                    text: row.modelData.text
                                    textFormat: row.localText ? TextEdit.PlainText : TextEdit.MarkdownText
                                    readOnly: true
                                    selectByMouse: true
                                    wrapMode: TextEdit.Wrap
                                    color: row.note ? Theme.muted : Theme.ink
                                    font.pixelSize: row.note ? Theme.metaSize : Theme.bodySize
                                    font.family: "Microsoft YaHei UI"
                                    Layout.preferredHeight: Math.max(20, contentHeight)
                                }

                                RowLayout {
                                    Layout.fillWidth: true
                                    visible: !row.note
                                    Text {
                                        Layout.fillWidth: true
                                        text: row.own ? "你" : chatWindow.companion.characterName
                                        color: Theme.muted
                                        font.pixelSize: Theme.metaSize
                                        elide: Text.ElideRight
                                    }
                                    Text {
                                        text: row.modelData.time || ""
                                        color: Theme.muted
                                        font.pixelSize: Theme.metaSize
                                    }
                                    PaperButton {
                                        compact: true
                                        quiet: true
                                        visible: row.modelData.sequence !== undefined
                                        text: row.pinned ? qsTr("取消固定") : qsTr("固定")
                                        onClicked: chatWindow.changePin(row.modelData.sequence, !row.pinned)
                                    }
                                    PaperButton {
                                        id: branchMenuButton
                                        compact: true
                                        quiet: true
                                        visible: row.modelData.sequence !== undefined
                                        text: qsTr("操作")
                                        onClicked: {
                                            messageMenu.entry = row.modelData
                                            messageMenu.popup(branchMenuButton, 0, height)
                                        }
                                    }
                                    PaperButton {
                                        compact: true
                                        quiet: true
                                        text: "查看参考来源"
                                        visible: (row.modelData.evidence || []).length > 0
                                        onClicked: chatWindow.showKnowledgeEvidence(row.modelData)
                                    }
                                    PaperButton {
                                        compact: true
                                        quiet: true
                                        visible: !row.own
                                        text: "朗读"
                                        onClicked: chatWindow.companion.speakText(row.modelData.text)
                                    }
                                }
                            }
                        }
                    }

                    Text {
                        anchors.centerIn: parent
                        width: Math.min(parent.width - 48, 360)
                        visible: chatWindow.companion.chat.length === 0
                        text: chatWindow.companion.configured ? "输入问题开始对话，也可以添加文件学习。"
                            : "知识库可本地使用。普通对话可在模型设置中配置。"
                        textFormat: Text.PlainText
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        color: Theme.muted
                        font.pixelSize: Theme.bodySize
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.bottomMargin: 8
                    Layout.preferredHeight: chatWindow.liveDetailsOpen
                        ? Math.min(160, liveReasoningText.contentHeight + 50) : 46
                    visible: chatWindow.companion.showReasoning
                        && (chatWindow.companion.reasoningAvailable
                            || (chatWindow.companion.busy
                                && chatWindow.companion.replyStage === StudyCompanion.Thinking))
                    radius: Theme.radiusSmall
                    color: Theme.paper
                    border.color: Theme.edge

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: Theme.space8
                        spacing: Theme.space4
                        PaperButton {
                            text: chatWindow.liveDetailsOpen ? "收起实时思考" : "展开实时思考"
                            leadingGlyph: chatWindow.liveDetailsOpen ? "down" : "right"
                            compact: true
                            quiet: true
                            onClicked: chatWindow.liveDetailsOpen = !chatWindow.liveDetailsOpen
                        }
                        ScrollView {
                            visible: chatWindow.liveDetailsOpen
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            clip: true
                            contentWidth: availableWidth
                            ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                            ScrollBar.vertical: PaperScrollBar {}
                            TextArea {
                                id: liveReasoningText
                                text: chatWindow.companion.liveReasoning.length > 0
                                    ? chatWindow.companion.liveReasoning
                                    : "等待模型返回思考过程…"
                                textFormat: TextEdit.MarkdownText
                                readOnly: true
                                selectByMouse: true
                                wrapMode: TextEdit.Wrap
                                color: chatWindow.companion.liveReasoning.length > 0 ? Theme.ink : Theme.muted
                                font.pixelSize: Theme.metaSize
                                padding: 0
                                background: null
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: chatWindow.contentInset()
                    Layout.rightMargin: chatWindow.contentInset()
                    Layout.bottomMargin: 13
                    spacing: Theme.space8

                    PaperNotice {
                        objectName: "gameScreenAwareNotice"
                        Layout.fillWidth: true
                        visible: chatWindow.screenSendActive
                        text: qsTr("游戏看屏已开启：发送时会暂时隐藏桌宠和本窗口，截取%1并随消息发给当前模型。")
                            .arg(chatWindow.companion.gameScreenIndex >= 0
                                 ? qsTr("第 %1 块屏幕").arg(chatWindow.companion.gameScreenIndex + 1) : qsTr("当前屏幕"))
                        stateName: "pending"
                    }

                    PaperNotice {
                        objectName: "knowledgeAnalysisBubble"
                        Layout.fillWidth: true
                        visible: chatWindow.companion.knowledgeAnalysisTopic.length > 0
                        text: qsTr("正在分析可入库知识 · %1").arg(chatWindow.companion.knowledgeAnalysisTopic)
                        stateName: "busy"
                    }

                    PaperNotice {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.budgetNotice.length > 0
                        text: chatWindow.companion.budgetNotice
                        stateName: chatWindow.companion.budgetState === "exceeded" ? "error" : "pending"
                    }

                    PaperNotice {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.chatError.length > 0
                        text: chatWindow.companion.chatError
                        stateName: "error"
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        visible: chatWindow.companion.voiceBusy || chatWindow.companion.voiceStatusState === "error"
                            || chatWindow.companion.voiceStatusState === "pending"
                        PaperNotice {
                            Layout.fillWidth: true
                            text: chatWindow.companion.voiceStatus
                            stateName: chatWindow.companion.voiceStatusState
                        }
                        PaperButton {
                            compact: true
                            visible: chatWindow.companion.voiceCanRetry
                            text: qsTr("重试语音")
                            onClicked: chatWindow.companion.retryVoice()
                        }
                        PaperButton {
                            compact: true
                            quiet: true
                            visible: !chatWindow.companion.voiceBusy
                            text: qsTr("关闭")
                            accessibleLabel: qsTr("关闭语音提示")
                            onClicked: chatWindow.companion.dismissVoiceStatus()
                        }
                    }

                    Flow {
                        Layout.fillWidth: true
                        visible: chatWindow.selectedAttachments.length > 0
                        spacing: Theme.space8

                        Repeater {
                            model: chatWindow.selectedAttachments

                            delegate: Rectangle {
                                id: attachmentRow
                                required property int index
                                required property var modelData
                                width: Math.min(260, attachmentLabel.implicitWidth + 2 * Theme.space8
                                                + Theme.iconSize + Theme.space4 + Theme.compactHeight)
                                height: Theme.compactHeight
                                radius: height / 2
                                color: modelData.kind === "folder" ? Theme.successSurface : Theme.busySurface
                                border.color: Theme.edge

                                PaperIcon {
                                    id: attachmentIcon
                                    x: Theme.space8
                                    anchors.verticalCenter: parent.verticalCenter
                                    name: attachmentRow.modelData.kind === "folder" ? "folder" : "file"
                                }
                                Text {
                                    id: attachmentLabel
                                    x: attachmentIcon.x + attachmentIcon.width + Theme.space4
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: parent.width - x - Theme.compactHeight
                                    text: String(modelData.path || "").split("/").pop()
                                    color: Theme.ink
                                    font.pixelSize: Theme.metaSize
                                    elide: Text.ElideMiddle
                                }

                                PaperButton {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    compact: true
                                    quiet: true
                                    width: Theme.compactHeight
                                    height: Theme.compactHeight
                                    text: "×"
                                    glyph: "remove"
                                    accessibleLabel: "移除附件 " + String(attachmentRow.modelData.path).split("/").pop()
                                    onClicked: {
                                        const next = chatWindow.selectedAttachments.slice()
                                        next.splice(attachmentRow.index, 1)
                                        chatWindow.selectedAttachments = next
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 78
                        radius: Theme.radiusSmall
                        color: Theme.white
                        border.width: composer.activeFocus ? 2 : 1
                        border.color: composer.activeFocus ? Theme.focus : Theme.controlEdge

                        ScrollView {
                            anchors.fill: parent
                            anchors.margins: 1
                            ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                            ScrollBar.vertical: PaperScrollBar {}
                            TextArea {
                                id: composer
                                objectName: "messageComposer"
                                onTextChanged: {
                                    chatWindow.companion.noteChatActivity()
                                    if (activeFocus)
                                        chatWindow.companion.noteUserInteraction()
                                }
                                Accessible.name: "输入消息"
                                padding: Theme.space12
                                font.pixelSize: Theme.bodySize
                                color: Theme.ink
                                placeholderText: chatWindow.screenSendActive
                                    ? "问屏幕上的问题，发送时会自动截取当前屏幕…"
                                    : "和" + chatWindow.companion.characterName + "聊聊…"
                                placeholderTextColor: Theme.muted
                                wrapMode: TextEdit.Wrap
                                textFormat: TextEdit.PlainText
                                selectByMouse: true
                                background: null
                                Keys.onReturnPressed: function(event) {
                                    if (event.modifiers & Qt.ShiftModifier)
                                        event.accepted = false
                                    else
                                        chatWindow.send()
                                }
                                Keys.onEnterPressed: function(event) {
                                    if (event.modifiers & Qt.ShiftModifier)
                                        event.accepted = false
                                    else
                                        chatWindow.send()
                                }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: Theme.space8
                        PaperButton {
                            id: attachmentButton
                            compact: true
                            quiet: true
                            text: "＋"
                            glyph: "add"
                            accessibleLabel: "添加附件或打开日常工具"
                            onClicked: attachmentMenu.open()
                        }
                        PaperButton {
                            compact: true
                            text: "重试"
                            visible: chatWindow.companion.canRetry
                            enabled: !chatWindow.companion.busy
                            onClicked: chatWindow.companion.retry()
                        }
                        PaperButton {
                            compact: true
                            text: "复盘"
                            visible: chatWindow.companion.reviewPending
                            enabled: chatWindow.companion.configured && !chatWindow.companion.busy
                            onClicked: chatWindow.companion.requestReview()
                        }
                        PaperButton {
                            compact: true
                            quiet: true
                            text: chatWindow.companion.agentBusy ? "查看 Agent 任务" : "Agent"
                            onClicked: chatWindow.currentPage = 2
                        }
                        PaperButton {
                            id: clearChatButton
                            compact: true
                            quiet: true
                            text: "清空对话"
                            enabled: !chatWindow.companion.busy && chatWindow.companion.chat.length > 0
                            onClicked: {
                                clearConversation.returnFocus = clearChatButton
                                clearConversation.open()
                            }
                        }
                        PaperButton {
                            compact: true
                            quiet: true
                            visible: chatWindow.companion.voiceRuntimeReady
                            enabled: !chatWindow.companion.voiceBuildBusy
                            text: chatWindow.companion.voiceAmbientListening ? "关闭实时语音"
                                : chatWindow.companion.voiceListening ? "停止听写"
                                : chatWindow.companion.voiceSpeaking ? "停止朗读" : "听写"
                            onClicked: {
                                if (chatWindow.companion.voiceAmbientListening)
                                    chatWindow.companion.gameWatchVoice = false
                                else if (chatWindow.companion.voiceListening)
                                    chatWindow.companion.stopVoiceInput()
                                else if (chatWindow.companion.voiceSpeaking)
                                    chatWindow.companion.stopVoice()
                                else
                                    chatWindow.companion.startVoiceInput()
                            }
                        }
                        Item { Layout.fillWidth: true }
                        Text {
                            Layout.maximumWidth: chatWindow.narrow ? 100 : 180
                            text: chatWindow.companion.busy && chatWindow.narrow
                                ? chatWindow.workspaceStatus.current.title : ""
                            visible: text.length > 0
                            color: Theme.muted
                            font.pixelSize: Theme.metaSize
                            elide: Text.ElideRight
                        }
                        PaperButton {
                            objectName: "sendButton"
                            primary: true
                            text: chatWindow.companion.chatBusy ? "取消"
                                : chatWindow.screenSendActive ? "看屏发送" : "发送"
                            enabled: chatWindow.companion.chatBusy || (!chatWindow.companion.chatBlocked
                                && (composer.text.trim().length > 0 || chatWindow.selectedAttachments.length > 0))
                            onClicked: {
                                if (chatWindow.companion.chatBusy)
                                    chatWindow.companion.cancelChatReply()
                                else
                                    chatWindow.send()
                            }
                        }
                    }
                }
            }

            LearningPage {
                id: knowledgePage
                companion: chatWindow.companion
            }

            ColumnLayout {
                spacing: 0
                RowLayout {
                    Layout.fillWidth: true
                    Layout.margins: 12
                    Label {
                        Layout.fillWidth: true
                        text: chatWindow.selectedAttachments.length > 0
                            ? "随任务发送 " + chatWindow.selectedAttachments.length + " 个附件路径"
                            : "附件会作为本机任务的文件路径使用"
                        color: Theme.muted
                        wrapMode: Text.Wrap
                    }
                    PaperButton {
                        text: "添加附件"
                            onClicked: attachmentMenu.open()
                    }
                    PaperButton {
                        text: "移除附件"
                        visible: chatWindow.selectedAttachments.length > 0
                        onClicked: chatWindow.selectedAttachments = []
                    }
                }
                ToolsPage {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    companion: chatWindow.companion
                    section: "agent"
                    attachmentSuffix: chatWindow.attachmentPrompt()
                    onTaskSubmitted: chatWindow.selectedAttachments = []
                }
            }

            FocusWindow {
                companion: chatWindow.companion
                reducedMotion: chatWindow.reducedMotion
                onReviewRequested: chatWindow.currentPage = 0
                onSessionStarted: chatWindow.hide()
            }

            ColumnLayout {
                spacing: 0
                PaperTabs {
                    id: settingsTabs
                    objectName: "settingsTabs"
                    Layout.fillWidth: true
                    PaperTab { text: "模型" }
                    PaperTab { text: "角色" }
                    PaperTab { text: "语音" }
                    PaperTab { text: "备份与迁移" }
                    PaperTab { text: "提示词仓库" }
                    PaperTab { text: "诊断" }
                    PaperTab { text: "技能" }
                    PaperTab { text: "用户" }
                    PaperTab { text: "远程" }
                }
                StackLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    currentIndex: settingsTabs.currentIndex
                    ModelSettings {
                        companion: chatWindow.companion
                        shown: chatWindow.visible && chatWindow.currentPage === 4 && settingsTabs.currentIndex === 0
                    }
                    AvatarPage {
                        id: avatarPage
                        companion: chatWindow.companion
                        supports3D: chatWindow.avatarSupported
                        ready: chatWindow.avatarReady
                        capabilities: chatWindow.avatarCapabilities
                        reducedMotion: chatWindow.reducedMotion
                        actions: chatWindow.avatarActions
                        onResizeRequested: percent => chatWindow.resizeAvatarRequested(percent)
                        onPreviewRequested: action => chatWindow.previewRequested(action)
                    }
                    ToolsPage {
                        companion: chatWindow.companion
                        section: "voice"
                    }
                    ToolsPage {
                        companion: chatWindow.companion
                        section: "data"
                        onClearChatRequested: trigger => {
                            clearConversation.returnFocus = trigger
                            clearConversation.open()
                        }
                    }
                    PromptLibrary {
                        companion: chatWindow.companion
                    }
                    DiagnosticsPage {
                        companion: chatWindow.companion
                    }
                    SkillsPage {
                        companion: chatWindow.companion
                    }
                    ProfilePage {
                        companion: chatWindow.companion
                    }
                    RemoteAccessPage {
                        companion: chatWindow.companion
                    }
                }
            }
            PracticePage {}

            GamePage {
                id: gamePage
                companion: chatWindow.companion
                onScreenQuestionRequested: (prompt, screenIndex) => {
                    chatWindow.gameScreenQuestionRequested(prompt, screenIndex)
                }
            }
             }

                RequestDetails {
                    id: requestDetails
                    companion: chatWindow.companion
                    Layout.fillWidth: chatWindow.narrow
                    Layout.fillHeight: !chatWindow.narrow
                    Layout.preferredWidth: chatWindow.narrow ? -1 : 344
                    Layout.preferredHeight: chatWindow.narrow ? 232 : -1
                    visible: chatWindow.detailsOpen && chatWindow.currentPage === 0
                    onCloseRequested: chatWindow.closeDetails()
                }
            }
        }
    }

    Connections {
        target: chatWindow.companion
        function onChatBranchesChanged() { Qt.callLater(chatWindow.syncBranchChoice) }
        function onAgentConfirmationRequested(request, directory, sandbox) {
            confirmAgent.request = request
            confirmAgent.directory = directory
            confirmAgent.sandbox = sandbox
            confirmAgent.open()
        }
        function onTranscriptionReady(text) {
            if (chatWindow.companion.voiceAmbientListening)
                return
            composer.text = composer.text.trim().length > 0
                ? composer.text.trim() + " " + text : text
        }
    }
}
