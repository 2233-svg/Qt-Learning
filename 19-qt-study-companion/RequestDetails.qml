pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    required property StudyCompanion companion
    signal closeRequested()
    color: Theme.white
    border.color: Theme.edge

    function focusHeading() { closeButton.forceActiveFocus(Qt.TabFocusReason) }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.space12
        spacing: Theme.space8

        RowLayout {
            Layout.fillWidth: true
            Label {
                Layout.fillWidth: true
                text: "最近请求详情"
                color: Theme.ink
                font.pixelSize: Theme.sectionSize
                font.weight: Font.DemiBold
                Accessible.role: Accessible.Heading
            }
            PaperButton {
                id: closeButton
                text: "关闭"
                accessibleLabel: "关闭请求详情"
                compact: true
                onClicked: root.closeRequested()
            }
        }

        PaperTabs {
            id: tabs
            Layout.fillWidth: true
            PaperTab { text: "上下文" }
            PaperTab { text: "Token 用量" }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: tabs.currentIndex

            ColumnLayout {
                spacing: Theme.space8
                PaperNotice {
                    readonly property string route: root.companion.activeModelRoute.length
                        ? root.companion.activeModelRoute : root.companion.lastModelRoute
                    Layout.fillWidth: true
                    wrapMode: Text.Wrap
                    text: (root.companion.requestContext.length
                        ? root.companion.requestContext.length + " 条消息 · 约 " + root.companion.contextTokenEstimate + " tokens"
                        : "还没有可查看的请求上下文。")
                        + (route.length ? "\n路由：" + route : "")
                }
                ListView {
                    id: requests
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    model: root.companion.requestContext
                    spacing: Theme.space8
                    clip: true
                    ScrollBar.vertical: PaperScrollBar { }
                    delegate: Frame {
                        id: entry
                        required property var modelData
                        width: Math.max(0, requests.width - Theme.space12)
                        padding: Theme.space8
                        background: Rectangle { color: Theme.paper; radius: Theme.radiusSmall; border.color: Theme.edge }
                        ColumnLayout {
                            width: parent.width
                            Label {
                                text: entry.modelData.contextSummary ? qsTr("较早对话摘录")
                                    : entry.modelData.role === "system" ? "系统设定"
                                    : entry.modelData.role === "assistant" ? root.companion.characterName : "用户"
                                color: Theme.muted
                                font.pixelSize: Theme.metaSize
                                font.weight: Font.DemiBold
                            }
                            TextEdit {
                                Layout.fillWidth: true
                                Layout.preferredHeight: contentHeight
                                text: entry.modelData.content
                                textFormat: TextEdit.PlainText
                                color: Theme.ink
                                font.pixelSize: Theme.bodySize
                                readOnly: true
                                selectByMouse: true
                                wrapMode: TextEdit.Wrap
                            }
                        }
                    }
                }
            }

            ScrollView {
                id: usageScroll
                contentWidth: availableWidth
                clip: true
                ScrollBar.vertical: PaperScrollBar {}
                ColumnLayout {
                    width: usageScroll.availableWidth
                    spacing: Theme.space8
                    Repeater {
                        model: [
                            { label: "最近请求 · 输入", value: root.companion.inputTokens },
                            { label: "最近请求 · 输出", value: root.companion.outputTokens },
                            { label: "今日 · 已用 token", value: root.companion.dailyTokensUsed },
                            { label: "今日 · 剩余 token", value: root.companion.dailyTokensRemaining < 0
                                ? "不限制" : root.companion.dailyTokensRemaining },
                            { label: "当前角色累计 · 输入", value: root.companion.totalInputTokens },
                            { label: "当前角色累计 · 输出", value: root.companion.totalOutputTokens }
                        ]
                        delegate: RowLayout {
                            required property var modelData
                            Layout.fillWidth: true
                            Layout.minimumHeight: 32
                            Label { Layout.fillWidth: true; text: modelData.label; color: Theme.ink; font.pixelSize: Theme.bodySize }
                            Label {
                                text: typeof modelData.value === "number" ? modelData.value.toLocaleString() : modelData.value
                                color: Theme.ink
                                font.pixelSize: Theme.bodySize
                                font.weight: Font.DemiBold
                            }
                        }
                    }
                    PaperNotice {
                        Layout.fillWidth: true
                        text: root.companion.usageEstimated ? "最近请求为估算值。" : "最近请求用量来自模型接口。"
                        wrapMode: Text.Wrap
                    }
                }
            }
        }
    }
}
