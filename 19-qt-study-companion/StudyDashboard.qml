pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Frame {
    id: dashboard
    objectName: "studyDashboard"
    required property StudyCompanion companion
    signal openSource(string documentId, int page, int line, string blockId)
    signal startReview(bool missedOnly, string documentId)
    property int offset: 0
    property var rows: []
    property var report: ({})
    property var progress: ({})
    property var graph: ({nodes: [], edges: [], paths: [], weakTopics: [], truncated: false})
    property string quiz: ""
    property string quizFeedback: ""
    property string notice: ""
    property string today: ""
    readonly property var reminderOptions: companion.dailyReminderOptions
    readonly property var intervals: [0, 30, 45, 60, 90, 120, 180]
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
        today = companion.studyToday()
        switch (tabs.currentIndex) {
        case 0:
            rows = planMode.currentIndex === 2 ? companion.courseSchedule(offset)
                : companion.studyPlan(planMode.currentIndex === 0, offset)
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
        case 4:
            rows = []
            break
        case 5:
            rows = []
            graph = companion.learningGraph
            break
        }
        if (offset > 0 && rows.length === 0) {
            offset = Math.max(0, offset - pageSize)
            refresh()
        }
    }

    function editTask(task) {
        taskEditor.taskId = task ? task.id : ""
        taskKind.currentIndex = task ? Math.max(0, kinds.indexOf(task.kind)) : (planMode.currentIndex === 2 ? 2 : 0)
        taskTitle.text = task ? task.title : ""
        taskDate.text = task ? task.date : companion.studyToday()
        taskTime.text = task ? task.time || "" : ""
        weeklyClass.checked = task ? !!task.weekly : false
        taskError.text = ""
        taskEditor.open()
    }

    function showReviews() {
        tabs.currentIndex = 1
        refresh()
    }

    function showPlan(reminders) {
        tabs.currentIndex = reminders ? 4 : 0
        if (!reminders) {
            planMode.currentIndex = 0
            offset = 0
        }
        refresh()
    }

    function setReminder(key, value) {
        notice = companion.setDailyReminderOption(key, value) ? "" : qsTr("无法保存该提醒设置。时间应采用 HH:mm 格式。")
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
            PaperField { id: taskTime; Layout.fillWidth: true; placeholderText: qsTr("提醒时间 HH:mm（可选）"); maximumLength: 5; Accessible.name: placeholderText }
            PaperCheck { id: weeklyClass; text: qsTr("每周同一天重复"); visible: taskKind.currentIndex === 2 }
            PaperNotice { id: taskError; Layout.fillWidth: true; visible: text.length > 0; stateName: "error" }
            RowLayout {
                Layout.alignment: Qt.AlignRight
                PaperButton { text: qsTr("取消"); onClicked: taskEditor.close() }
                PaperButton {
                    text: qsTr("保存")
                    primary: true
                    enabled: taskTitle.text.trim().length > 0
                    onClicked: {
                        if (!dashboard.companion.saveScheduledStudyTask(taskEditor.taskId,
                                dashboard.kinds[taskKind.currentIndex], taskTitle.text, taskDate.text,
                                taskTime.text, weeklyClass.visible && weeklyClass.checked)) {
                            taskError.text = qsTr("无法保存。请检查日期和 24 小时制时间。")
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
            objectName: "dashboardTabs"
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
            PaperTab { text: qsTr("提醒设置") }
            PaperTab { text: qsTr("知识关联") }
        }

        Flow {
            Layout.fillWidth: true
            spacing: Theme.space8
            visible: tabs.currentIndex === 0
            PaperChoice {
                id: planMode
                model: [qsTr("今日与逾期"), qsTr("全部计划"), qsTr("课程表")]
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
            visible: tabs.currentIndex === 0 && planMode.currentIndex === 2
            text: qsTr("每周课程标记完成后，会自动排到下周同一天。")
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
                          + (modelData.time ? " " + modelData.time : "") + (modelData.weekly ? qsTr(" · 每周") : "")
                    color: Theme.muted
                }
                Body { text: modelData.title }
                Flow {
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    PaperButton {
                        compact: true
                        text: modelData.done ? qsTr("恢复待办") : qsTr("标记完成")
                        enabled: !modelData.weekly || modelData.done || modelData.date <= dashboard.today
                        onClicked: dashboard.notice = dashboard.companion.completeStudyTask(modelData.id, !modelData.done)
                            ? "" : qsTr("无法更新这项计划。")
                    }
                    PaperButton {
                        compact: true
                        visible: modelData.weekly && !modelData.done && modelData.canUndo
                        text: qsTr("撤销上次完成")
                        onClicked: dashboard.notice = dashboard.companion.completeStudyTask(modelData.id, false)
                            ? "" : qsTr("无法撤销上次完成。")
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

        ColumnLayout {
            Layout.fillWidth: true
            visible: tabs.currentIndex === 4
            PaperCheck {
                text: qsTr("提醒有具体时间的课程和计划")
                checked: dashboard.reminderOptions.calendar
                onToggled: dashboard.setReminder("calendar", checked)
            }
            PaperCheck {
                text: qsTr("两小时未互动时问候，每天最多一次")
                checked: dashboard.reminderOptions.greeting
                onToggled: dashboard.setReminder("greeting", checked)
            }
            PaperCheck {
                text: qsTr("主动学习建议")
                checked: dashboard.companion.learningPrompts
                onToggled: dashboard.companion.learningPrompts = checked
            }
            Flow {
                Layout.fillWidth: true
                spacing: Theme.space8
                PaperChoice {
                    model: dashboard.intervals.map(minutes => minutes ? qsTr("每 %1 分钟喝水").arg(minutes) : qsTr("喝水提醒关闭"))
                    currentIndex: Math.max(0, dashboard.intervals.indexOf(dashboard.reminderOptions.waterMinutes))
                    accessibleLabel: qsTr("喝水提醒间隔")
                    onActivated: index => dashboard.setReminder("waterMinutes", dashboard.intervals[index])
                }
                PaperChoice {
                    model: dashboard.intervals.map(minutes => minutes ? qsTr("每 %1 分钟休息").arg(minutes) : qsTr("休息提醒关闭"))
                    currentIndex: Math.max(0, dashboard.intervals.indexOf(dashboard.reminderOptions.breakMinutes))
                    accessibleLabel: qsTr("休息提醒间隔")
                    onActivated: index => dashboard.setReminder("breakMinutes", dashboard.intervals[index])
                }
                PaperChoice {
                    model: Array.from({length: 12}, (_, i) => qsTr("每天最多 %1 次").arg(i + 1))
                    currentIndex: Math.max(0, dashboard.reminderOptions.dailyLimit - 1)
                    accessibleLabel: qsTr("每个自然日主动提醒次数上限")
                    onActivated: index => dashboard.setReminder("dailyLimit", index + 1)
                }
            }
            PaperCheck {
                text: qsTr("按时段静默提醒")
                checked: dashboard.reminderOptions.quietHours
                onToggled: dashboard.setReminder("quietHours", checked)
            }
            Flow {
                Layout.fillWidth: true
                spacing: Theme.space8
                visible: dashboard.reminderOptions.quietHours
                PaperField {
                    width: 112
                    text: dashboard.reminderOptions.quietFrom
                    placeholderText: qsTr("静默开始 HH:mm")
                    maximumLength: 5
                    Accessible.name: placeholderText
                    onEditingFinished: dashboard.setReminder("quietFrom", text)
                }
                PaperField {
                    width: 112
                    text: dashboard.reminderOptions.quietTo
                    placeholderText: qsTr("静默结束 HH:mm")
                    maximumLength: 5
                    Accessible.name: placeholderText
                    onEditingFinished: dashboard.setReminder("quietTo", text)
                }
            }
            Flow {
                Layout.fillWidth: true
                spacing: Theme.space8
                PaperCheck {
                    text: qsTr("勿扰")
                    checked: dashboard.companion.doNotDisturb
                    onToggled: dashboard.companion.doNotDisturb = checked
                }
                PaperButton {
                    text: dashboard.companion.reminderSilenceUntil ? qsTr("恢复提醒") : qsTr("静默一小时")
                    onClicked: dashboard.companion.silenceDailyReminders(dashboard.companion.reminderSilenceUntil ? 0 : 60)
                }
            }
            Body {
                visible: dashboard.companion.reminderSilenceUntil.length > 0
                text: qsTr("主动提醒静默至 %1").arg(dashboard.companion.reminderSilenceUntil)
                color: Theme.muted
            }
            Body {
                text: qsTr("两次主动提醒至少间隔 15 分钟。勿扰、专注、游戏模式或全屏应用期间暂停主动提醒。")
                color: Theme.muted
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            visible: tabs.currentIndex === 5
            spacing: Theme.space8
            Body {
                text: qsTr("主题来自资料片段标题，关联强度来自同一份资料中的共同出现。薄弱度结合低置信片段、待复习次数和复习缺口动态计算。")
                color: Theme.muted
            }
            Body {
                visible: dashboard.graph.nodes.length === 0
                text: qsTr("资料形成主题后，这里会显示关联与学习路径。")
                color: Theme.muted
            }
            Repeater {
                model: dashboard.graph.nodes
                delegate: RowLayout {
                    required property var modelData
                    objectName: "topicNode_" + modelData.name
                    Layout.fillWidth: true
                    spacing: Theme.space8
                    Label { Layout.fillWidth: true; text: modelData.name; color: Theme.ink; elide: Text.ElideRight }
                    Body {
                        Layout.fillWidth: false
                        text: qsTr("%1 片段 · %2 资料 · 薄弱 %3").arg(modelData.blocks).arg(modelData.documents).arg(modelData.weakness)
                        color: Theme.muted
                    }
                    PaperButton {
                        objectName: "topicPractice_" + modelData.name
                        text: qsTr("专项练习")
                        enabled: modelData.blocks >= 2
                        onClicked: {
                            dashboard.quiz = dashboard.companion.startTopicReview(modelData.name)
                            dashboard.quizFeedback = ""
                            topicQuizAnswer.clear()
                        }
                    }
                }
            }
            Repeater {
                model: dashboard.graph.paths
                delegate: ColumnLayout {
                    required property var modelData
                    Layout.fillWidth: true
                    spacing: 2
                    Label { text: modelData.title; color: Theme.ink; font.weight: Font.DemiBold }
                    Body { text: modelData.summary; color: Theme.muted }
                    Repeater {
                        model: modelData.steps
                        delegate: Body {
                            required property var modelData
                            text: "→ " + modelData.topic + " · " + modelData.reason
                        }
                    }
                }
            }
            Body { text: dashboard.graph.truncated ? qsTr("主题过多，当前展示覆盖较多的 80 个主题。") : ""; color: Theme.muted }
            Body { visible: dashboard.quiz.length > 0; text: dashboard.quiz; color: Theme.ink }
            ScrollView {
                Layout.fillWidth: true
                Layout.preferredHeight: 78
                visible: dashboard.quiz.startsWith("1.")
                clip: true
                ScrollBar.vertical: PaperScrollBar {}
                TextArea {
                    id: topicQuizAnswer
                    objectName: "topicQuizAnswer"
                    wrapMode: TextEdit.Wrap
                    placeholderText: qsTr("每行写一题的答案")
                    Accessible.name: placeholderText
                    selectByMouse: true
                    color: Theme.ink
                    background: Rectangle { radius: Theme.radiusSmall; color: Theme.white; border.color: Theme.edge }
                }
            }
            RowLayout {
                visible: dashboard.quiz.startsWith("1.")
                PaperButton {
                    objectName: "submitTopicQuiz"
                    text: qsTr("提交专项答案")
                    enabled: topicQuizAnswer.text.trim().length > 0
                    onClicked: dashboard.quizFeedback = dashboard.companion.finishKnowledgeQuiz(topicQuizAnswer.text)
                }
                PaperButton {
                    objectName: "acceptTopicQuiz"
                    visible: dashboard.quizFeedback.startsWith("1.")
                    text: qsTr("依据正确")
                    onClicked: dashboard.quizFeedback = dashboard.companion.rateKnowledgeQuiz(true)
                }
                PaperButton {
                    objectName: "rejectTopicQuiz"
                    visible: dashboard.quizFeedback.startsWith("1.")
                    text: qsTr("依据需核对")
                    onClicked: dashboard.quizFeedback = dashboard.companion.rateKnowledgeQuiz(false)
                }
            }
            Body { visible: dashboard.quizFeedback.length > 0; text: dashboard.quizFeedback; color: Theme.muted }
        }

        PaperNotice { Layout.fillWidth: true; visible: text.length > 0; text: dashboard.notice; stateName: "error" }
    }
}
