pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    property string learningNotice: ""
    property var idleReview: ({})
    property string answer: ""
    property var evidence: []
    property string latestAnswer: ""
    property var latestEvidence: []
    property int section: 0
    objectName: "learningPage"
    property string quiz: ""
    property string quizFeedback: ""
    property bool fromStudyQueue: false
    property string sectionNotice: ""
    property bool pasteVisible: false
    property bool evidenceVisible: false
    property bool historicalAnswer: false
    property bool keywordsVisible: false
    property bool libraryVisible: false
    property int libraryOffset: 0
    property var libraryRows: []
    property var libraryUsage: ({})
    property bool libraryHistoryVisible: false
    property int libraryHistoryOffset: 0
    property var libraryHistoryRows: []
    readonly property var librarySourceKeys: ["", "file", "archive", "text", "chat", "unknown"]
    readonly property var librarySourceLabels: [qsTr("全部来源"), qsTr("文件"), qsTr("压缩包"), qsTr("粘贴文本"), qsTr("聊天总结"), qsTr("旧资料")]
    readonly property var libraryTypeKeys: ["", "pdf", "paged", "text"]
    readonly property var libraryTypeLabels: [qsTr("全部类型"), qsTr("PDF"), qsTr("分页资料"), qsTr("文本资料")]
    property var libraryPage: ({})
    property string libraryPdfFile: ""
    property bool libraryOriginal: false
    property string libraryNotice: ""
    readonly property var libraryPreview: companion.documentPreview.id === "library:" + libraryPage.id
        && companion.documentPreview.page === libraryPage.page ? companion.documentPreview : ({})
    property string keywordFilter: ""
    property var keywordSources: []
    readonly property var keywordResult: companion.keywordExtraction
    readonly property bool importing: companion.importingDocuments
    readonly property int importPercent: companion.documentImportPercent
    readonly property var review: companion.documentReview
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}

    function showEvidence(message, snapshot) {
        sectionTabs.currentIndex = 0
        if (message) {
            root.historicalAnswer = true
            root.answer = message.text
            root.evidence = snapshot
        } else {
            root.historicalAnswer = false
            root.answer = root.latestAnswer
            root.evidence = root.latestEvidence
        }
        evidenceVisible = true
        Qt.callLater(function() {
            root.contentItem.contentY = Math.max(0, Math.min(searchCard.y,
                root.contentItem.contentHeight - root.contentItem.height))
            searchField.forceActiveFocus()
        })
    }

    function showPending() {
        sectionTabs.currentIndex = 1
        root.contentItem.contentY = 0
        Qt.callLater(function() { sectionTabs.forceActiveFocus() })
    }

    function showImport() {
        sectionTabs.currentIndex = 0
        Qt.callLater(function() {
            const flickable = root.contentItem
            const target = importCard.mapToItem(flickable.contentItem, 0, 0)
            flickable.contentY = Math.max(0, Math.min(target.y, flickable.contentHeight - flickable.height))
            importButton.forceActiveFocus()
        })
    }

    function showKeywords() {
        sectionTabs.currentIndex = 0
        keywordsVisible = true
        refreshKeywordSources()
        Qt.callLater(function() {
            const flickable = root.contentItem
            const target = keywordCard.mapToItem(flickable.contentItem, 0, 0)
            flickable.contentY = Math.max(0, Math.min(target.y, flickable.contentHeight - flickable.height))
        })
    }

    function showMemory() {
        sectionTabs.currentIndex = 3
        root.contentItem.contentY = 0
        sectionTabs.forceActiveFocus()
    }

    function showStudyPlan(reminders) {
        sectionTabs.currentIndex = 4
        studyDashboard.showPlan(reminders)
        root.contentItem.contentY = 0
    }

    function showIdleReview(review) {
        sectionTabs.currentIndex = 0
        idleReview = review
        Qt.callLater(function() {
            if (idleReviewCard.visible) {
                const flickable = root.contentItem
                const target = idleReviewCard.mapToItem(flickable.contentItem, 0, 0)
                flickable.contentY = Math.max(0, Math.min(target.y - Theme.space8,
                    flickable.contentHeight - flickable.height))
                dismissIdleReview.forceActiveFocus()
            }
        })
    }

    function refreshLibrary() {
        if (!libraryVisible)
            return
        const source = librarySourceKeys[librarySource.currentIndex] || ""
        const type = libraryTypeKeys[libraryType.currentIndex] || ""
        const status = ["", "enabled", "disabled"][libraryStatus.currentIndex] || ""
        const entries = companion.filterLibraryDocuments(libraryFilter.text, libraryOffset, source, type, status)
        if (entries.length === 0 && libraryOffset > 0) {
            applyLibraryFilters()
            return
        }
        libraryRows = entries
    }

    function refreshLibraryDetails() {
        if (!libraryVisible)
            return
        libraryUsage = companion.libraryCapacity()
        if (libraryHistoryVisible)
            libraryHistoryRows = companion.libraryHistory(libraryHistoryOffset)
    }

    function applyLibraryFilters() {
        libraryOffset = 0
        refreshLibrary()
    }

    function libraryEventLabel(kind) {
        const labels = { learn: qsTr("已入库"), library_duplicate: qsTr("重复导入"), library_replace: qsTr("替换版本"),
            library_enable: qsTr("恢复检索"), library_disable: qsTr("停用检索"), library_delete: qsTr("已删除"), library_ocr: qsTr("OCR 复核入库") }
        return labels[kind] || ""
    }

    function showLibrary() {
        sectionTabs.currentIndex = 0
        libraryOffset = 0
        libraryVisible = true
        refreshLibrary()
        refreshLibraryDetails()
        Qt.callLater(function() {
            const flickable = root.contentItem
            const target = libraryFilter.mapToItem(flickable.contentItem, 0, 0)
            flickable.contentY = Math.max(0, Math.min(target.y - Theme.space12,
                flickable.contentHeight - flickable.height))
            libraryFilter.forceActiveFocus()
        })
    }

    function openLibraryPage(id, page, preferOriginal) {
        const previousId = libraryPage.id
        libraryPage = companion.libraryDocumentPage(id, page)
        if (previousId !== id)
            libraryPdfFile = ""
        libraryOriginal = Boolean(libraryPage.pdf && preferOriginal)
        if (libraryOriginal)
            companion.requestLibraryPdf(id, page, libraryPdfFile)
    }

    function openEvidencePage(id, page, blockId) {
        sectionTabs.currentIndex = 0
        libraryVisible = true
        refreshLibrary()
        refreshLibraryDetails()
        openLibraryPage(id, page, !blockId)
        Qt.callLater(function() {
            if (!libraryReading.visible)
                return
            closeLibraryReading.forceActiveFocus()
            const flickable = root.contentItem
            const blockIndex = blockId ? Array.from(root.libraryPage.blocks || []).findIndex(block => block.id === blockId) : -1
            const targetItem = blockIndex >= 0 ? libraryBlockRows.itemAt(blockIndex) : libraryReading
            const target = (targetItem || libraryReading).mapToItem(flickable.contentItem, 0, 0)
            flickable.contentY = Math.max(0, Math.min(target.y - Theme.space8,
                flickable.contentHeight - flickable.height))
        })
    }

    function search() {
        const text = searchField.text.trim()
        if (text.length > 0 && !root.companion.chatBlocked) {
            root.historicalAnswer = false
            root.evidence = []
            root.answer = root.companion.askKnowledge(text)
            root.latestAnswer = root.answer
            root.latestEvidence = root.evidence
        }
    }

    function startStudyReview(missedOnly, documentId) {
        sectionTabs.currentIndex = 2
        fromStudyQueue = true
        quiz = companion.startStudyReview(missedOnly, documentId)
        quizFeedback = ""
        quizAnswer.clear()
        Qt.callLater(function() {
            const flickable = root.contentItem
            const target = quizResult.mapToItem(flickable.contentItem, 0, 0)
            flickable.contentY = Math.max(0, Math.min(target.y - Theme.space12,
                flickable.contentHeight - flickable.height))
            if (root.quiz.startsWith("1."))
                quizAnswer.forceActiveFocus()
        })
    }

    function showStudyReviews() {
        sectionTabs.currentIndex = 4
        studyDashboard.showReviews()
        root.contentItem.contentY = 0
    }

    function refreshKeywordSources() {
        if (!keywordsVisible)
            return
        const selected = keywordSource.currentValue
        keywordSources = companion.keywordDocuments(keywordFilter)
        const found = keywordSource.indexOfValue(selected)
        if (found >= 0)
            keywordSource.currentIndex = found
    }

    Timer {
        id: keywordFilterTimer
        interval: 200
        onTriggered: root.refreshKeywordSources()
    }

    Connections {
        target: root.companion
        function onCharacterChanged() {
            root.idleReview = ({})
            root.answer = ""
            root.evidence = []
            root.latestAnswer = ""
            root.latestEvidence = []
            root.evidenceVisible = false
            root.historicalAnswer = false
        }
        function onKnowledgeAnswerReady(answer) {
            root.latestAnswer = answer
            root.latestEvidence = answer === "检索已取消。" ? [] : Array.from(root.companion.knowledgeEvidence)
            if (root.historicalAnswer)
                return
            root.answer = root.latestAnswer
            root.evidence = root.latestEvidence
        }
        function onKnowledgeChanged() { root.refreshKeywordSources() }
        function onLibraryDocumentDeleted(id) {
            if (root.idleReview.documentId === id)
                root.idleReview = ({})
            if (root.latestEvidence.some(item => item.documentId === id)) {
                root.latestAnswer = ""
                root.latestEvidence = []
            }
            if (!root.historicalAnswer && root.evidence.some(item => item.documentId === id)) {
                root.answer = ""
                root.evidence = []
                root.evidenceVisible = false
            }
            if (root.libraryPage.id === id)
                root.libraryPage = ({})
        }
        function onLibraryDocumentsChanged() {
            root.refreshLibrary()
            root.refreshLibraryDetails()
            if (root.libraryPage.id) {
                root.libraryPage = root.companion.libraryDocumentPage(root.libraryPage.id, root.libraryPage.page)
            }
        }
        function onLibraryIndexFinished(message) {
            root.libraryNotice = message
        }
    }

    PaperDialog {
        id: rebuildIndexConfirmation
        property string documentId: ""
        property string documentName: ""
        title: documentId ? qsTr("重建资料索引") : qsTr("重建全库索引")
        implicitHeight: 246
        acceptLabel: qsTr("重建")
        returnFocus: libraryToggle
        contentItem: Label {
            text: rebuildIndexConfirmation.documentId
                ? qsTr("将重建《%1》的全文索引并重新生成语义索引。资料原文、引用和片段笔记会保留。").arg(rebuildIndexConfirmation.documentName)
                : qsTr("将重建全文索引并逐步重新生成语义索引。资料原文、引用和片段笔记会保留。")
            textFormat: Text.PlainText
            wrapMode: Text.Wrap
            color: Theme.ink
        }
        onAccepted: root.libraryNotice = root.companion.rebuildLibraryIndex(documentId)
            ? "" : qsTr("请等当前任务完成后重试。")
    }

    FileDialog {
        id: documentPicker
        title: "选择要学习的资料"
        fileMode: FileDialog.OpenFiles
        nameFilters: [
            "资料 (*.pdf *.doc *.docx *.docm *.ppt *.pptx *.pptm *.xls *.xlsx *.xlsm *.vsdx *.odt *.ods *.odp *.epub *.html *.htm *.xhtml *.txt *.text *.md *.markdown *.csv *.tsv *.json *.jsonl *.ndjson *.xml *.log *.rst *.yaml *.yml *.toml *.ini *.cfg *.conf *.tex *.sql *.srt *.vtt *.png *.jpg *.jpeg *.bmp *.gif *.tif *.tiff *.webp *.zip *.rar *.7z *.tar *.tar.gz *.tgz *.tar.xz *.txz *.tar.bz2 *.tbz2)",
            "网页 (*.html *.htm *.xhtml)",
            "源码与构建文件 (*.c *.h *.cc *.cpp *.cxx *.hpp *.ixx *.cppm *.py *.js *.jsx *.mjs *.ts *.tsx *.java *.cs *.go *.rs *.qml *.cmake *.mk *.sh *.ps1 *.bat *.css *.vue CMakeLists.txt Makefile GNUmakefile Dockerfile)",
            "所有文件 (*)"
        ]
        onAccepted: root.companion.learnDocumentFiles(Array.from(selectedFiles))
    }

    FileDialog {
        id: librarySourcePicker
        title: "选择此资料的原始 PDF"
        nameFilters: ["PDF (*.pdf)"]
        onAccepted: {
            root.libraryPdfFile = selectedFile
            root.companion.requestLibraryPdf(root.libraryPage.id, root.libraryPage.page, selectedFile)
        }
    }

    FileDialog {
        id: replacementPicker
        property string targetId: ""
        title: "为这份资料选择新版本"
        onAccepted: {
            if (!root.companion.replaceLibraryDocument(targetId, selectedFile))
                root.libraryNotice = "暂时无法开始替换，请等当前任务完成后重试。"
            else
                root.libraryNotice = "正在导入新版本。结果见本页导入状态。"
        }
    }

    PaperDialog {
        id: deleteConfirmation
        title: qsTr("永久删除资料")
        implicitHeight: 258
        destructive: true
        acceptLabel: qsTr("永久删除")
        returnFocus: libraryToggle
        property string documentId: ""
        property string documentName: ""
        contentItem: Label {
            text: qsTr("将从知识库删除《%1》的正文、检索索引及其片段笔记。此操作无法撤销，磁盘上的原始文件会保留。")
                .arg(deleteConfirmation.documentName)
            wrapMode: Text.Wrap
            color: Theme.ink
        }
        onAccepted: {
            root.libraryOffset = 0
            root.libraryNotice = root.companion.deleteLibraryDocument(documentId)
            root.refreshLibrary()
        }
    }

    Dialog {
        id: studyNoteEditor
        property string blockId: ""
        title: qsTr("片段笔记")
        anchors.centerIn: Overlay.overlay
        width: Math.min(430, Overlay.overlay ? Overlay.overlay.width - 32 : 430)
        modal: true
        onOpened: studyNoteText.forceActiveFocus()
        contentItem: ColumnLayout {
            PaperCheck { id: highlightBlock; text: qsTr("收藏并高亮片段") }
            ScrollView {
                Layout.fillWidth: true
                Layout.preferredHeight: 126
                clip: true
                ScrollBar.vertical: PaperScrollBar {}
                DocumentInput {
                    id: studyNoteText
                    placeholderText: qsTr("写下批注。清空批注并取消收藏即可移除。")
                    Accessible.name: qsTr("片段批注")
                }
            }
            PaperNotice { id: studyNoteError; Layout.fillWidth: true; visible: text.length > 0; stateName: "error" }
            RowLayout {
                Layout.alignment: Qt.AlignRight
                PaperButton { text: qsTr("取消"); onClicked: studyNoteEditor.close() }
                PaperButton {
                    text: qsTr("保存")
                    primary: true
                    onClicked: {
                        if (!root.companion.saveStudyNote(studyNoteEditor.blockId, highlightBlock.checked, studyNoteText.text)) {
                            studyNoteError.text = qsTr("无法保存，批注最多 4000 字。")
                            return
                        }
                        root.libraryPage = root.companion.libraryDocumentPage(root.libraryPage.id, root.libraryPage.page)
                        studyNoteEditor.close()
                    }
                }
            }
        }
    }

    PaperDialog {
        id: replaceConfirmation
        title: "替换资料版本"
        implicitHeight: 238
        acceptLabel: "选择新版本"
        contentItem: Label {
            text: "《" + (root.libraryPage.name || "") + "》的旧版本会在新版本成功入库后停用，并可随时恢复。扫描资料需要先完成复核。"
            wrapMode: Text.Wrap
            color: Theme.ink
        }
        onAccepted: {
            replacementPicker.targetId = root.libraryPage.id
            replacementPicker.open()
        }
    }

    FolderDialog {
        id: folderPicker
        title: "选择要学习的文件夹"
        onAccepted: root.companion.learnDocumentFiles([selectedFolder])
    }

    component Card: Frame {
        Layout.fillWidth: true
        padding: Theme.space16
        background: Rectangle {
            radius: Theme.radiusCard
            color: Theme.white
            border.color: Theme.edge
        }
    }

    component CardTitle: Label {
        Layout.fillWidth: true
        color: Theme.ink
        font.pixelSize: Theme.sectionSize
        font.weight: Font.DemiBold
        Accessible.role: Accessible.Heading
    }

    component Wrapped: Label {
        Layout.fillWidth: true
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        color: Theme.ink
        font.pixelSize: Theme.bodySize
        lineHeightMode: Text.FixedHeight
        lineHeight: 22
    }

    component DocumentInput: TextArea {
        id: input
        color: Theme.ink
        placeholderTextColor: Theme.weak
        selectByMouse: true
        textFormat: TextEdit.PlainText
        wrapMode: TextEdit.Wrap
        padding: Theme.space12
        font.pixelSize: Theme.bodySize
        background: Rectangle {
            radius: Theme.radiusSmall
            color: input.enabled ? Theme.white : Theme.disabled
            border.width: input.activeFocus ? 2 : 1
            border.color: input.activeFocus ? Theme.focus : Theme.controlEdge
        }
    }

    ColumnLayout {
        x: Theme.space16
        width: Math.max(0, root.availableWidth - 2 * Theme.space16)
        spacing: Theme.space12

        Item { Layout.preferredHeight: 4 }

        PaperTabs {
            id: sectionTabs
            objectName: "knowledgeSectionTabs"
            Layout.fillWidth: true
            onCurrentIndexChanged: {
                root.section = currentIndex
                root.sectionNotice = ""
            }
            PaperTab { text: "资料" }
            PaperTab { text: "待确认" }
            PaperTab { text: "成长与测验" }
            PaperTab { text: qsTr("记忆") }
            PaperTab { text: qsTr("学习计划") }
        }

        StudyDashboard {
            id: studyDashboard
            Layout.fillWidth: true
            visible: root.section === 4
            companion: root.companion
            onStartReview: (missedOnly, documentId) => root.startStudyReview(missedOnly, documentId)
            onOpenSource: (documentId, page, line, blockId) => root.openEvidencePage(documentId,
                page || root.companion.libraryPageForLine(documentId, line), blockId)
        }

        Card {
            id: idleReviewCard
            visible: root.section === 0 && root.idleReview.title !== undefined
            ColumnLayout {
                width: parent.width
                CardTitle { text: qsTr("桌宠学习建议") }
                Wrapped { text: root.idleReview.title || "" }
                PaperNotice {
                    Layout.fillWidth: true
                    text: root.idleReview.source || ""
                }
                Wrapped {
                    visible: text.length > 0
                    text: root.idleReview.reason || ""
                }
                ScrollView {
                    Layout.fillWidth: true
                    Layout.preferredHeight: Math.min(240, idleReviewBody.contentHeight + 2 * Theme.space12)
                    visible: idleReviewBody.text.length > 0
                    contentWidth: availableWidth
                    clip: true
                    ScrollBar.vertical: PaperScrollBar {}
                    DocumentInput {
                        id: idleReviewBody
                        text: root.idleReview.body || ""
                        readOnly: true
                        Accessible.name: qsTr("学习建议依据")
                    }
                }
                RowLayout {
                    Layout.fillWidth: true
                    PaperButton {
                        text: qsTr("打开复习队列")
                        visible: root.idleReview.kind === "quiz"
                        onClicked: root.showStudyReviews()
                    }
                    PaperButton {
                        text: qsTr("查看来源页")
                        visible: !!root.idleReview.documentId
                        enabled: !root.companion.documentPreview.loading
                        onClicked: root.openEvidencePage(root.idleReview.documentId, root.idleReview.page
                            || root.companion.libraryPageForLine(root.idleReview.documentId, root.idleReview.line || 1))
                    }
                    PaperButton {
                        text: qsTr("重新查知识库")
                        visible: !!root.idleReview.query
                        enabled: !root.companion.chatBlocked
                        onClicked: {
                            searchField.text = root.idleReview.query
                            root.search()
                            root.showEvidence(null, [])
                        }
                    }
                    PaperButton {
                        id: dismissIdleReview
                        text: qsTr("收起")
                        onClicked: root.idleReview = ({})
                    }
                }
            }
        }

        Card {
            id: importCard
            visible: root.section === 0
            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                RowLayout {
                    Layout.fillWidth: true
                    CardTitle { text: "本地知识库" }
                    PaperCheck {
                        text: "勿扰"
                        checked: root.companion.doNotDisturb
                        onToggled: root.companion.doNotDisturb = checked
                    }
                    PaperCheck {
                        text: "主动学习建议"
                        checked: root.companion.learningPrompts
                        onToggled: root.companion.learningPrompts = checked
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    text: root.companion.knowledgeReady
                        ? (root.companion.growthProfile.documents || 0) + " 份文档 · "
                            + (root.companion.growthProfile.blocks || 0) + " 个可检索知识块"
                        : "本地知识库暂不可用。请检查项目数据目录。"
                    stateName: root.companion.knowledgeReady ? "neutral" : "error"
                }
                RowLayout {
                    PaperButton {
                        id: importButton
                        text: "导入文档"
                        primary: true
                        enabled: root.companion.knowledgeReady && !root.companion.busy
                        onClicked: documentPicker.open()
                    }
                    PaperButton {
                        text: "导入文件夹"
                        enabled: root.companion.knowledgeReady && !root.companion.busy
                        onClicked: folderPicker.open()
                    }
                    PaperButton {
                        text: root.pasteVisible ? "收起文本输入" : "粘贴文档"
                        enabled: root.companion.knowledgeReady && !root.companion.busy
                        onClicked: root.pasteVisible = !root.pasteVisible
                    }
                    Item { Layout.fillWidth: true }
                }
                RowLayout {
                    Layout.fillWidth: true
                    visible: root.importing || root.importPercent === 100
                    PaperNotice {
                        Layout.fillWidth: true
                        text: root.importPercent === 100 ? "本批处理完成 · 100%"
                            : (root.importPercent >= 0 ? "预计进度 " + root.importPercent + "% · " : "")
                                + root.companion.documentImportStatus
                        stateName: root.importing ? "busy" : "neutral"
                    }
                    PaperButton {
                        text: "取消导入"
                        visible: root.importing
                        onClicked: root.companion.cancelDocumentImport()
                    }
                }
                ScrollView {
                    Layout.fillWidth: true
                    Layout.preferredHeight: Math.min(200, importResult.contentHeight + 2 * Theme.space12)
                    visible: !root.importing && importResult.text.length > 0
                    contentWidth: availableWidth
                    ScrollBar.vertical: PaperScrollBar {}
                    DocumentInput {
                        id: importResult
                        text: root.companion.documentImportStatus
                        readOnly: true
                        Accessible.name: "逐文件导入结果"
                    }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    visible: root.pasteVisible
                    PaperField { id: documentName; Layout.fillWidth: true; placeholderText: "文档名" }
                    ScrollView {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 96
                        ScrollBar.vertical: PaperScrollBar {}
                        DocumentInput { id: documentText; placeholderText: "粘贴文档内容"; Accessible.name: placeholderText }
                    }
                    PaperButton {
                        text: "开始学习"
                        enabled: documentText.text.trim().length > 0 && !root.companion.busy
                        onClicked: {
                            root.learningNotice = root.companion.learnDocumentText(documentName.text, documentText.text)
                        }
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: root.learningNotice
                    stateName: root.importing ? "busy" : "neutral"
                }
            }
        }

        Card {
            id: libraryCard
            visible: root.section === 0
            ColumnLayout {
                width: parent.width
                PaperButton {
                    id: libraryToggle
                    objectName: "libraryToggle"
                    text: root.libraryVisible ? "收起已入库资料" : "管理已入库资料"
                    leadingGlyph: root.libraryVisible ? "down" : "right"
                    onClicked: {
                        root.libraryVisible = !root.libraryVisible
                        if (root.libraryVisible) {
                            root.refreshLibrary()
                            root.refreshLibraryDetails()
                        }
                    }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    visible: root.libraryVisible
                    spacing: Theme.space8
                    PaperNotice {
                        Layout.fillWidth: true
                        visible: text.length > 0
                        text: root.companion.rebuildingLibraryIndex ? qsTr("正在后台重建全文索引…") : root.libraryNotice
                        stateName: root.companion.rebuildingLibraryIndex ? "busy" : "neutral"
                    }
                    PaperNotice {
                        Layout.fillWidth: true
                        visible: root.libraryUsage.documents !== undefined
                        text: qsTr("资料 %1 份 · 启用 %2 份 · 可检索片段 %3 / %4 · 数据库 %5 MiB")
                            .arg(root.libraryUsage.documents || 0).arg(root.libraryUsage.enabled || 0)
                            .arg(root.libraryUsage.searchable || 0).arg(root.libraryUsage.blocks || 0)
                            .arg(((root.libraryUsage.bytes || 0) / 1048576).toFixed(1))
                    }
                    PaperField {
                        id: libraryFilter
                        Layout.fillWidth: true
                        placeholderText: "按资料名称筛选"
                        Accessible.name: placeholderText
                        onTextChanged: libraryFilterTimer.restart()
                        Timer {
                            id: libraryFilterTimer
                            interval: 180
                            onTriggered: root.applyLibraryFilters()
                        }
                    }
                    Flow {
                        Layout.fillWidth: true
                        spacing: Theme.space8
                        PaperChoice {
                            id: librarySource
                            model: root.librarySourceLabels
                            accessibleLabel: qsTr("筛选资料来源")
                            onActivated: root.applyLibraryFilters()
                        }
                        PaperChoice {
                            id: libraryType
                            model: root.libraryTypeLabels
                            accessibleLabel: qsTr("筛选资料类型")
                            onActivated: root.applyLibraryFilters()
                        }
                        PaperChoice {
                            id: libraryStatus
                            model: [qsTr("全部状态"), qsTr("参与检索"), qsTr("已停用")]
                            accessibleLabel: qsTr("筛选资料状态")
                            onActivated: root.applyLibraryFilters()
                        }
                    }
                    PaperNotice {
                        Layout.fillWidth: true
                        visible: root.libraryRows.length === 0
                        text: libraryFilter.text.length || librarySource.currentIndex > 0 || libraryType.currentIndex > 0 || libraryStatus.currentIndex > 0
                            ? qsTr("未找到符合筛选条件的资料。") : qsTr("还没有已入库资料。")
                    }
                    Repeater {
                        model: root.libraryRows.slice(0, 12)
                        delegate: RowLayout {
                            required property var modelData
                            Layout.fillWidth: true
                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: Theme.space4
                                Wrapped { text: modelData.name }
                                StatusLabel {
                                    text: (root.librarySourceLabels[root.librarySourceKeys.indexOf(modelData.source)] || qsTr("旧资料"))
                                        + " · " + (root.libraryTypeLabels[root.libraryTypeKeys.indexOf(modelData.type)] || qsTr("文本资料"))
                                    stateName: "neutral"
                                }
                            }
                            StatusLabel {
                                text: modelData.enabled ? "参与检索" : "已停用"
                                stateName: modelData.enabled ? "done" : "neutral"
                            }
                            PaperButton {
                                compact: true
                                text: "阅读"
                                enabled: !root.companion.documentPreview.loading
                                onClicked: root.openEvidencePage(modelData.id, 1)
                            }
                        }
                    }
                    RowLayout {
                        visible: root.libraryOffset > 0 || root.libraryRows.length > 12
                        PaperButton {
                            text: "上一批"
                            enabled: root.libraryOffset > 0
                            onClicked: {
                                root.libraryOffset -= 12
                                root.refreshLibrary()
                            }
                        }
                        PaperButton {
                            text: "下一批"
                            enabled: root.libraryRows.length > 12
                            onClicked: {
                                root.libraryOffset += 12
                                root.refreshLibrary()
                            }
                        }
                    }
                    Flow {
                        Layout.fillWidth: true
                        spacing: Theme.space8
                        PaperButton {
                            text: qsTr("重建全库索引")
                            enabled: root.companion.knowledgeReady && !root.companion.busy && !root.companion.documentPreview.loading
                            onClicked: {
                                rebuildIndexConfirmation.documentId = ""
                                rebuildIndexConfirmation.documentName = ""
                                rebuildIndexConfirmation.open()
                            }
                        }
                        PaperButton {
                            text: qsTr("导入与变更记录")
                            leadingGlyph: root.libraryHistoryVisible ? "down" : "right"
                            onClicked: {
                                root.libraryHistoryVisible = !root.libraryHistoryVisible
                                root.libraryHistoryOffset = 0
                                root.refreshLibraryDetails()
                            }
                        }
                    }
                    ColumnLayout {
                        Layout.fillWidth: true
                        visible: root.libraryHistoryVisible
                        spacing: Theme.space4
                        Wrapped { visible: root.libraryHistoryRows.length === 0; text: qsTr("暂无资料操作记录。"); color: Theme.muted }
                        Repeater {
                            model: root.libraryHistoryVisible ? root.libraryHistoryRows.slice(0, 12) : []
                            delegate: Wrapped {
                                required property var modelData
                                text: new Date(modelData.time).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm") + " · "
                                    + root.libraryEventLabel(modelData.kind) + " · " + modelData.name
                            }
                        }
                        RowLayout {
                            visible: root.libraryHistoryOffset > 0 || root.libraryHistoryRows.length > 12
                            PaperButton {
                                text: qsTr("上一批记录")
                                enabled: root.libraryHistoryOffset > 0
                                onClicked: {
                                    root.libraryHistoryOffset -= 12
                                    root.refreshLibraryDetails()
                                }
                            }
                            PaperButton {
                                text: qsTr("下一批记录")
                                enabled: root.libraryHistoryRows.length > 12
                                onClicked: {
                                    root.libraryHistoryOffset += 12
                                    root.refreshLibraryDetails()
                                }
                            }
                        }
                    }
                    Card {
                        id: libraryReading
                        visible: !!root.libraryPage.id
                        ColumnLayout {
                            width: parent.width
                            CardTitle { text: root.libraryPage.name || "" }
                            Wrapped {
                                text: root.libraryPage.created ? "入库时间  "
                                    + new Date(root.libraryPage.created).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm") : ""
                            }
                            PaperCheck {
                                objectName: "documentRemoteAccess"
                                text: qsTr("允许已授权的远程模型引用此资料")
                                checked: !!root.libraryPage.remoteAllowed
                                enabled: !root.companion.busy
                                onToggled: {
                                    if (!root.companion.setLibraryDocumentRemoteAllowed(root.libraryPage.id, checked)) {
                                        checked = Qt.binding(function() { return !!root.libraryPage.remoteAllowed })
                                        root.libraryNotice = qsTr("无法更新资料的远程权限。")
                                    } else
                                        root.libraryNotice = ""
                                }
                            }
                            Wrapped {
                                visible: root.companion.knowledgeStaysLocal
                                text: qsTr("全局开关已设为仅本机处理。")
                                color: Theme.muted
                            }
                            Flow {
                                Layout.fillWidth: true
                                spacing: Theme.space8
                                PaperButton {
                                    text: root.libraryPage.enabled ? "停用检索" : "恢复检索"
                                    enabled: !root.companion.busy
                                    onClicked: {
                                        if (root.companion.setLibraryDocumentEnabled(root.libraryPage.id, !root.libraryPage.enabled))
                                            root.libraryNotice = ""
                                        else
                                            root.libraryNotice = "无法更新资料状态，请重试。"
                                    }
                                }
                                PaperButton {
                                    text: "替换版本"
                                    enabled: !root.companion.busy
                                    onClicked: replaceConfirmation.open()
                                }
                                PaperButton {
                                    text: qsTr("重建资料索引")
                                    enabled: !root.companion.busy && !root.companion.documentPreview.loading
                                    onClicked: {
                                        rebuildIndexConfirmation.documentId = root.libraryPage.id
                                        rebuildIndexConfirmation.documentName = root.libraryPage.name
                                        rebuildIndexConfirmation.open()
                                    }
                                }
                                PaperButton {
                                    objectName: "deleteLibraryDocument"
                                    text: qsTr("删除资料")
                                    danger: true
                                    enabled: !root.companion.busy && !root.companion.documentPreview.loading
                                    onClicked: {
                                        deleteConfirmation.documentId = root.libraryPage.id
                                        deleteConfirmation.documentName = root.libraryPage.name
                                        deleteConfirmation.open()
                                    }
                                }
                                PaperButton {
                                    id: closeLibraryReading
                                    text: "收起阅读"
                                    onClicked: root.libraryPage = ({})
                                }
                            }
                            Flow {
                                Layout.fillWidth: true
                                spacing: Theme.space8
                                PaperButton {
                                    text: "上一页"
                                    enabled: root.libraryPage.page > 1 && !root.companion.documentPreview.loading
                                    onClicked: root.openLibraryPage(root.libraryPage.id, root.libraryPage.page - 1, root.libraryOriginal)
                                }
                                StatusLabel {
                                    text: (root.libraryPage.paged ? "原页 " : "文本段 ")
                                        + (root.libraryPage.page || 1) + " / " + (root.libraryPage.pageCount || 1)
                                }
                                PaperButton {
                                    text: "下一页"
                                    enabled: root.libraryPage.page < root.libraryPage.pageCount && !root.companion.documentPreview.loading
                                    onClicked: root.openLibraryPage(root.libraryPage.id, root.libraryPage.page + 1, root.libraryOriginal)
                                }
                                PaperButton {
                                    visible: !!root.libraryPage.pdf
                                    text: root.libraryOriginal ? "查看入库文字" : "查看 PDF 原页"
                                    enabled: !root.companion.documentPreview.loading
                                    onClicked: root.openLibraryPage(root.libraryPage.id, root.libraryPage.page, !root.libraryOriginal)
                                }
                            }
                            Image {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 360
                                visible: root.libraryOriginal && !!root.libraryPreview.image
                                source: visible ? root.libraryPreview.image : ""
                                fillMode: Image.PreserveAspectFit
                                asynchronous: true
                                cache: false
                                Accessible.name: "资料 PDF 原页"
                            }
                            PaperButton {
                                visible: root.libraryOriginal && !!root.libraryPreview.image
                                text: "放大原页"
                                onClicked: {
                                    fullPage.image = root.libraryPreview.image
                                    fullPage.open()
                                }
                            }
                            PaperNotice {
                                visible: root.libraryOriginal && !root.libraryPreview.image
                                Layout.fillWidth: true
                                text: root.libraryPreview.loading ? "正在读取 PDF 原页…"
                                    : root.libraryPreview.error || "暂无 PDF 原页。"
                            }
                            PaperButton {
                                visible: root.libraryOriginal && !root.libraryPreview.image && !root.libraryPreview.loading
                                text: "选择原 PDF"
                                onClicked: librarySourcePicker.open()
                            }
                            ScrollView {
                                Layout.fillWidth: true
                                Layout.preferredHeight: Math.min(360, libraryBody.implicitHeight + 6)
                                visible: !root.libraryOriginal
                                clip: true
                                ScrollBar.vertical: PaperScrollBar {}
                                DocumentInput {
                                    id: libraryBody
                                    text: root.libraryPage.text || ""
                                    placeholderText: "本页没有入库文字"
                                    font.family: "Consolas"
                                    readOnly: true
                                    wrapMode: TextEdit.NoWrap
                                    Accessible.name: "入库文字"
                                }
                            }
                            Repeater {
                                id: libraryBlockRows
                                model: root.libraryPage.blocks || []
                                delegate: ColumnLayout {
                                    required property var modelData
                                    property bool showExcerpt: false
                                    Layout.fillWidth: true
                                    Wrapped {
                                        text: "第 " + modelData.firstLine + "–" + modelData.lastLine + " 行 · "
                                            + (modelData.active && root.libraryPage.enabled
                                                ? "置信度" + (modelData.confidence > 0 ? "高" : modelData.confidence < 0 ? "低" : "中")
                                                : "未参与检索")
                                    }
                                    Frame {
                                        Layout.fillWidth: true
                                        padding: modelData.highlighted ? Theme.space8 : 0
                                        background: Rectangle { color: modelData.highlighted ? Theme.goldPale : "transparent"; radius: Theme.radiusSmall }
                                        contentItem: Wrapped { text: modelData.summary || modelData.heading || "" }
                                    }
                                    Wrapped { visible: !!modelData.note; text: modelData.note || ""; color: Theme.muted }
                                    Flow {
                                        Layout.fillWidth: true
                                        spacing: Theme.space8
                                        PaperButton {
                                            compact: true
                                            text: showExcerpt ? qsTr("收起片段原文") : qsTr("查看片段原文")
                                            leadingGlyph: showExcerpt ? "down" : "right"
                                            onClicked: showExcerpt = !showExcerpt
                                        }
                                        PaperButton {
                                            compact: true
                                            text: modelData.active ? qsTr("排除片段") : qsTr("恢复片段")
                                            enabled: !root.companion.busy
                                            onClicked: {
                                                const saved = root.companion.setLibraryBlockActive(root.libraryPage.id, modelData.id, !modelData.active)
                                                root.libraryNotice = saved ? "" : qsTr("无法更新片段状态，请重试。")
                                            }
                                        }
                                        PaperButton {
                                            objectName: "blockRemoteAccess"
                                            compact: true
                                            text: modelData.remoteAllowed ? qsTr("设为仅本机") : qsTr("允许远程引用片段")
                                            enabled: !root.companion.busy && !!root.libraryPage.remoteAllowed
                                            onClicked: {
                                                const saved = root.companion.setLibraryBlockRemoteAllowed(root.libraryPage.id, modelData.id,
                                                                                                          !modelData.remoteAllowed)
                                                root.libraryNotice = saved ? "" : qsTr("无法更新片段的远程权限。")
                                            }
                                            ToolTip.visible: hovered
                                            ToolTip.text: modelData.remoteAllowed ? qsTr("限制此片段留在本机") : qsTr("允许已授权的远程模型引用")
                                        }
                                        PaperButton {
                                            compact: true
                                            text: modelData.highlighted || modelData.note ? qsTr("编辑笔记") : qsTr("笔记 / 收藏")
                                            onClicked: {
                                                studyNoteEditor.blockId = modelData.id
                                                highlightBlock.checked = modelData.highlighted
                                                studyNoteText.text = modelData.note
                                                studyNoteError.text = ""
                                                studyNoteEditor.open()
                                            }
                                        }
                                    }
                                    Loader {
                                        Layout.fillWidth: true
                                        active: showExcerpt
                                        visible: active
                                        sourceComponent: DocumentInput { text: modelData.excerpt; readOnly: true; Accessible.name: qsTr("片段原文") }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        Card {
            id: reviewCard
            objectName: "ocrReviewCard"
            visible: root.section === 0 && !!root.review.name

            property int startPage: 1
            property int batchSize: 10
            property var edits: ({})
            property var deferred: ({})
            property string notice: ""
            property int previewPage: 0
            readonly property string draftId: root.review.id || ""
            readonly property var pending: root.review.pendingPages || []
            readonly property int batchStart: {
                const index = pending.findIndex(page => page >= startPage)
                return index < 0 ? 0 : index
            }
            readonly property var batch: pending.length
                ? root.companion.documentReviewBatch(draftId, pending[batchStart], batchSize) : []
            readonly property var selectedPages: batch.filter(entry => !isDeferred(entry))
            readonly property var aiResult: root.companion.aiProofreading.draft === draftId
                ? root.companion.aiProofreading : ({})
            readonly property var suggestedPages: selectedPages.map(entry => entry.page)
                .filter(page => (aiResult.pages?.[String(page)]?.changes || []).length > 0)
            readonly property bool usable: !root.companion.busy && pending.length > 0
                && !(root.companion.documentPreview.loading && root.companion.documentPreview.retrying)

            onDraftIdChanged: {
                startPage = 1
                edits = ({})
                deferred = ({})
                previewPage = 0
                notice = ""
            }

            onBatchChanged: {
                if (reviewScroll.contentItem)
                    reviewScroll.contentItem.contentY = 0
                if (!batch.some(entry => entry.page === previewPage))
                    previewPage = 0
            }

            function moveBatch(offset) {
                startPage = pending[Math.max(0, Math.min(pending.length - 1, batchStart + offset))]
                notice = ""
            }

            function jumpToPage(number) {
                if (pending.includes(number)) {
                    startPage = number
                    notice = ""
                } else {
                    notice = "第 " + number + " 页当前无需复核。"
                }
            }

            function isDeferred(entry) {
                return deferred[entry.page] ?? entry.deferred
            }

            function showPreview(page) {
                previewPage = page
                root.companion.requestDocumentPreview(draftId, page, "")
            }

            function stepPreview(page, offset) {
                const index = pending.indexOf(page) + offset
                if (index < 0 || index >= pending.length)
                    return
                startPage = pending[index]
                showPreview(startPage)
            }

            function confirmBatch() {
                const id = draftId
                const next = batch[batch.length - 1].page + 1
                const pages = selectedPages.map(entry => ({
                    page: entry.page, text: edits[entry.page] ?? entry.text
                }))
                const invalid = pages.find(entry => !entry.text.trim().length)
                if (invalid) {
                    notice = "请先补全第 " + invalid.page + " 页的文字，或暂缓该页。"
                    return
                }
                if (!root.companion.confirmDocumentReviewBatch(id, pages)) {
                    notice = "本批复核未保存。请检查编辑内容后重试。"
                    return
                }
                if (draftId === id) {
                    const remainingDeferred = Object.assign({}, deferred)
                    for (const entry of pages) {
                        delete edits[entry.page]
                        delete remainingDeferred[entry.page]
                    }
                    deferred = remainingDeferred
                    startPage = next
                    notice = ""
                }
            }

            function startAiReview(id, pages, images, destination) {
                notice = ""
                if (!root.companion.startAiProofreading(id, pages, images, destination))
                    notice = "无法开始 AI 复核。请检查模型设置和当前草稿，然后重试。"
            }

            function requestAiReview(pages) {
                if (root.companion.modelDestinationLocal) {
                    startAiReview(draftId, pages, visualReview.checked, "")
                } else if (root.companion.knowledgeStaysLocal) {
                    notice = qsTr("知识库仅本机处理已开启。可配置本机模型进行复核。")
                } else {
                    approveAiReview.draft = draftId
                    approveAiReview.pages = pages
                    approveAiReview.images = visualReview.checked
                    approveAiReview.destination = root.companion.modelDestination
                    approveAiReview.open()
                }
            }

            function applyAiSuggestions(pages) {
                const previous = edits
                const updated = Object.assign({}, edits)
                for (const page of pages)
                    delete updated[page]
                edits = updated
                notice = root.companion.applyAiProofreading(draftId, pages)
                if (notice.length)
                    edits = previous
            }

            PaperDialog {
                id: approveAiReview
                title: "将本批资料发送给配置的模型？"
                acceptLabel: "发送并复核"
                implicitHeight: 260
                property string draft
                property var pages: []
                property bool images: false
                property string destination
                contentItem: Label {
                    text: "将向以下地址发送所选 " + approveAiReview.pages.length + " 页的 OCR 文字及已有 PDF 文字层"
                        + (approveAiReview.images ? "，并逐页发送 PDF 原页图像。" : "。") + "\n\n" + approveAiReview.destination
                    textFormat: Text.PlainText
                    color: Theme.ink
                    wrapMode: Text.WrapAnywhere
                }
                onAccepted: reviewCard.startAiReview(draft, pages, images, destination)
            }

            FileDialog {
                id: previewPicker
                property string draft: ""
                property int page: 0
                title: "选择生成此草稿的原 PDF"
                fileMode: FileDialog.OpenFile
                nameFilters: ["PDF (*.pdf)"]
                onAccepted: root.companion.requestDocumentPreview(draft, page, selectedFile)
            }

            PaperDialog {
                id: discardReview
                objectName: "discardReviewDialog"
                property string draft: ""
                property string fileName: ""
                property int savedPages: 0
                title: "放弃 OCR 草稿"
                acceptLabel: "放弃草稿"
                destructive: true
                returnFocus: discardButton
                implicitHeight: 286
                contentItem: ScrollView {
                    id: discardMessageScroll
                    contentWidth: availableWidth
                    clip: true
                    ScrollBar.vertical: PaperScrollBar {}
                    Label {
                        width: discardMessageScroll.availableWidth
                        text: "《" + discardReview.fileName + "》的整份 OCR 草稿将被删除，含 "
                            + discardReview.savedPages + " 页已可入库的文字，以及暂缓标记和未确认的修改。此操作无法撤销。"
                        wrapMode: Text.Wrap
                        textFormat: Text.PlainText
                        color: Theme.ink
                    }
                }
                onAccepted: root.companion.discardDocumentReview(draft)
            }

            Dialog {
                id: fullPage
                property url image
                title: "PDF 原页"
                anchors.centerIn: Overlay.overlay
                modal: true
                standardButtons: Dialog.Close
                width: Math.min(root.width - 24, 920)
                height: Math.min(root.height - 24, 900)
                contentItem: ScrollView {
                    clip: true
                    contentWidth: availableWidth
                    ScrollBar.vertical: PaperScrollBar {}
                    Image {
                        width: Math.max(320, fullPage.width - 32)
                        height: sourceSize.width > 0 ? width * sourceSize.height / sourceSize.width : 0
                        source: fullPage.visible ? fullPage.image : ""
                        fillMode: Image.PreserveAspectFit
                        asynchronous: true
                        cache: false
                    }
                }
            }

            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                CardTitle { text: "OCR 文字复核" }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: !!root.review.replacement
                    text: "正在复核替换版本。全部确认并入库后，旧资料才会停用。"
                }
                PaperChoice {
                    id: reviewSource
                    objectName: "ocrReviewSource"
                    Layout.fillWidth: true
                    visible: model.length > 1
                    model: root.companion.documentReviewQueue
                    textRole: "label"
                    valueRole: "id"
                    currentIndex: Math.max(0, model.findIndex(entry => entry.id === reviewCard.draftId))
                    accessibleLabel: "选择要复核的文件"
                    enabled: !root.companion.busy
                    onActivated: {
                        root.companion.selectDocumentReview(currentValue)
                        currentIndex = Qt.binding(() => Math.max(0, model.findIndex(entry => entry.id === reviewCard.draftId)))
                    }
                }
                Wrapped {
                    visible: !reviewSource.visible
                    text: root.review.name ? (reviewCard.pending.length
                        ? "《" + root.review.name + "》还有 " + root.review.remaining + " 页待核对"
                        : "《" + root.review.name + "》已核对，等待保存") : ""
                }
                Wrapped {
                    visible: reviewCard.pending.length > 0
                    text: "对照原文件核对本批文字。暂缓的页面可以稍后处理，全部确认后入库。"
                    color: Theme.muted
                }
                Flow {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    visible: reviewCard.pending.length > 0
                    PaperButton {
                        objectName: "startAiReview"
                        text: "AI 复核本批"
                        enabled: reviewCard.usable && root.companion.configured && reviewCard.selectedPages.length > 0
                        onClicked: reviewCard.requestAiReview(reviewCard.selectedPages.map(entry => entry.page))
                    }
                    PaperCheck {
                        id: visualReview
                        visible: !!root.review.pdf
                        enabled: reviewCard.usable
                        text: "用 PDF 原页核对（需视觉模型）"
                    }
                    PaperButton {
                        text: "采用本批 " + reviewCard.suggestedPages.length + " 页的 AI 建议"
                        visible: reviewCard.suggestedPages.length > 0
                        enabled: reviewCard.usable
                        onClicked: reviewCard.applyAiSuggestions(reviewCard.suggestedPages)
                    }
                    PaperButton {
                        text: "取消 AI 复核"
                        visible: !!reviewCard.aiResult.running
                        onClicked: root.companion.cancelAiProofreading()
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: reviewCard.aiResult.status || ""
                    stateName: reviewCard.aiResult.running ? "busy" : "neutral"
                }
                Flow {
                    Layout.fillWidth: true
                    visible: reviewCard.pending.length > 0
                    spacing: Theme.space8
                    PaperButton {
                        text: "上一批"
                        enabled: reviewCard.usable && reviewCard.batchStart > 0
                        onClicked: reviewCard.moveBatch(-reviewCard.batchSize)
                    }
                    PaperButton {
                        text: "下一批"
                        enabled: reviewCard.usable && reviewCard.batchStart + reviewCard.batch.length < reviewCard.pending.length
                        onClicked: reviewCard.moveBatch(reviewCard.batch.length)
                    }
                    PaperChoice {
                        width: 114
                        model: [1, 10, 20, 50]
                        currentIndex: 1
                        accessibleLabel: "每批页数"
                        displayText: "每批 " + currentText + " 页"
                        optionSuffix: " 页"
                        enabled: reviewCard.usable
                        onActivated: reviewCard.batchSize = Number(currentText)
                    }
                    PaperField {
                        id: reviewPageNumber
                        width: 82
                        placeholderText: "原页码"
                        Accessible.name: placeholderText
                        enabled: reviewCard.usable
                        inputMethodHints: Qt.ImhDigitsOnly
                        validator: IntValidator { bottom: 1; top: root.review.pageCount || 1 }
                        onAccepted: reviewCard.jumpToPage(Number(text))
                    }
                    PaperButton {
                        text: "跳转"
                        enabled: reviewCard.usable && reviewPageNumber.acceptableInput
                        onClicked: reviewCard.jumpToPage(Number(reviewPageNumber.text))
                    }
                }
                Wrapped {
                    visible: reviewCard.batch.length > 0
                    text: {
                        const entries = reviewCard.batch
                        if (!entries.length)
                            return ""
                        const first = entries[0].page
                        const last = entries[entries.length - 1].page
                        return (first === last ? "第 " + first + " 页" : "第 " + first + " 至 " + last + " 页")
                            + " · 本批 " + entries.length + " 个待核对页"
                    }
                    color: Theme.muted
                }
                ScrollView {
                    id: reviewScroll
                    objectName: "ocrReviewScroll"
                    Layout.fillWidth: true
                    Layout.preferredHeight: Math.max(250, Math.min(460, root.height * 0.60))
                    contentWidth: availableWidth
                    clip: true
                    visible: reviewCard.batch.length > 0
                    ScrollBar.vertical: PaperScrollBar {}
                    ColumnLayout {
                        width: reviewScroll.availableWidth
                        spacing: Theme.space12
                        Repeater {
                            model: reviewCard.batch
                            delegate: Card {
                                id: reviewEntry
                                objectName: "ocrReviewPage" + modelData.page
                                required property var modelData
                                property bool showReference: false
                                property bool showAiChanges: false
                                readonly property var aiPage: reviewCard.aiResult.pages?.[String(modelData.page)] || ({})
                                readonly property var aiChanges: aiPage.changes || []
                                readonly property bool matchingPreview: root.companion.documentPreview.id === reviewCard.draftId
                                    && root.companion.documentPreview.page === modelData.page
                                readonly property var pagePreview: matchingPreview ? root.companion.documentPreview : ({})
                                padding: Theme.space12

                                ColumnLayout {
                                    width: parent.width
                                    spacing: Theme.space8
                                    RowLayout {
                                        Layout.fillWidth: true
                                        CardTitle { text: "第 " + reviewEntry.modelData.page + " 页" }
                                        PaperCheck {
                                            text: "暂缓本页"
                                            Accessible.name: "暂缓第 " + reviewEntry.modelData.page + " 页"
                                            enabled: reviewCard.usable
                                            checked: reviewCard.isDeferred(reviewEntry.modelData)
                                            onToggled: {
                                                const page = reviewEntry.modelData.page
                                                const flags = Object.assign({}, reviewCard.deferred)
                                                flags[page] = checked
                                                reviewCard.deferred = flags
                                                if (!root.companion.editDocumentReviewPage(reviewCard.draftId, page, reviewText.text, checked))
                                                    reviewCard.notice = "未能续存暂缓标记。"
                                            }
                                        }
                                    }
                                    PaperNotice {
                                        Layout.fillWidth: true
                                        visible: reviewEntry.modelData.ocrMissing
                                            && (!reviewText.text.trim().length || !!reviewEntry.pagePreview.notice)
                                        text: reviewEntry.pagePreview.retrying && reviewEntry.pagePreview.loading ? "正在重试本页 OCR…"
                                            : reviewEntry.pagePreview.retrying && reviewEntry.pagePreview.error ? reviewEntry.pagePreview.error
                                            : reviewEntry.pagePreview.notice || "这一页尚未识别到文字，可重试或对照原页补录。"
                                    }
                                    Flow {
                                        Layout.fillWidth: true
                                        visible: root.review.pdf || !!reviewEntry.modelData.selectableText
                                        spacing: Theme.space8
                                        PaperButton {
                                            visible: !!root.review.pdf
                                            text: reviewCard.previewPage === reviewEntry.modelData.page ? "收起原页" : "对照原页"
                                            enabled: reviewCard.previewPage === reviewEntry.modelData.page
                                                || !root.companion.documentPreview.loading
                                            onClicked: {
                                                if (reviewCard.previewPage === reviewEntry.modelData.page)
                                                    reviewCard.previewPage = 0
                                                else
                                                    reviewCard.showPreview(reviewEntry.modelData.page)
                                            }
                                        }
                                        PaperButton {
                                            visible: !!root.review.pdf && reviewEntry.modelData.ocrMissing && !reviewText.text.trim().length
                                            text: "重试本页 OCR"
                                            enabled: reviewCard.usable && !root.companion.documentPreview.loading
                                            onClicked: {
                                                delete reviewCard.edits[reviewEntry.modelData.page]
                                                root.companion.retryDocumentOcr(reviewCard.draftId, reviewEntry.modelData.page)
                                            }
                                        }
                                        PaperButton {
                                            visible: !!reviewEntry.modelData.selectableText
                                            text: reviewEntry.showReference ? "收起原文字层" : "查看原文字层"
                                            onClicked: reviewEntry.showReference = !reviewEntry.showReference
                                        }
                                    }
                                    DocumentInput {
                                        Layout.fillWidth: true
                                        visible: reviewEntry.showReference
                                        text: reviewEntry.modelData.selectableText || ""
                                        Accessible.name: "第 " + reviewEntry.modelData.page + " 页的 PDF 原文字层"
                                        readOnly: true
                                    }
                                    PaperNotice {
                                        Layout.fillWidth: true
                                        visible: text.length > 0
                                        text: reviewEntry.aiPage.status || ""
                                    }
                                    Flow {
                                        Layout.fillWidth: true
                                        spacing: Theme.space8
                                        visible: reviewEntry.aiChanges.length > 0
                                        PaperButton {
                                            text: reviewEntry.showAiChanges ? "收起 AI 建议" : "查看 AI 建议"
                                            onClicked: reviewEntry.showAiChanges = !reviewEntry.showAiChanges
                                        }
                                        PaperButton {
                                            text: "采用本页建议"
                                            enabled: reviewCard.usable && !reviewCard.isDeferred(reviewEntry.modelData)
                                            onClicked: reviewCard.applyAiSuggestions([reviewEntry.modelData.page])
                                        }
                                    }
                                    Repeater {
                                        model: reviewEntry.showAiChanges ? reviewEntry.aiChanges : []
                                        delegate: Wrapped {
                                            required property var modelData
                                            Layout.fillWidth: true
                                            text: "原文  " + modelData.before + "\n建议  " + (modelData.after || "（移除此片段）")
                                        }
                                    }
                                    GridLayout {
                                        id: comparison
                                        Layout.fillWidth: true
                                        columns: width >= 560 ? 2 : 1
                                        columnSpacing: Theme.space12
                                        rowSpacing: Theme.space8
                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: comparison.columns === 2 ? 230 : comparison.width
                                            Layout.alignment: Qt.AlignTop
                                            visible: reviewCard.previewPage === reviewEntry.modelData.page
                                            Image {
                                                Layout.fillWidth: true
                                                Layout.preferredHeight: comparison.columns === 2 ? 300 : 270
                                                visible: !!reviewEntry.pagePreview.image
                                                source: parent.visible ? reviewEntry.pagePreview.image || "" : ""
                                                fillMode: Image.PreserveAspectFit
                                                asynchronous: true
                                                cache: false
                                                Accessible.name: "PDF 原页"
                                            }
                                            Wrapped {
                                                visible: !reviewEntry.pagePreview.image
                                                text: reviewEntry.pagePreview.loading ? "正在读取原页…"
                                                    : reviewEntry.pagePreview.error || "暂未取得原页。"
                                            }
                                            Flow {
                                                Layout.fillWidth: true
                                                spacing: Theme.space8
                                                PaperButton {
                                                    text: "选择原 PDF"
                                                    visible: !reviewEntry.pagePreview.image
                                                    enabled: !root.companion.documentPreview.loading
                                                    onClicked: {
                                                        previewPicker.draft = reviewCard.draftId
                                                        previewPicker.page = reviewEntry.modelData.page
                                                        previewPicker.open()
                                                    }
                                                }
                                                PaperButton {
                                                    text: "放大原页"
                                                    visible: !!reviewEntry.pagePreview.image
                                                    onClicked: {
                                                        fullPage.image = reviewEntry.pagePreview.image
                                                        fullPage.open()
                                                    }
                                                }
                                                PaperButton {
                                                    text: "上一待核对页"
                                                    enabled: !root.companion.documentPreview.loading
                                                        && reviewCard.pending.indexOf(reviewEntry.modelData.page) > 0
                                                    onClicked: reviewCard.stepPreview(reviewEntry.modelData.page, -1)
                                                }
                                                PaperButton {
                                                    text: "下一待核对页"
                                                    enabled: !root.companion.documentPreview.loading
                                                        && reviewCard.pending.indexOf(reviewEntry.modelData.page) + 1 < reviewCard.pending.length
                                                    onClicked: reviewCard.stepPreview(reviewEntry.modelData.page, 1)
                                                }
                                            }
                                        }
                                        DocumentInput {
                                            id: reviewText
                                            font.family: "Consolas"
                                            objectName: "ocrReviewText" + reviewEntry.modelData.page
                                            Layout.fillWidth: true
                                            Layout.alignment: Qt.AlignTop
                                            Layout.preferredWidth: 320
                                            Layout.minimumHeight: 104
                                            text: reviewCard.edits[reviewEntry.modelData.page] ?? reviewEntry.modelData.text
                                            Accessible.name: "第 " + reviewEntry.modelData.page + " 页的 OCR 文字"
                                            readOnly: !reviewCard.usable
                                            onTextChanged: {
                                                const page = reviewEntry.modelData.page
                                                const previous = reviewCard.edits[page] ?? reviewEntry.modelData.text
                                                if (text === previous || !reviewCard.usable)
                                                    return
                                                reviewCard.edits[page] = text
                                                if (!root.companion.editDocumentReviewPage(reviewCard.draftId, page,
                                                        text, reviewCard.isDeferred(reviewEntry.modelData)))
                                                    reviewCard.notice = "未能续存本页修改。"
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                RowLayout {
                    PaperButton {
                        text: reviewCard.pending.length ? "确认本批 " + reviewCard.selectedPages.length + " 页" : "重试保存"
                        primary: true
                        enabled: !root.companion.busy && (!reviewCard.pending.length
                            || (reviewCard.usable && reviewCard.selectedPages.length > 0))
                        onClicked: {
                            if (reviewCard.pending.length)
                                reviewCard.confirmBatch()
                            else
                                root.companion.confirmDocumentReview("")
                        }
                    }
                    Item { Layout.fillWidth: true }
                    PaperButton {
                        id: discardButton
                        text: "放弃草稿…"
                        danger: true
                        enabled: !root.companion.busy
                        onClicked: {
                            discardReview.draft = reviewCard.draftId
                            discardReview.fileName = root.review.name
                            discardReview.savedPages = root.review.confirmed
                            discardReview.open()
                        }
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: reviewCard.notice || root.companion.documentReviewSaveError
                    stateName: "error"
                }
            }
        }

        Card {
            visible: root.section === 0 && root.companion.learningSuggestion.text !== undefined
            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                CardTitle { text: "学习建议" }
                Wrapped { text: root.companion.learningSuggestion.text || "" }
                RowLayout {
                    PaperButton {
                        text: root.companion.learningSuggestion.action || "查看"
                        onClicked: root.sectionNotice = root.companion.answerLearningSuggestion(true)
                    }
                    PaperButton {
                        text: "暂时不要"
                        onClicked: root.sectionNotice = root.companion.answerLearningSuggestion(false)
                    }
                }
            }
        }

        Card {
            id: keywordCard
            visible: root.section === 0
            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                PaperButton {
                    text: root.keywordsVisible ? "收起关键词提炼" : "关键词提炼"
                    leadingGlyph: root.keywordsVisible ? "down" : "right"
                    onClicked: {
                        root.keywordsVisible = !root.keywordsVisible
                        root.refreshKeywordSources()
                    }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    visible: root.keywordsVisible
                    PaperTabs {
                        id: keywordMode
                        Layout.fillWidth: true
                        PaperTab { text: "已入库资料" }
                        PaperTab { text: "粘贴文本" }
                    }
                    PaperField {
                        Layout.fillWidth: true
                        visible: keywordMode.currentIndex === 0
                        placeholderText: "按文档名查找"
                        Accessible.name: placeholderText
                        onTextEdited: {
                            root.keywordFilter = text
                            keywordFilterTimer.restart()
                        }
                    }
                    PaperChoice {
                        id: keywordSource
                        Layout.fillWidth: true
                        visible: keywordMode.currentIndex === 0
                        model: root.keywordSources
                        textRole: "label"
                        valueRole: "id"
                        accessibleLabel: "选择要提炼的资料"
                    }
                    Wrapped {
                        visible: keywordMode.currentIndex === 0 && keywordSource.count === 0
                        text: "暂无匹配的资料。可清除筛选，或切换到粘贴文本。"
                        color: Theme.muted
                    }
                    ScrollView {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 112
                        visible: keywordMode.currentIndex === 1
                        contentWidth: availableWidth
                        clip: true
                        ScrollBar.vertical: PaperScrollBar {}
                        DocumentInput {
                            id: keywordText
                            placeholderText: "粘贴要提炼的正文"
                            Accessible.name: placeholderText
                        }
                    }
                    RowLayout {
                        PaperButton {
                            text: "提炼关键词"
                            primary: true
                            enabled: !root.companion.busy && (keywordMode.currentIndex === 0
                                ? keywordSource.currentIndex >= 0 && !keywordFilterTimer.running
                                : keywordText.text.trim().length > 0)
                            onClicked: root.companion.extractKeywords(keywordMode.currentIndex === 0
                                ? String(keywordSource.currentValue) : "", keywordMode.currentIndex === 1 ? keywordText.text : "")
                        }
                        PaperButton {
                            text: "取消提炼"
                            visible: root.companion.extractingKeywords
                            onClicked: root.companion.cancelKeywordExtraction()
                        }
                    }
                    PaperNotice {
                        Layout.fillWidth: true
                        text: root.keywordResult.message || ""
                        visible: text.length > 0
                        stateName: root.keywordResult.error ? "error" : root.companion.extractingKeywords ? "busy" : "neutral"
                    }
                    CardTitle {
                        visible: !!root.keywordResult.keywords && root.keywordResult.keywords.length > 0
                        text: root.keywordResult.name || ""
                        textFormat: Text.PlainText
                    }
                    Repeater {
                        model: root.keywordsVisible ? (root.keywordResult.keywords || []) : []
                        delegate: ColumnLayout {
                            required property var modelData
                            Layout.fillWidth: true
                            spacing: Theme.space4
                            Wrapped {
                                text: modelData.word + " · " + modelData.count + " 次 · 首见于 "
                                    + (modelData.page > 0 ? "第 " + modelData.page + " 页 · " : "")
                                    + "第 " + modelData.line + " 行"
                                font.weight: Font.DemiBold
                            }
                            TextEdit {
                                Layout.fillWidth: true
                                text: modelData.excerpt
                                textFormat: TextEdit.PlainText
                                color: Theme.muted
                                font.pixelSize: Theme.metaSize
                                readOnly: true
                                selectByMouse: true
                                wrapMode: TextEdit.Wrap
                            }
                        }
                    }
                }
            }
        }

        Card {
            id: searchCard
            visible: root.section === 0
            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                CardTitle { text: "检索已学资料" }
                RowLayout {
                    Layout.fillWidth: true
                    PaperField {
                        id: searchField
                        Accessible.name: "检索已学资料"
                        Layout.fillWidth: true
                        placeholderText: "让 AI 根据已学资料回答"
                        onAccepted: root.search()
                    }
                    PaperButton {
                        text: "提问"
                        primary: true
                        enabled: !root.companion.chatBlocked && searchField.text.trim().length > 0
                        onClicked: root.search()
                    }
                }
                PaperNotice {
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: root.answer
                    stateName: root.companion.knowledgeQueryPending ? "busy" : "neutral"
                }
                PaperButton {
                    visible: root.evidence.length > 0
                    text: root.evidenceVisible ? "收起文档片段" : "查看文档片段"
                    leadingGlyph: root.evidenceVisible ? "down" : "right"
                    onClicked: root.evidenceVisible = !root.evidenceVisible
                }
                Repeater {
                    model: root.evidenceVisible ? root.evidence : []
                    delegate: ColumnLayout {
                        required property var modelData
                        required property int index
                        Layout.fillWidth: true
                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                        Flow {
                            Layout.fillWidth: true
                            spacing: Theme.space8
                            TextEdit {
                                width: Math.min(implicitWidth, parent.width)
                                text: "[" + (index + 1) + "] " + modelData.source
                                textFormat: TextEdit.PlainText
                                color: Theme.muted
                                font.pixelSize: Theme.metaSize
                                readOnly: true
                                selectByMouse: true
                                wrapMode: TextEdit.Wrap
                            }
                            PaperButton {
                                compact: true
                                visible: !!modelData.documentId && modelData.documentId !== "0"
                                text: "查看来源页"
                                enabled: !root.companion.documentPreview.loading
                                onClicked: root.openEvidencePage(modelData.documentId, modelData.page
                                    || root.companion.libraryPageForLine(modelData.documentId, modelData.firstLine || 1))
                            }
                            StatusLabel {
                                text: "置信度" + modelData.confidence
                                stateName: modelData.confidence === "低" ? "pending" : "neutral"
                            }
                        }
                        TextEdit {
                            Layout.fillWidth: true
                            text: modelData.excerpt
                            textFormat: TextEdit.PlainText
                            color: Theme.ink
                            font.pixelSize: Theme.bodySize
                            readOnly: true
                            selectByMouse: true
                            wrapMode: TextEdit.Wrap
                        }
                    }
                }
                PaperCheck {
                    text: "聊天中的知识问题先查本地资料"
                    checked: root.companion.localKnowledgeOnly
                    onToggled: root.companion.localKnowledgeOnly = checked
                }
                Wrapped {
                    text: "有匹配的资料时，AI 参考对应原文回答。没有足够依据时，由已配置的模型补充通用知识。"
                    color: Theme.muted
                }
                PaperCheck {
                    objectName: "knowledgeStaysLocal"
                    text: qsTr("知识库仅在本机处理")
                    checked: root.companion.knowledgeStaysLocal
                    onToggled: root.companion.knowledgeStaysLocal = checked
                }
                PaperCheck {
                    visible: root.companion.remoteModelConfigured
                    text: "允许当前远程模型参考本地资料片段"
                    checked: root.companion.remoteKnowledgeAccess
                    enabled: !root.companion.knowledgeStaysLocal
                    onToggled: root.companion.remoteKnowledgeAccess = checked
                }
                Wrapped {
                    visible: root.companion.remoteModelConfigured
                    text: qsTr("远程引用需要当前模型端点已授权，并通过资料和片段权限。含仅本机片段的结果会在桌宠内展示。")
                    color: Theme.muted
                }
                RowLayout {
                    Layout.fillWidth: true
                    PaperField {
                        id: modelField
                        Layout.fillWidth: true
                        placeholderText: "本机 Ollama 语义模型，例如 qwen3-embedding:0.6b"
                        text: root.companion.embeddingModel
                    }
                    PaperButton {
                        text: "应用索引设置"
                        onClicked: root.sectionNotice = root.companion.configureLocalEmbeddings(modelField.text)
                    }
                }
                Wrapped {
                    text: root.companion.embeddingStatus || "留空时使用随包附带的本机语义模型。资料片段只在本机处理。"
                    color: Theme.muted
                }
            }
        }

        Card {
            visible: root.section === 1 && root.companion.knowledgeConflictCount > 0
            ColumnLayout {
                width: parent.width
                spacing: Theme.space12
                CardTitle { text: "待确认的资料冲突" }
                Repeater {
                    model: root.section === 1 ? root.companion.knowledgeConflicts : []
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        spacing: Theme.space4
                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                        StatusLabel { text: "待确认"; stateName: "pending" }
                        Wrapped { text: "旧 · 《" + modelData.oldDocument + "》\n" + modelData.oldText }
                        Wrapped { text: "新 · 《" + modelData.newDocument + "》\n" + modelData.newText }
                        RowLayout {
                            PaperButton {
                                text: "采用旧资料"
                                onClicked: root.sectionNotice = root.companion.resolveKnowledgeConflict(modelData.id, false)
                            }
                            PaperButton {
                                text: "采用新资料"
                                onClicked: root.sectionNotice = root.companion.resolveKnowledgeConflict(modelData.id, true)
                            }
                        }
                    }
                }
            }
        }

        Card {
            visible: root.section === 1
            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                CardTitle { text: "待确认的互动偏好" }
                Wrapped {
                    visible: root.companion.relationshipChanges.length === 0
                    text: "没有需要确认的互动偏好。"
                    color: Theme.muted
                }
                Repeater {
                    model: root.companion.relationshipChanges
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        spacing: Theme.space4
                        Wrapped { text: modelData.source; color: Theme.muted }
                        Wrapped { visible: modelData.previous.length > 0; text: "当前偏好  " + modelData.previous }
                        Wrapped { text: (modelData.mode === "review" ? "待复核  " : "待确认  ") + modelData.proposed }
                        RowLayout {
                            PaperButton {
                                text: modelData.mode === "review" ? "继续使用" : "采用这项偏好"
                                onClicked: root.sectionNotice = root.companion.resolveRelationshipChange(modelData.id, true)
                            }
                            PaperButton {
                                text: modelData.mode === "review" ? "停用这项偏好" : "不采用"
                                onClicked: root.sectionNotice = root.companion.resolveRelationshipChange(modelData.id, false)
                            }
                        }
                    }
                }
            }
        }

        Card {
            visible: root.section === 2
            ColumnLayout {
                width: parent.width
                spacing: Theme.space8
                CardTitle { text: "成长档案" }
                Wrapped {
                    text: "已学主题  " + ((root.companion.growthProfile.topics || []).join("、") || "暂无")
                }
                Repeater {
                    model: [
                        { label: "最近学习", values: root.companion.growthProfile.recent },
                        { label: "高关注主题", values: root.companion.growthProfile.attention },
                        { label: "最近纠正", values: root.companion.growthProfile.corrections },
                        { label: "最近互动", values: root.companion.growthProfile.events },
                        { label: "当前盲区", values: root.companion.growthProfile.blindspots }
                    ]
                    delegate: Wrapped {
                        required property var modelData
                        visible: (modelData.values || []).length > 0
                        text: modelData.label + "  " + (modelData.values || []).slice(0, 4).join("、")
                        color: Theme.muted
                    }
                }
                RowLayout {
                    PaperButton {
                        text: "整理记忆"
                        enabled: root.companion.knowledgeReady
                        onClicked: root.sectionNotice = root.companion.consolidateKnowledge()
                    }
                    PaperButton {
                        text: "开始测验"
                        enabled: (root.companion.growthProfile.blocks || 0) > 0
                        onClicked: {
                            root.fromStudyQueue = false
                            root.quiz = root.companion.startKnowledgeQuiz()
                            root.quizFeedback = ""
                            quizAnswer.clear()
                        }
                    }
                    PaperButton {
                        text: "暂不测验"
                        onClicked: {
                            root.sectionNotice = root.companion.declineKnowledgeQuiz()
                            root.quiz = ""
                            root.quizFeedback = ""
                        }
                    }
                }
                Wrapped { id: quizResult; visible: text.length > 0; text: root.quiz }
                ScrollView {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 86
                    visible: root.quiz.startsWith("1.")
                    ScrollBar.vertical: PaperScrollBar {}
                    DocumentInput { id: quizAnswer; placeholderText: "每行写一题的答案"; Accessible.name: placeholderText }
                }
                RowLayout {
                    visible: root.quiz.startsWith("1.")
                    PaperButton {
                        text: "提交答案"
                        enabled: quizAnswer.text.trim().length > 0 && !root.quizFeedback.startsWith("1.")
                        onClicked: root.quizFeedback = root.companion.finishKnowledgeQuiz(quizAnswer.text)
                    }
                    PaperButton {
                        text: "依据正确"
                        visible: root.quizFeedback.startsWith("1.")
                        onClicked: root.quizFeedback = root.companion.rateKnowledgeQuiz(true)
                    }
                    PaperButton {
                        text: "依据需核对"
                        visible: root.quizFeedback.startsWith("1.")
                        onClicked: root.quizFeedback = root.companion.rateKnowledgeQuiz(false)
                    }
                }
                Wrapped { visible: text.length > 0; text: root.quizFeedback }
                PaperButton {
                    visible: root.fromStudyQueue
                    text: qsTr("返回复习队列")
                    onClicked: root.showStudyReviews()
                }

            }
        }

        MemoryPage {
            id: memoryPage
            Layout.fillWidth: true
            visible: root.section === 3
            companion: root.companion
            onReviewPreferences: root.showPending()
        }

        PaperNotice {
            Layout.fillWidth: true
            visible: text.length > 0
            text: root.sectionNotice
        }
        Item { Layout.preferredHeight: 12 }
    }
}
