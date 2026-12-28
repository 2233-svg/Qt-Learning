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
        border.color: field.activeFocus ? "#A77B35" : Theme.edge
    }
}
