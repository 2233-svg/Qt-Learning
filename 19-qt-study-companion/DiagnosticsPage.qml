pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}

    ColumnLayout {
        x: 16
        y: 12
        width: Math.max(0, root.availableWidth - 32)
        spacing: Theme.space12

        Label {
            Layout.fillWidth: true
            text: "诊断与更新"
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        Label {
            Layout.fillWidth: true
            objectName: "appVersionLabel"
            text: "当前版本 v" + root.companion.appVersion
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        PaperNotice {
            Layout.fillWidth: true
            objectName: "crashNotice"
            visible: root.companion.lastCrashNotice.length > 0
            text: root.companion.lastCrashNotice
            stateName: "error"
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperButton {
                objectName: "checkUpdatesButton"
                text: root.companion.checkingForUpdates ? "正在检查更新…" : "检查更新"
                enabled: !root.companion.checkingForUpdates
                onClicked: root.companion.checkForUpdates()
            }
            PaperButton {
                objectName: "openUpdatePageButton"
                text: "打开发布页面"
                enabled: root.companion.updateAvailable || root.companion.updateUrl.length > 0
                onClicked: root.companion.openUpdatePage()
            }
        }
        Label {
            Layout.fillWidth: true
            objectName: "updateStatusLabel"
            text: root.companion.updateStatus.length > 0 ? root.companion.updateStatus
                : "尚未检查更新。更新检查只读取公开的发布信息，不会上传你的数据。"
            wrapMode: Text.Wrap
            color: Theme.ink
        }
        Label {
            Layout.fillWidth: true
            visible: root.companion.updateNotes.length > 0
            text: root.companion.updateNotes
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperButton {
                objectName: "exportDiagnosticsButton"
                text: "导出诊断包…"
                primary: true
                onClicked: root.companion.exportDiagnostics()
            }
            PaperButton {
                objectName: "clearDiagnosticsButton"
                text: "清空记录"
                enabled: root.companion.diagnosticLogs.length > 0
                onClicked: root.companion.clearDiagnostics()
            }
        }
        Label {
            Layout.fillWidth: true
            objectName: "diagnosticsStatusLabel"
            visible: text.length > 0
            text: root.companion.diagnosticsStatus
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Label {
            text: "最近记录"
            font.pixelSize: Theme.sectionSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        Label {
            Layout.fillWidth: true
            visible: root.companion.diagnosticLogs.length === 0
            text: "还没有诊断记录。"
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Repeater {
            model: root.companion.diagnosticLogs
            delegate: ColumnLayout {
                required property var modelData
                Layout.fillWidth: true
                spacing: 0
                Label {
                    Layout.fillWidth: true
                    text: (modelData.timeLabel || modelData.time) + "  ·  " + modelData.category + "  ·  " + modelData.level
                    color: Theme.muted
                    font.pixelSize: Theme.metaSize
                }
                Label {
                    Layout.fillWidth: true
                    text: modelData.message
                    wrapMode: Text.Wrap
                    color: Theme.ink
                }
            }
        }
        Item { Layout.preferredHeight: 12 }
    }
}
