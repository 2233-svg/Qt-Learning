import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: focusWindow
    required property StudyCompanion companion
    signal reviewRequested()
    readonly property bool activeSession: companion.focusing
    readonly property int displaySeconds: activeSession
        ? companion.remainingSeconds : duration.value * 60

    objectName: "focusWindow"
    title: companion.characterName + " · 专注计时"
    width: 388
    height: 370
    minimumWidth: 360
    minimumHeight: 350
    color: Theme.paper

    function present() {
        show()
        raise()
        requestActivate()
        if (!activeSession)
            goal.forceActiveFocus()
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 10

        Text {
            text: "专注时间"
            color: Theme.ink
            font.pixelSize: 21
            font.weight: Font.DemiBold
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 100
            color: Theme.ink
            radius: 12

            Column {
                width: parent.width - 40
                anchors.centerIn: parent
                spacing: 8

                Text {
                    objectName: "countdown"
                    anchors.horizontalCenter: parent.horizontalCenter
                    readonly property int minutes: Math.floor(focusWindow.displaySeconds / 60)
                    readonly property int seconds: focusWindow.displaySeconds % 60
                    text: String(minutes).padStart(2, "0") + ":" + String(seconds).padStart(2, "0")
                    color: "#FFF5DF"
                    font.pixelSize: 37
                    font.weight: Font.DemiBold
                    font.family: "Consolas"
                }
                Rectangle {
                    width: parent.width
                    height: 4
                    radius: 2
                    color: "#536077"
                    Rectangle {
                        height: parent.height
                        width: focusWindow.activeSession
                            ? parent.width * focusWindow.displaySeconds / focusWindow.companion.totalSeconds
                            : parent.width
                        radius: 2
                        color: Theme.gold
                        Behavior on width { NumberAnimation { duration: 200 } }
                    }
                }
            }
        }

        Text {
            text: "学习目标"
            color: Theme.ink
            font.pixelSize: 13
        }
        PaperField {
            id: goal
            objectName: "focusGoal"
            Accessible.name: "学习目标"
            Layout.fillWidth: true
            enabled: !focusWindow.activeSession
            placeholderText: "例如：学会 Git 的合并和变基"
            maximumLength: 180
        }

        RowLayout {
            Layout.fillWidth: true
            Text { text: "分钟"; color: Theme.ink; font.pixelSize: 13 }
            SpinBox {
                id: duration
                objectName: "focusMinutes"
                Accessible.name: "专注分钟数"
                from: 1
                to: 180
                value: focusWindow.companion.focusMinutes
                editable: true
                enabled: !focusWindow.activeSession
            }
            Item { Layout.fillWidth: true }
        }
        Item { Layout.fillHeight: true }

        RowLayout {
            Layout.fillWidth: true
            PaperButton {
                text: "打开对话"
                onClicked: focusWindow.reviewRequested()
            }
            Item { Layout.fillWidth: true }
            PaperButton {
                objectName: "focusStartStop"
                primary: true
                text: focusWindow.activeSession ? "结束计时" : "开始专注"
                onClicked: {
                    if (focusWindow.activeSession)
                        focusWindow.companion.stopFocus()
                    else {
                        focusWindow.companion.startFocus(goal.text, duration.value)
                        focusWindow.hide()
                    }
                }
            }
        }
    }
}
