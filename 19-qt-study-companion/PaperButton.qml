import QtQuick
import QtQuick.Controls

Button {
    id: control
    property bool primary: false
    property bool compact: false
    property bool quiet: false
    property bool selected: false
    property string accessibleLabel: text
    Accessible.name: accessibleLabel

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
            : control.selected ? Theme.goldPale : control.quiet
              ? (control.down ? "#EAE4D6" : control.hovered ? "#F5F0E5" : "transparent")
              : (control.down ? "#EAE4D6" : control.hovered ? "#F9F5EB" : Theme.white)
        border.width: control.activeFocus ? 2 : control.quiet && !control.selected ? 0 : 1
        border.color: control.activeFocus
            ? Theme.focus : control.primary ? Theme.ink : control.selected ? Theme.focus : Theme.controlEdge
    }
    ToolTip.visible: hovered && accessibleLabel !== text
    ToolTip.text: accessibleLabel
    ToolTip.delay: 500
}
