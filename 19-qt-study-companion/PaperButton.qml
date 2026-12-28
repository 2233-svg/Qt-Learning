import QtQuick
import QtQuick.Controls

Button {
    id: control
    property bool primary: false

    implicitHeight: 36
    leftPadding: 12
    rightPadding: 12
    opacity: enabled ? 1 : 0.48
    font.pixelSize: 13
    font.weight: primary ? Font.DemiBold : Font.Normal

    contentItem: Text {
        text: control.text
        color: control.primary ? "#FFF8E5" : Theme.ink
        font: control.font
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
    background: Rectangle {
        radius: 8
        color: control.primary
            ? (control.down ? "#192131" : control.hovered ? "#35435F" : Theme.ink)
            : (control.down ? "#EAE4D6" : control.hovered ? "#F9F5EB" : Theme.white)
        border.color: control.activeFocus ? "#A77B35" : control.primary ? Theme.ink : Theme.edge
    }
}
