import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: focusWindow
    required property StudyCompanion companion
    signal reviewRequested()
    signal sessionStarted()
    property bool reducedMotion: false
    readonly property bool activeSession: companion.focusing
    readonly property int displaySeconds: activeSession
        ? companion.remainingSeconds : duration.value * 60

    objectName: "focusWindow"
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.space24
        spacing: Theme.space8

        Text {
            text: "专注时间"
            color: Theme.ink
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 100
            color: Theme.ink
            radius: Theme.radiusPanel

            Column {
                width: parent.width - 2 * Theme.space24
                anchors.centerIn: parent
                spacing: Theme.space8

                Text {
                    objectName: "countdown"
                    anchors.horizontalCenter: parent.horizontalCenter
                    readonly property int minutes: Math.floor(focusWindow.displaySeconds / 60)
                    readonly property int seconds: focusWindow.displaySeconds % 60
                    text: String(minutes).padStart(2, "0") + ":" + String(seconds).padStart(2, "0")
                        + (focusWindow.companion.focusPaused ? "  已暂停" : "")
                    color: Theme.lightText
                    font.pixelSize: 37
                    font.weight: Font.DemiBold
                    font.family: "Consolas"
                }
                Rectangle {
                    width: parent.width
                    height: 4
                    radius: 2
                    color: Theme.controlEdge
                    Rectangle {
                        height: parent.height
                        width: focusWindow.activeSession
                            ? parent.width * focusWindow.displaySeconds / focusWindow.companion.totalSeconds
                            : parent.width
                        radius: 2
                        color: Theme.gold
                        Behavior on width {
                            enabled: !focusWindow.reducedMotion
                            NumberAnimation { duration: Theme.progressDuration; easing.type: Easing.OutCubic }
                        }
                    }
                }
            }
        }

        Text {
            text: "学习目标"
            color: Theme.ink
            font.pixelSize: Theme.bodySize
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
            Text { text: "分钟"; color: Theme.ink; font.pixelSize: Theme.bodySize }
            SpinBox {
                id: duration
                objectName: "focusMinutes"
                Accessible.name: "专注分钟数"
                from: 1
                to: 180
                value: focusWindow.companion.focusMinutes
                editable: true
                enabled: !focusWindow.activeSession
                implicitHeight: Theme.fieldHeight
                font.pixelSize: Theme.bodySize
                palette.base: Theme.white
                palette.button: Theme.hover
                palette.highlight: Theme.focus
                background: Rectangle {
                    implicitWidth: 144
                    radius: Theme.radiusSmall
                    color: duration.enabled ? Theme.white : Theme.disabled
                    border.width: duration.activeFocus ? 2 : 1
                    border.color: duration.activeFocus ? Theme.focus : Theme.controlEdge
                }
                up.indicator: StepIndicator {
                    x: duration.width - width - 2
                    name: "add"
                    pressed: duration.up.pressed
                }
                down.indicator: StepIndicator {
                    x: 2
                    name: "canceled"
                    pressed: duration.down.pressed
                }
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
                visible: focusWindow.activeSession
                text: focusWindow.companion.focusPaused ? "继续" : "暂停"
                onClicked: focusWindow.companion.toggleFocusPause()
            }
            PaperButton {
                objectName: "focusStartStop"
                primary: true
                text: focusWindow.activeSession ? "结束计时" : "开始专注"
                onClicked: {
                    if (focusWindow.activeSession)
                        focusWindow.companion.stopFocus()
                    else {
                        focusWindow.companion.startFocus(goal.text, duration.value)
                        focusWindow.sessionStarted()
                    }
                }
            }
        }
    }

    component StepIndicator: Rectangle {
        property string name
        property bool pressed
        y: 2
        implicitWidth: 34
        implicitHeight: Theme.fieldHeight - 4
        radius: Theme.radiusSmall - 2
        color: pressed ? Theme.pressed : enabled ? Theme.hover : Theme.disabled
        PaperIcon { anchors.centerIn: parent; name: parent.name; color: parent.enabled ? Theme.ink : Theme.weak }
    }
}
