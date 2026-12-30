import QtQuick
import QtQuick.Controls

ScrollBar {
    id: control
    padding: 2
    minimumSize: 0.08
    contentItem: Rectangle {
        implicitWidth: 6
        implicitHeight: 6
        radius: 3
        color: control.hovered || control.pressed ? Theme.weak : Theme.controlEdge
        opacity: control.size < 1 && control.policy !== ScrollBar.AlwaysOff ? 1 : 0
    }
    background: null
}
