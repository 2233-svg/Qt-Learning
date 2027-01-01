pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Frame {
    id: dashboard
    required property StudyCompanion companion
    signal openSource(string documentId, int page, int line, string blockId)
    signal startReview(bool missedOnly, string documentId)
    property int offset: 0
    property var rows: []
    property var report: ({})
    property var progress: ({})
    property string notice: ""
    readonly property int pageSize: 20
    readonly property var kinds: ["task", "goal", "class"]
    readonly property var kindLabels: [qsTr("待办"), qsTr("目标"), qsTr("课程")]
    readonly property bool missedOnly: reviewMode.currentIndex === 1
    readonly property int dailyReviewTotal: (progress.completed || 0) + (progress.remaining || 0)

    padding: Theme.space16
    background: Rectangle { radius: Theme.radiusCard; color: Theme.white; border.color: Theme.edge }

    function refresh() {
        if (!visible)
            return
        switch (tabs.currentIndex) {
        case 0:
            rows = companion.studyPlan(planMode.currentIndex === 0, offset)
            break
        case 1:
            rows = companion.studyReviewQueue(missedOnly)
            progress = companion.studyReviewProgress()
            break
        case 2:
            rows = companion.studyNotes(offset)
            break
        case 3:
            rows = []
            report = companion.studyReport(reportMode.currentIndex === 1 ? 30 : 7)
            break
        }
        if (offset > 0 && rows.length === 0) {
            offset = Math.max(0, offset - pageSize)
            refresh()
        }
    }

    function editTask(task) {
        taskEditor.taskId = task ? task.id : ""
        taskKind.currentIndex = task ? Math.max(0, kinds.indexOf(task.kind)) : 0
        taskTitle.text = task ? task.title : ""
        taskDate.text = task ? task.date : companion.studyToday()
        taskError.text = ""
        taskEditor.open()
    }

    function showReviews() {
        tabs.currentIndex = 1
        refresh()
    }

    onVisibleChanged: refresh()
    Component.onCompleted: refresh()

    Timer { interval: 60000; repeat: true; running: dashboard.visible; onTriggered: dashboard.refresh() }

    Connections {
        target: dashboard.companion
        function onStudyDashboardChanged() { dashboard.refresh() }
        function onKnowledgeChanged() { dashboard.refresh() }
    }

    Dialog {
        id: taskEditor
        property string taskId: ""
        title: taskId ? qsTr("编辑学习计划") : qsTr("添加学习计划")
        anchors.centerIn: Overlay.overlay
        width: Math.min(400, Overlay.overlay ? Overlay.overlay.width - 32 : 400)
        modal: true
        onOpened: taskTitle.forceActiveFocus()
        contentItem: ColumnLayout {
            spacing: Theme.space8
            PaperChoice { id: taskKind; Layout.fillWidth: true; model: dashboard.kindLabels; accessibleLabel: qsTr("计划类型") }
            PaperField { id: taskTitle; Layout.fillWidth: true; placeholderText: qsTr("学习内容"); maximumLength: 160; Accessible.name: placeholderText }
            PaperField { id: taskDate; Layout.fillWidth: true; placeholderText: qsTr("日期 YYYY-MM-DD"); maximumLength: 10; Accessible.name: placeholderText }
            PaperNotice { id: taskError; Layout.fillWidth: true; visible: text.length > 0; stateName: "error" }
            RowLayout {
                Layout.alignment: Qt.AlignRight
                PaperButton { text: qsTr("取消"); onClicked: taskEditor.close() }
                PaperButton {
                    text: qsTr("保存")
                    primary: true
                    enabled: taskTitle.text.trim().length > 0
                    onClicked: {
                        if (!dashboard.companion.saveStudyTask(taskEditor.taskId,
                                dashboard.kinds[taskKind.currentIndex], taskTitle.text, taskDate.text)) {
                            taskError.text = qsTr("无法保存。请检查日期是否有效，以及数据库是否可写。")
                            return
                        }
                        dashboard.notice = ""
                        taskEditor.close()
                    }
                }
            }
        }
    }

    PaperDialog {
        id: deleteTask
        property string taskId: ""
        property string taskName: ""
        title: qsTr("删除学习计划")
        acceptLabel: qsTr("删除")
        destructive: true
        contentItem: Label { text: deleteTask.taskName; textFormat: Text.PlainText; wrapMode: Text.Wrap }
        onAccepted: dashboard.notice = dashboard.companion.deleteStudyTask(taskId) ? "" : qsTr("无法删除这项计划。")
    }

    component Body: Label {
        Layout.fillWidth: true
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        font.pixelSize: Theme.bodySize
        color: Theme.ink
    }

    contentItem: ColumnLayout {
        spacing: Theme.space8
        PaperTabs {
            id: tabs
            Layout.fillWidth: true
            onCurrentIndexChanged: {
                dashboard.offset = 0
                dashboard.notice = ""
                dashboard.refresh()
            }
            PaperTab { text: qsTr("计划") }
            PaperTab { text: qsTr("每日复习") }
            PaperTab { text: qsTr("笔记收藏") }
            PaperTab { text: qsTr("学习报告") }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.space8
            visible: tabs.currentIndex === 0
            PaperChoice {
                id: planMode
                model: [qsTr("今日与逾期"), qsTr("全部计划")]
                accessibleLabel: qsTr("计划范围")
                onActivated: { dashboard.offset = 0; dashboard.refresh() }
            }
            PaperButton {
                text: qsTr("添加计划")
                primary: true
                enabled: dashboard.companion.knowledgeReady
                onClicked: dashboard.editTask(null)
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.space8
            visible: tabs.currentIndex === 1
            PaperChoice {
                id: reviewMode
                model: [qsTr("到期队列"), qsTr("错题本")]
                accessibleLabel: qsTr("复习范围")
                onActivated: dashboard.refresh()
            }
            PaperButton {
                text: dashboard.missedOnly ? qsTr("练习错题") : qsTr("开始到期复习")
                primary: true
                enabled: dashboard.rows.length > 0
                onClicked: dashboard.startReview(dashboard.missedOnly, "")
            }
        }

        Body {
            visible: tabs.currentIndex === 1
            text: qsTr("今日到期进度 %1 / %2 · 列表最多显示 12 项")
                .arg(dashboard.progress.completed || 0).arg(dashboard.dailyReviewTotal)
            color: Theme.muted
        }

        Body {
            visible: tabs.currentIndex < 3 && dashboard.rows.length === 0
            color: Theme.muted
            text: !dashboard.companion.knowledgeReady ? qsTr("学习数据库暂不可用。")
                : tabs.currentIndex === 0 ? qsTr("当前范围内没有学习计划。")
                : tabs.currentIndex === 2 ? qsTr("在资料阅读页可收藏片段或添加笔记。")
                : dashboard.missedOnly ? qsTr("最近一次答错的题目会显示在这里。")
                : qsTr("当前没有到期题目。可在「成长与测验」开始练习。")
        }

        Repeater {
            model: tabs.currentIndex === 0 ? dashboard.rows.slice(0, dashboard.pageSize) : []
            delegate: ColumnLayout {
                required property var modelData
                Layout.fillWidth: true
                spacing: Theme.space4
                Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                Body {
                    text: (modelData.done ? qsTr("已完成 · ") : "")
                          + dashboard.kindLabels[dashboard.kinds.indexOf(modelData.kind)] + " · " + modelData.date
                    color: Theme.muted
                }
                Body { text: modelData.title }
                Flow {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    PaperButton {
                        compact: true
                        text: modelData.done ? qsTr("恢复待办") : qsTr("标记完成")
                        onClicked: dashboard.notice = dashboard.companion.completeStudyTask(modelData.id, !modelData.done)
                            ? "" : qsTr("无法更新这项计划。")
                    }
                    PaperButton {
                        compact: true
                        text: qsTr("开始专注")
                        visible: !modelData.done
                        enabled: !dashboard.companion.focusing
                        onClicked: dashboard.companion.startFocus(modelData.title, dashboard.companion.focusMinutes)
                    }
                    PaperButton { compact: true; text: qsTr("编辑"); onClicked: dashboard.editTask(modelData) }
                    PaperButton {
                        compact: true
                        text: qsTr("删除")
                        onClicked: { deleteTask.taskId = modelData.id; deleteTask.taskName = modelData.title; deleteTask.open() }
                    }
                }
            }
        }

        Repeater {
            model: tabs.currentIndex === 1 ? dashboard.rows : []
            delegate: RowLayout {
                required property var modelData
                Layout.fillWidth: true
                Body {
                    text: modelData.source + " · " + modelData.due + (modelData.missed ? qsTr(" · 上次未匹配") : "")
                    color: Theme.muted
                }
                PaperButton {
                    compact: true
                    text: qsTr("练习此资料")
                    onClicked: dashboard.startReview(dashboard.missedOnly, modelData.documentId)
                }
            }
        }

        Repeater {
            model: tabs.currentIndex === 2 ? dashboard.rows.slice(0, dashboard.pageSize) : []
            delegate: ColumnLayout {
                required property var modelData
                Layout.fillWidth: true
                Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.edge }
                Body { text: modelData.name + (modelData.highlighted ? qsTr(" · 已收藏") : "") + (modelData.enabled ? "" : qsTr(" · 已停用")); color: Theme.muted }
                Body { text: modelData.summary || "" }
                Body { visible: !!modelData.note; text: modelData.note }
                PaperButton {
                    compact: true
                    text: qsTr("查看片段")
                    onClicked: dashboard.openSource(modelData.documentId, modelData.page, modelData.firstLine, modelData.id)
                }
            }
        }

        RowLayout {
            visible: (tabs.currentIndex === 0 || tabs.currentIndex === 2)
                && (dashboard.offset > 0 || dashboard.rows.length > dashboard.pageSize)
            PaperButton {
                text: qsTr("上一批")
                enabled: dashboard.offset > 0
                onClicked: { dashboard.offset -= dashboard.pageSize; dashboard.refresh() }
            }
            PaperButton {
                text: qsTr("下一批")
                enabled: dashboard.rows.length > dashboard.pageSize
                onClicked: { dashboard.offset += dashboard.pageSize; dashboard.refresh() }
            }
        }

        ColumnLayout {
            visible: tabs.currentIndex === 3
            Layout.fillWidth: true
            PaperChoice {
                id: reportMode
                model: [qsTr("最近 7 天"), qsTr("最近 30 天")]
                accessibleLabel: qsTr("报告范围")
                onActivated: dashboard.refresh()
            }
            Body { visible: !!dashboard.report.from; text: qsTr("%1 至 %2").arg(dashboard.report.from).arg(dashboard.report.through); color: Theme.muted }
            Body { text: qsTr("专注 %1 分钟 · %2 轮").arg(Math.floor((dashboard.report.focusSeconds || 0) / 60)).arg(dashboard.report.focusSessions || 0) }
            Body { text: qsTr("期间完成计划 %1 项 · 期间到期仍待办 %2 项").arg(dashboard.report.tasksDone || 0).arg(dashboard.report.tasksPending || 0) }
            Body { text: qsTr("已答 %1 题 · 完成到期复习 %2 项 · 答案匹配 %3 题").arg(dashboard.report.reviews || 0).arg(dashboard.report.dueReviewed || 0).arg(dashboard.report.recalled || 0) }
            Body { text: qsTr("参与检索的主题 %1 个 · 期间收录片段覆盖 %2 个主题").arg(dashboard.report.topics || 0).arg(dashboard.report.newTopics || 0) }
        }

        PaperNotice { Layout.fillWidth: true; visible: text.length > 0; text: dashboard.notice; stateName: "error" }
    }
}
