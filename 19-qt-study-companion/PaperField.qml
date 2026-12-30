import QtQuick
import QtQuick.Controls

TextField {
    id: field
    implicitHeight: 38
    padding: 9
    selectByMouse: true
    color: Theme.ink
    placeholderTextColor: Theme.muted
    font.pixelSize: 13
    background: Rectangle {
        color: Theme.white
        radius: 7
        border.width: field.activeFocus ? 2 : 1
        border.color: field.activeFocus ? Theme.focus : Theme.controlEdge
    }
}
