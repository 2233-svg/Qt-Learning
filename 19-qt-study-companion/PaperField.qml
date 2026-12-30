import QtQuick
import QtQuick.Controls

TextField {
    id: field
    property bool invalid: false
    implicitHeight: Theme.fieldHeight
    padding: Theme.space12
    selectByMouse: true
    color: enabled ? Theme.ink : Theme.weak
    placeholderTextColor: Theme.weak
    selectionColor: Theme.ink
    selectedTextColor: Theme.lightText
    font.pixelSize: Theme.bodySize
    background: Rectangle {
        color: !field.enabled ? Theme.disabled : field.invalid ? Theme.errorSurface
            : field.hovered && !field.activeFocus ? Theme.hover : Theme.white
        radius: Theme.radiusSmall
        border.width: field.activeFocus ? 2 : 1
        border.color: field.activeFocus ? Theme.focus : field.invalid ? Theme.error : Theme.controlEdge
    }
}
