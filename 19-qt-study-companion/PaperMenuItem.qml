import QtQuick
import QtQuick.Controls

MenuItem {
    id: entry
    property bool danger: false
    implicitHeight: 34
    leftPadding: Theme.space12
    rightPadding: Theme.space12 + (checkable ? Theme.iconSize + Theme.space8 : 0)
    font.pixelSize: Theme.bodySize

    contentItem: Text {
        text: entry.text
        textFormat: Text.PlainText
        font: entry.font
        color: !entry.enabled ? Theme.weak : entry.danger ? Theme.error : Theme.ink
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    indicator: PaperIcon {
        visible: entry.checkable && entry.checked
        x: entry.width - width - Theme.space12
        y: (entry.height - height) / 2
        name: "done"
        color: entry.enabled ? Theme.focus : Theme.weak
    }

    background: Rectangle {
        implicitWidth: 160
        radius: Theme.radiusSmall
        color: entry.down ? Theme.pressed : entry.highlighted || entry.hovered
            ? (entry.danger ? Theme.errorSurface : Theme.hover) : "transparent"
        border.width: entry.visualFocus ? 2 : 0
        border.color: Theme.focus
    }
}
