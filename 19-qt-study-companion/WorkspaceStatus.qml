pragma ComponentBehavior: Bound

import QtQuick

Item {
    id: workspace
    required property StudyCompanion companion
    visible: false

    property var recent: ({})
    readonly property int attentionCount: companion.documentReviewQueue.length
        + companion.knowledgeConflictCount + companion.relationshipChanges.length
    readonly property var attention: {
        if (companion.dataRestorePending)
            return status("restore", qsTr("待应用数据恢复"), "pending", "data", qsTr("重启前可查看恢复详情。"))
        if (attentionCount > 0)
            return status("confirm", qsTr("%1 项待确认").arg(attentionCount), "pending", "confirm",
                qsTr("到知识库查看 OCR 草稿、资料冲突或互动偏好。"))
        const reminder = companion.dailyReminder
        if (reminder.title)
            return status("reminder", reminder.title, "pending", reminder.target, reminder.detail)
        if (companion.reviewPending)
            return status("focus-review", qsTr("待复盘"), "pending", "focus", qsTr("专注结束后可在这里复盘。"))
        return ({})
    }

    readonly property var activity: {
        if (companion.importingDocuments)
            return status("import", qsTr("正在导入资料"), "busy", "knowledge-import",
                companion.documentImportStatus, true)
        if (companion.rebuildingLibraryIndex)
            return status("index", qsTr("正在重建索引"), "busy", "knowledge-library",
                qsTr("全文索引正在后台维护。"), true)
        if (companion.knowledgeQueryPending)
            return status("search", qsTr("正在检索资料"), "busy", "knowledge",
                qsTr("正在本机查找相关片段。"), true)
        if (companion.preparingVision)
            return status("vision", qsTr("正在准备图片"), "busy", "chat", "", true)
        if (companion.dailyToolActivity.length > 0)
            return status("daily-tool", companion.dailyToolActivity, "busy", "chat", "", true)
        if (companion.aiProofreading.running)
            return status("ocr", qsTr("正在核对 OCR"), "busy", "confirm",
                companion.aiProofreading.status || "", true)
        if (companion.knowledgeAnalysisTopic.length > 0)
            return status("analysis", qsTr("正在分析可入库知识"), "busy", "knowledge-library",
                companion.knowledgeAnalysisTopic, true)
        if (companion.agentBusy)
            return status("agent", qsTr("Agent 执行中"), "busy", "agent", companion.agentStatus)
        if (companion.extractingKeywords)
            return status("keywords", qsTr("正在提炼关键词"), "busy", "knowledge-keywords", "", true)
        if (companion.voiceListening)
            return status("listening", qsTr("正在听写"), "busy", "voice", companion.voiceStatus)
        if (companion.voiceSpeaking)
            return status("speaking", qsTr("正在朗读"), "busy", "voice", companion.voiceStatus)
        if (companion.importingAvatar)
            return status("avatar", qsTr("正在导入模型"), "busy", "avatar")
        if (companion.voiceTrainerBusy)
            return status("training", qsTr("正在准备训练"), "busy", "voice", companion.voiceTrainerStatus)
        if (companion.exportingMemories)
            return status("memory-export", qsTr("正在导出记忆"), "busy", "memory")
        if (companion.replyStage === StudyCompanion.Thinking || companion.replyStage === StudyCompanion.Writing)
            return status("chat", qsTr("正在回答"), "busy", "chat-reasoning")
        return ({})
    }

    readonly property var current: {
        if (companion.focusPaused)
            return status("focus-paused", qsTr("专注已暂停"), "pending", "focus")
        if (companion.focusing) {
            const seconds = companion.remainingSeconds
            const time = String(Math.floor(seconds / 60)).padStart(2, "0") + ":" + String(seconds % 60).padStart(2, "0")
            return status("focus", qsTr("专注 · %1").arg(time), "busy", "focus")
        }
        if (companion.doNotDisturb)
            return status("quiet", qsTr("勿扰"), "quiet", "reminders")
        if (companion.gameCompanionMode)
            return status("game", qsTr("游戏陪玩"), "neutral", "")
        if (activity.key)
            return activity
        if (recent.key)
            return recent
        if (companion.replyStage === StudyCompanion.Failed)
            return status("reply-error", qsTr("回复失败"), "error", "chat", companion.chatError)
        if (attention.key)
            return attention
        return status("ready", qsTr("就绪"), "neutral", "")
    }

    function status(key, title, tone, target, detail = "", bubble = false) {
        return { key: key, title: title, tone: tone, target: target, detail: detail, bubble: bubble }
    }

    function report(kind, outcome, message) {
        const failed = outcome === "error"
        const canceled = outcome === "canceled"
        let text = ""
        let target = ""
        switch (kind) {
        case "import":
            text = failed ? qsTr("资料导入有失败项") : canceled ? qsTr("已取消导入")
                : outcome === "pending" ? qsTr("资料待复核") : qsTr("资料导入完成")
            target = outcome === "pending" ? "confirm" : "knowledge-import"
            break
        case "index":
            text = failed ? qsTr("索引重建失败") : qsTr("全文索引重建完成")
            target = "knowledge-library"
            break
        case "search":
            text = failed ? qsTr("知识检索失败") : qsTr("资料检索结束")
            target = "knowledge"
            break
        default:
            return
        }
        recent = status(kind + "-result", text, canceled ? "neutral" : outcome, target, message)
        resultTimer.restart()
    }

    Timer { id: resultTimer; interval: 12000; onTriggered: workspace.recent = ({}) }

    Connections {
        target: workspace.companion
        function onWorkspaceTaskFinished(kind, outcome, message) { workspace.report(kind, outcome, message) }
    }
}
