import QtQuick
import QtQuick.Controls

SpinBox {
    id: control
    property string accessibleLabel: ""
    Accessible.name: accessibleLabel
    focusPolicy: Qt.StrongFocus
    editable: true
    implicitHeight: Theme.fieldHeight
    font.pixelSize: Theme.bodySize
    palette.base: Theme.white
    palette.button: Theme.hover
    palette.highlight: Theme.focus
    background: Rectangle {
        implicitWidth: 116
        radius: Theme.radiusSmall
        color: control.enabled ? Theme.white : Theme.disabled
        border.width: control.activeFocus ? 2 : 1
        border.color: control.activeFocus ? Theme.focus : Theme.controlEdge
    }
    contentItem: TextInput {
        z: 2
        text: control.textFromValue(control.value, control.locale)
        font: control.font
        color: control.enabled ? Theme.ink : Theme.weak
        selectionColor: Theme.focus
        selectedTextColor: Theme.lightText
        horizontalAlignment: Qt.AlignLeft
        verticalAlignment: Qt.AlignVCenter
        readOnly: !control.editable
        selectByMouse: true
        validator: control.validator
        inputMethodHints: Qt.ImhFormattedNumbersOnly
        Accessible.name: control.accessibleLabel
    }
    up.indicator: Rectangle {
        x: control.width - width - 2
        y: 2
        implicitWidth: 32
        implicitHeight: control.height - 4
        radius: Theme.radiusSmall - 2
        color: control.up.pressed ? Theme.pressed : control.up.hovered ? Theme.hover : "transparent"
        PaperIcon {
            anchors.centerIn: parent
            name: "add"
            color: control.enabled ? Theme.ink : Theme.weak
        }
    }
    down.indicator: Rectangle {
        x: 2
        y: 2
        implicitWidth: 32
        implicitHeight: control.height - 4
        radius: Theme.radiusSmall - 2
        color: control.down.pressed ? Theme.pressed : control.down.hovered ? Theme.hover : "transparent"
        PaperIcon {
            anchors.centerIn: parent
            name: "canceled"
            color: control.enabled ? Theme.ink : Theme.weak
        }
    }
}
