import QtQuick
import QtQuick.Controls

CheckBox {
    id: control
    implicitHeight: Math.max(30, implicitContentHeight + 2 * Theme.space4)
    leftPadding: Theme.space4
    rightPadding: Theme.space4
    spacing: Theme.space8
    font.pixelSize: Theme.bodySize
    focusPolicy: Qt.StrongFocus
    indicator: Rectangle {
        x: control.leftPadding
        y: (control.height - height) / 2
        implicitWidth: Theme.iconSize
        implicitHeight: Theme.iconSize
        radius: 3
        border.color: control.checked && control.enabled ? Theme.ink : Theme.controlEdge
        color: !control.enabled ? Theme.disabled : control.checked ? Theme.ink : Theme.white
        PaperIcon {
            anchors.fill: parent
            name: "done"
            visible: control.checked
            color: control.enabled ? Theme.lightText : Theme.weak
        }
    }
    contentItem: Text {
        leftPadding: control.indicator.width + control.spacing
        text: control.text
        color: control.enabled ? Theme.ink : Theme.weak
        font: control.font
        verticalAlignment: Text.AlignVCenter
    }
    background: Rectangle {
        radius: Theme.radiusSmall
        color: control.down ? Theme.pressed : control.hovered ? Theme.hover : "transparent"
        border.width: control.visualFocus ? 2 : 0
        border.color: Theme.focus
    }
}
