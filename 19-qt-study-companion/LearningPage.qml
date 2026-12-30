pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    property string learningNotice: ""
    property string answer: ""
    property var evidence: []
    property int section: 0
    objectName: "learningPage"
    property string quiz: ""
    property string quizFeedback: ""
    property string sectionNotice: ""
    property bool pasteVisible: false
    property bool evidenceVisible: false
    property bool patchesVisible: false
    property bool importing: false
    contentWidth: availableWidth
    clip: true

    function showEvidence(message, snapshot) {
        sectionTabs.currentIndex = 0
        if (message) {
            root.answer = message.text
            root.evidence = snapshot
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
        Qt.callLater(function() { sectionTabs.forceActiveFocus() })
    }

    function search() {
        const text = searchField.text.trim()
        if (text.length > 0 && !root.companion.busy) {
            root.evidence = []
            root.answer = root.companion.askKnowledge(text)
        }
    }

    Connections {
        target: root.companion
        function onCharacterChanged() {
            root.answer = ""
            root.evidence = []
            root.evidenceVisible = false
        }
        function onKnowledgeAnswerReady(answer) {
            root.answer = answer
            root.evidence = answer === "检索已取消。" ? [] : Array.from(root.companion.knowledgeEvidence)
        }
    }

    FileDialog {
        id: documentPicker
        title: "选择要学习的资料"
        fileMode: FileDialog.OpenFiles
        nameFilters: ["文档 (*.txt *.md *.markdown *.docx *.csv *.json *.log *.rst *.yaml *.yml *.ini)"]
        onAccepted: {
            const files = Array.from(selectedFiles)
            root.importing = true
            root.learningNotice = "正在学习 " + files.length + " 份文档…"
            Qt.callLater(function() {
                root.learningNotice = root.companion.learnDocumentFiles(files)
                root.importing = false
            })
        }
    }

    component Card: Frame {
        Layout.fillWidth: true
        padding: 16
        background: Rectangle {
            radius: 12
            color: Theme.white
            border.color: Theme.edge
        }
    }

    component CardTitle: Label {
        Layout.fillWidth: true
        color: Theme.ink
        font.pixelSize: 16
        font.weight: Font.DemiBold
    }

    component Wrapped: Label {
        Layout.fillWidth: true
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        color: Theme.ink
        font.pixelSize: 13
    }

    ColumnLayout {
        x: 16
        width: Math.max(0, root.availableWidth - 32)
        spacing: 12

        Item { Layout.preferredHeight: 4 }

        TabBar {
            id: sectionTabs
            Layout.fillWidth: true
            onCurrentIndexChanged: {
                root.section = currentIndex
                root.sectionNotice = ""
            }
            TabButton { text: "资料" }
            TabButton { text: "待确认" }
            TabButton { text: "成长与测验" }
            TabButton { text: "偏好与记忆" }
        }

        Card {
            visible: root.section === 0
            ColumnLayout {
                width: parent.width
                spacing: 10
                RowLayout {
                    Layout.fillWidth: true
                    CardTitle { text: "本地知识库" }
                    CheckBox {
                        text: "勿扰"
                        checked: root.companion.doNotDisturb
                        onToggled: root.companion.doNotDisturb = checked
                    }
                    CheckBox {
                        text: "主动学习建议"
                        checked: root.companion.learningPrompts
                        onToggled: root.companion.learningPrompts = checked
                    }
                }
                Wrapped {
                    text: root.companion.knowledgeReady
                        ? (root.companion.growthProfile.documents || 0) + " 份文档 · "
                            + (root.companion.growthProfile.blocks || 0) + " 个可检索知识块"
                        : "本地知识库暂不可用。请检查项目数据目录。"
                    color: root.companion.knowledgeReady ? Theme.muted : Theme.error
                }
                RowLayout {
                    PaperButton {
                        text: "导入文档"
                        primary: true
                        enabled: root.companion.knowledgeReady && !root.importing
                        onClicked: documentPicker.open()
                    }
                    PaperButton {
                        text: root.pasteVisible ? "收起文本输入" : "粘贴文档"
                        enabled: root.companion.knowledgeReady && !root.importing
                        onClicked: root.pasteVisible = !root.pasteVisible
                    }
                    Item { Layout.fillWidth: true }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    visible: root.pasteVisible
                    TextField { id: documentName; Layout.fillWidth: true; placeholderText: "文档名" }
                    ScrollView {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 96
                        TextArea { id: documentText; placeholderText: "粘贴文档内容"; wrapMode: TextEdit.Wrap }
                    }
                    PaperButton {
                        text: "开始学习"
                        enabled: documentText.text.trim().length > 0 && !root.importing
                        onClicked: {
                            root.learningNotice = root.companion.learnDocumentText(documentName.text, documentText.text)
                        }
                    }
                }
                Wrapped { visible: text.length > 0; text: root.learningNotice }
            }
        }

        Card {
            visible: root.section === 0 && root.companion.learningSuggestion.text !== undefined
            ColumnLayout {
                width: parent.width
                spacing: 8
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
            id: searchCard
            visible: root.section === 0
            ColumnLayout {
                width: parent.width
                spacing: 10
                CardTitle { text: "检索已学资料" }
                RowLayout {
                    Layout.fillWidth: true
                    TextField {
                        id: searchField
                        Layout.fillWidth: true
                        placeholderText: "用文档里的依据找答案"
                        onAccepted: root.search()
                    }
                    PaperButton {
                        text: "提问"
                        primary: true
                        enabled: root.companion.knowledgeReady && !root.companion.busy && searchField.text.trim().length > 0
                        onClicked: root.search()
                    }
                }
                Wrapped { visible: text.length > 0; text: root.answer }
                PaperButton {
                    visible: root.evidence.length > 0
                    text: root.evidenceVisible ? "收起文档片段" : "查看文档片段"
                    onClicked: root.evidenceVisible = !root.evidenceVisible
                }
                Repeater {
                    model: root.evidenceVisible ? root.evidence : []
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        Wrapped {
                            color: Theme.muted
                            text: modelData.source + " · 置信度" + modelData.confidence
                        }
                        Wrapped { text: modelData.excerpt }
                    }
                }
                CheckBox {
                    text: "聊天里的知识问题也优先交给本地知识库"
                    checked: root.companion.localKnowledgeOnly
                    onToggled: root.companion.localKnowledgeOnly = checked
                }
                RowLayout {
                    Layout.fillWidth: true
                    TextField {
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
            visible: root.section === 1 && root.companion.knowledgeConflicts.length > 0
            ColumnLayout {
                width: parent.width
                spacing: 12
                CardTitle { text: "待确认的资料冲突" }
                Repeater {
                    model: root.companion.knowledgeConflicts
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        spacing: 5
                        Wrapped { text: "旧 · 《" + modelData.oldDocument + "》 " + modelData.oldText }
                        Wrapped { text: "新 · 《" + modelData.newDocument + "》 " + modelData.newText }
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
                spacing: 10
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
                        spacing: 5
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
                spacing: 9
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
                Wrapped { visible: text.length > 0; text: root.quiz }
                ScrollView {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 86
                    visible: root.quiz.startsWith("1.")
                    TextArea { id: quizAnswer; placeholderText: "每行写一题的答案"; wrapMode: TextEdit.Wrap }
                }
                RowLayout {
                    visible: root.quiz.startsWith("1.")
                    PaperButton {
                        text: "提交答案"
                        enabled: quizAnswer.text.trim().length > 0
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

            }
        }

        Card {
            visible: root.section === 3
            ColumnLayout {
                width: parent.width
                spacing: 10
                CardTitle { text: "互动偏好" }
                RowLayout {
                    Layout.fillWidth: true
                    ComboBox {
                        id: preference
                        model: ["称呼", "语气", "作息", "不想聊的话题", "提醒"]
                    }
                    TextField {
                        id: preferenceText
                        Layout.fillWidth: true
                        placeholderText: "写下你希望桌宠记住的偏好"
                    }
                    PaperButton {
                        text: "保存"
                        enabled: preferenceText.text.trim().length > 0
                        onClicked: {
                            const kinds = ["name", "tone", "schedule", "taboo", "reminder"]
                            preferenceResult.text = root.companion.rememberRelationship(kinds[preference.currentIndex], preferenceText.text)
                            if (preferenceResult.text.startsWith("记住"))
                                preferenceText.clear()
                        }
                    }
                }
                Wrapped { id: preferenceResult; visible: text.length > 0 }

            }
        }

        Card {
            visible: root.section === 3
            ColumnLayout {
                width: parent.width
                spacing: 8
                RowLayout {
                    Layout.fillWidth: true
                    CardTitle { text: "记忆补丁" }
                    PaperButton {
                        text: root.patchesVisible ? "收起" : "查看修改记录"
                        onClicked: root.patchesVisible = !root.patchesVisible
                    }
                }
                Repeater {
                    model: root.patchesVisible ? root.companion.learningPatches : []
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        spacing: 3
                        Wrapped { color: Theme.muted; text: modelData.reason + " · " + modelData.created }
                        Wrapped { visible: modelData.before.length > 0; text: "原记忆  " + modelData.before }
                        Wrapped { visible: modelData.after.length > 0; text: "本次记录  " + modelData.after }
                    }
                }
                Wrapped {
                    visible: root.patchesVisible && root.companion.learningPatches.length === 0
                    text: "还没有记忆修改记录。"
                    color: Theme.muted
                }
            }
        }

        ToolsPage {
            Layout.fillWidth: true
            Layout.preferredHeight: contentHeight
            visible: root.section === 3
            interactive: false
            companion: root.companion
            section: "memory"
        }

        Wrapped {
            visible: text.length > 0
            text: root.sectionNotice
            color: Theme.muted
        }
        Item { Layout.preferredHeight: 12 }
    }
}
