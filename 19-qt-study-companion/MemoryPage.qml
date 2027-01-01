pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

Frame {
    id: memoryPage
    required property StudyCompanion companion
    signal reviewPreferences()
    property int offset: 0
    property var rows: []
    property string notice: ""
    property bool error: false
    readonly property int pageSize: 20
    readonly property var preferenceKinds: ["name", "tone", "schedule", "taboo", "reminder"]
    readonly property var growth: visible && tabs.currentIndex === 2 ? companion.growthProfile : ({})

    padding: Theme.space16
    background: Rectangle { color: Theme.white; border.color: Theme.edge; radius: Theme.radiusCard }

    function kindLabel(kind) {
        const names = {
            name: qsTr("称呼"), tone: qsTr("语气"), schedule: qsTr("作息"), taboo: qsTr("避开的话题"), reminder: qsTr("提醒"),
            fact: qsTr("事实"), correction: qsTr("纠正"), preference: qsTr("偏好"), high_attention: qsTr("关注主题"),
            blindspot: qsTr("薄弱点"), question_seen: qsTr("问答主题"), quiz_declined: qsTr("暂缓测验"),
            suggestion_declined: qsTr("暂缓建议"), focus: qsTr("专注"), quiz: qsTr("测验"), project: qsTr("项目"),
            quiet: qsTr("勿扰"), accept: qsTr("采用建议"), decline: qsTr("暂缓")
        }
        return names[kind] || kind
    }

    function showNotice(message, failed) {
        error = failed
        notice = message
    }

    function refresh() {
        if (!visible || !tabs || !layer || !state || !filter)
            return
        if (tabs.currentIndex === 0) {
            const selectedLayer = ["relation", "structured", "reflection"][layer.currentIndex]
            rows = companion.learningMemories(selectedLayer, filter.text, [1, 0, -1][state.currentIndex], offset)
        } else if (tabs.currentIndex === 2) {
            rows = companion.learningMemoryEvents(offset)
        } else {
            rows = []
        }
        if (offset > 0 && rows.length === 0) {
            offset = Math.max(0, offset - pageSize)
            refresh()
        }
    }

    function startEdit(entry) {
        editDialog.entry = entry
        editor.text = entry ? entry.content : ""
        editDialog.open()
    }

    function showVersions(entry) {
        versionsDialog.entry = entry
        versionsDialog.versions = companion.learningMemoryVersions(entry.id)
        versionsDialog.open()
    }

    onVisibleChanged: refresh()
    Component.onCompleted: refresh()

    Connections {
        target: memoryPage.companion
        function onKnowledgeChanged() { memoryPage.refresh() }
        function onStudyDashboardChanged() {
            if (memoryPage.visible && tabs.currentIndex === 2)
                Qt.callLater(memoryPage.refresh)
        }
        function onMemoryExportFinished(succeeded, message) { memoryPage.showNotice(message, !succeeded) }
    }

    FileDialog {
        id: exportPicker
        title: qsTr("导出记忆")
        fileMode: FileDialog.SaveFile
        nameFilters: [qsTr("JSON 文件 (*.json)")]
        defaultSuffix: "json"
        onAccepted: {
            if (memoryPage.companion.exportMemories(selectedFile))
                memoryPage.showNotice(qsTr("正在导出记忆…"), false)
            else
                memoryPage.showNotice(qsTr("未能开始导出，请选择 JSON 文件后重试。"), true)
        }
    }

    PaperDialog {
        id: editDialog
        property var entry: null
        title: entry ? qsTr("编辑记忆") : qsTr("添加互动偏好")
        implicitHeight: entry ? 200 : 242
        acceptLabel: qsTr("保存")
        contentItem: ColumnLayout {
            PaperChoice {
                id: preferenceKind
                visible: !editDialog.entry
                Layout.fillWidth: true
                model: memoryPage.preferenceKinds.map(memoryPage.kindLabel)
                accessibleLabel: qsTr("偏好类型")
            }
            PaperField {
                id: editor
                Layout.fillWidth: true
                maximumLength: editDialog.entry ? 500 : 220
                placeholderText: qsTr("写下要记住的内容")
                Accessible.name: placeholderText
            }
        }
        onAccepted: {
            if (entry) {
                const saved = memoryPage.companion.editLearningMemory(entry.id, entry.content, editor.text)
                memoryPage.showNotice(saved ? qsTr("记忆已更新。")
                    : qsTr("未保存。请检查内容是否为空、重复、含有凭据或已被修改。"), !saved)
            } else {
                const result = memoryPage.companion.rememberRelationship(memoryPage.preferenceKinds[preferenceKind.currentIndex], editor.text)
                memoryPage.showNotice(result, false)
            }
        }
    }

    PaperDialog {
        id: deleteDialog
        property var entry: null
        title: qsTr("永久删除这条记忆？")
        implicitHeight: 235
        acceptLabel: qsTr("删除")
        destructive: true
        contentItem: Label {
            text: qsTr("这条记忆及其版本将被删除。已有聊天记录中的原文会保留。")
            wrapMode: Text.Wrap
            color: Theme.ink
        }
        onAccepted: {
            const removed = memoryPage.companion.deleteLearningMemory(entry.id, entry.content)
            memoryPage.showNotice(removed ? qsTr("已删除这条记忆。") : qsTr("无法删除，请刷新后重试。"), !removed)
        }
    }

    Dialog {
        id: versionsDialog
        property var entry: null
        property var versions: []
        title: qsTr("记忆版本")
        anchors.centerIn: Overlay.overlay
        width: Math.min(460, Overlay.overlay ? Overlay.overlay.width - 32 : 460)
        height: Math.min(440, Overlay.overlay ? Overlay.overlay.height - 32 : 440)
        modal: true
        standardButtons: Dialog.Close
        contentItem: ScrollView {
            id: versionScroll
            clip: true
            contentWidth: availableWidth
            ScrollBar.vertical: PaperScrollBar {}
            ColumnLayout {
                width: versionScroll.availableWidth
                Body { text: qsTr("显示最近 20 个版本，可恢复操作前的内容和启用状态。") }
                Body { visible: versionsDialog.versions.length === 0; text: qsTr("这条记忆暂无可恢复版本。") }
                Repeater {
                    model: versionsDialog.versions
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                        Body { text: modelData.reason + " · " + (modelData.active ? qsTr("启用") : qsTr("停用")); color: Theme.muted }
                        Body { text: new Date(modelData.created).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm"); color: Theme.muted }
                        Body { text: modelData.content }
                        PaperButton {
                            compact: true
                            text: qsTr("恢复此版本")
                            onClicked: {
                                const item = versionsDialog.entry
                                const restored = memoryPage.companion.restoreLearningMemory(item.id, item.content, modelData.id)
                                memoryPage.showNotice(restored ? qsTr("已恢复旧版本。") : qsTr("无法恢复。请检查是否已有相同内容。"), !restored)
                                versionsDialog.close()
                            }
                        }
                    }
                }
            }
        }
    }

    component Body: Label {
        Layout.fillWidth: true
        wrapMode: Text.WrapAnywhere
        textFormat: Text.PlainText
        color: Theme.ink
        font.pixelSize: Theme.bodySize
    }

    contentItem: ColumnLayout {
        spacing: Theme.space8
        PaperTabs {
            id: tabs
            Layout.fillWidth: true
            onCurrentIndexChanged: { memoryPage.offset = 0; memoryPage.refresh() }
            PaperTab { text: qsTr("记忆条目") }
            PaperTab { text: qsTr("角色偏好") }
            PaperTab { text: qsTr("事件与成长") }
            PaperTab { text: qsTr("变更记录") }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperButton {
                text: memoryPage.companion.exportingMemories ? qsTr("正在导出…") : qsTr("导出记忆")
                enabled: memoryPage.companion.knowledgeReady && !memoryPage.companion.exportingMemories
                onClicked: exportPicker.open()
            }
            PaperButton {
                text: qsTr("确认互动偏好 (%1)").arg(memoryPage.companion.relationshipChanges.length)
                visible: memoryPage.companion.relationshipChanges.length > 0
                onClicked: memoryPage.reviewPreferences()
            }
        }

        ColumnLayout {
            visible: tabs.currentIndex === 0
            Layout.fillWidth: true
            Flow {
                Layout.fillWidth: true
                spacing: Theme.space8
                PaperChoice {
                    id: layer
                    model: [qsTr("互动偏好"), qsTr("结构化记忆"), qsTr("反思记录")]
                    accessibleLabel: qsTr("记忆层")
                    onActivated: { memoryPage.offset = 0; memoryPage.refresh() }
                }
                PaperChoice {
                    id: state
                    model: [qsTr("启用"), qsTr("已停用"), qsTr("全部状态")]
                    accessibleLabel: qsTr("记忆状态")
                    onActivated: { memoryPage.offset = 0; memoryPage.refresh() }
                }
                PaperButton {
                    text: qsTr("添加互动偏好")
                    visible: layer.currentIndex === 0
                    enabled: memoryPage.companion.knowledgeReady
                    onClicked: memoryPage.startEdit(null)
                }
            }
            PaperField {
                id: filter
                Layout.fillWidth: true
                placeholderText: qsTr("搜索记忆内容或来源")
                Accessible.name: placeholderText
                onTextChanged: filterTimer.restart()
                Timer {
                    id: filterTimer
                    interval: 180
                    onTriggered: { memoryPage.offset = 0; memoryPage.refresh() }
                }
            }
            Body { visible: memoryPage.rows.length === 0; text: qsTr("当前筛选条件下没有记忆条目。"); color: Theme.muted }
            Repeater {
                model: tabs.currentIndex === 0 ? memoryPage.rows.slice(0, memoryPage.pageSize) : []
                delegate: ColumnLayout {
                    required property var modelData
                    Layout.fillWidth: true
                    spacing: Theme.space4
                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                    Body {
                        color: Theme.muted
                        text: memoryPage.kindLabel(modelData.kind) + " · " + (modelData.active ? qsTr("启用") : qsTr("停用"))
                            + " · " + new Date(modelData.updated).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm")
                    }
                    Body { text: modelData.content }
                    Body { visible: !!modelData.source; color: Theme.muted; text: modelData.source || "" }
                    Flow {
                        Layout.fillWidth: true
                        spacing: Theme.space8
                        PaperButton { compact: true; text: qsTr("编辑"); onClicked: memoryPage.startEdit(modelData) }
                        PaperButton {
                            compact: true
                            text: modelData.active ? qsTr("停用") : qsTr("启用")
                            onClicked: {
                                const enabled = !modelData.active
                                const saved = memoryPage.companion.setLearningMemoryActive(modelData.id, modelData.content, enabled)
                                memoryPage.showNotice(saved ? (enabled ? qsTr("记忆已启用。") : qsTr("记忆已停用。"))
                                    : qsTr("无法更新状态，请刷新后重试。"), !saved)
                            }
                        }
                        PaperButton { compact: true; text: qsTr("历史版本"); onClicked: memoryPage.showVersions(modelData) }
                        PaperButton {
                            compact: true
                            text: qsTr("删除")
                            onClicked: { deleteDialog.entry = modelData; deleteDialog.open() }
                        }
                    }
                }
            }
        }

        ToolsPage {
            Layout.fillWidth: true
            Layout.preferredHeight: contentHeight
            visible: tabs.currentIndex === 1
            interactive: false
            companion: memoryPage.companion
            section: "memory"
        }

        ColumnLayout {
            visible: tabs.currentIndex === 2
            Layout.fillWidth: true
            Body { text: qsTr("成长档案"); font.weight: Font.DemiBold }
            Body {
                text: qsTr("已学主题  %1").arg((memoryPage.growth.topics || []).join("、") || qsTr("暂无"))
            }
            Repeater {
                model: [
                    { name: qsTr("关注主题"), values: memoryPage.growth.attention },
                    { name: qsTr("最近纠正"), values: memoryPage.growth.corrections },
                    { name: qsTr("当前薄弱点"), values: memoryPage.growth.blindspots }
                ]
                delegate: Body {
                    required property var modelData
                    visible: (modelData.values || []).length > 0
                    text: modelData.name + "  " + (modelData.values || []).join("、")
                }
            }
            Body { text: qsTr("学习与互动事件"); font.weight: Font.DemiBold }
            Body { visible: memoryPage.rows.length === 0; text: qsTr("暂无学习或互动事件。"); color: Theme.muted }
            Repeater {
                model: tabs.currentIndex === 2 ? memoryPage.rows.slice(0, memoryPage.pageSize) : []
                delegate: ColumnLayout {
                    required property var modelData
                    Layout.fillWidth: true
                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                    Body { text: memoryPage.kindLabel(modelData.kind) + " · " + new Date(modelData.created).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm"); color: Theme.muted }
                    Body { text: modelData.content }
                }
            }
        }

        ColumnLayout {
            visible: tabs.currentIndex === 3
            Layout.fillWidth: true
            readonly property var patches: visible && memoryPage.visible ? memoryPage.companion.learningPatches : []
            id: changeHistory
            Body { text: qsTr("最近的记忆修改和知识片段置信度变化。可恢复的版本在对应记忆条目中查看。"); color: Theme.muted }
            Body { visible: changeHistory.patches.length === 0; text: qsTr("暂无修改记录。"); color: Theme.muted }
            Repeater {
                model: changeHistory.patches
                delegate: ColumnLayout {
                    required property var modelData
                    Layout.fillWidth: true
                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                    Body { text: modelData.reason + " · " + new Date(modelData.created).toLocaleString(Qt.locale(), "yyyy-MM-dd HH:mm"); color: Theme.muted }
                    Body { visible: !!modelData.before; text: qsTr("原记忆  %1").arg(modelData.before) }
                    Body { visible: !!modelData.after; text: qsTr("本次记录  %1").arg(modelData.after) }
                }
            }
        }

        RowLayout {
            visible: (tabs.currentIndex === 0 || tabs.currentIndex === 2)
                && (memoryPage.offset > 0 || memoryPage.rows.length > memoryPage.pageSize)
            PaperButton {
                text: qsTr("上一批")
                enabled: memoryPage.offset > 0
                onClicked: { memoryPage.offset -= memoryPage.pageSize; memoryPage.refresh() }
            }
            PaperButton {
                text: qsTr("下一批")
                enabled: memoryPage.rows.length > memoryPage.pageSize
                onClicked: { memoryPage.offset += memoryPage.pageSize; memoryPage.refresh() }
            }
        }

        PaperNotice {
            Layout.fillWidth: true
            visible: text.length > 0
            text: memoryPage.notice
            stateName: memoryPage.error ? "error" : "neutral"
        }
    }
}
