import QtQuick
import QtQuick.Controls
import QtQuick.Window

TabButton {
    id: control
    implicitHeight: Theme.buttonHeight
    leftPadding: Theme.space4
    rightPadding: leftPadding
    font.pixelSize: Theme.metaSize
    font.weight: checked ? Font.DemiBold : Font.Normal
    focusPolicy: Qt.StrongFocus
    contentItem: Text {
        text: control.text
        font: control.font
        color: !control.enabled ? Theme.weak : control.checked ? Theme.ink : Theme.muted
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    background: Rectangle {
        radius: Theme.radiusSmall
        color: control.down ? Theme.pressed : control.hovered ? Theme.hover : "transparent"
        border.width: control.visualFocus ? 2 : 0
        border.color: Theme.focus
        Behavior on color {
            enabled: Theme.animate(control.Window.window)
            ColorAnimation { duration: Theme.selectionDuration; easing.type: Easing.OutCubic }
        }
        Rectangle {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            width: Math.max(0, parent.width - 2 * Theme.space8)
            height: 2
            visible: control.checked
            color: Theme.focus
        }
    }
}
