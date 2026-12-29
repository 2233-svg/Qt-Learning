import QtQuick
import QtQuick.Controls

Button {
    id: control
    property bool primary: false
    property bool compact: false
    property bool quiet: false

    implicitHeight: compact ? 30 : 36
    leftPadding: compact ? 9 : 12
    rightPadding: compact ? 9 : 12
    opacity: enabled ? 1 : 0.48
    font.pixelSize: compact ? 12 : 13
    font.weight: primary ? Font.DemiBold : Font.Normal

    contentItem: Text {
        text: control.text
        color: control.primary ? "#FFF8E5" : control.quiet ? Theme.muted : Theme.ink
        font: control.font
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    background: Rectangle {
        radius: control.compact ? 7 : 8
        color: control.primary
            ? (control.down ? "#192131" : control.hovered ? "#35435F" : Theme.ink)
            : control.quiet
              ? (control.down ? "#EAE4D6" : control.hovered ? "#F5F0E5" : "transparent")
              : (control.down ? "#EAE4D6" : control.hovered ? "#F9F5EB" : Theme.white)
        border.width: control.quiet && !control.activeFocus ? 0 : 1
        border.color: control.activeFocus
            ? "#A77B35" : control.primary ? Theme.ink : Theme.edge
    }
}
