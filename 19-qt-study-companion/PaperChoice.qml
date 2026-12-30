import QtQuick
import QtQuick.Controls
import QtQuick.Window

ComboBox {
    id: control
    property string accessibleLabel: displayText
    property string optionSuffix: ""
    Accessible.name: accessibleLabel
    focusPolicy: Qt.StrongFocus
    implicitHeight: Theme.fieldHeight
    leftPadding: Theme.space12
    rightPadding: Theme.space12 + Theme.iconSize + Theme.space4
    font.pixelSize: Theme.bodySize
    contentItem: Text {
        text: control.displayText
        color: control.enabled ? Theme.ink : Theme.weak
        font: control.font
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    indicator: PaperIcon {
        x: control.width - width - Theme.space12
        y: (control.height - height) / 2
        name: "down"
        color: Theme.weak
    }
    background: Rectangle {
        radius: Theme.radiusSmall
        color: !control.enabled ? Theme.disabled : control.down ? Theme.pressed
            : control.hovered ? Theme.hover : Theme.white
        border.width: control.activeFocus || control.down ? 2 : 1
        border.color: border.width === 2 ? Theme.focus : Theme.controlEdge
    }
    delegate: ItemDelegate {
        id: option
        required property int index
        width: ListView.view ? ListView.view.width : control.width
        height: 34
        leftPadding: Theme.space12
        rightPadding: Theme.space12 + Theme.iconSize
        text: control.textAt(index) + control.optionSuffix
        highlighted: control.highlightedIndex === index
        Accessible.selected: control.currentIndex === index
        contentItem: Text {
            text: option.text
            color: Theme.ink
            font.pixelSize: Theme.bodySize
            font.weight: control.currentIndex === option.index ? Font.DemiBold : Font.Normal
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
        PaperIcon {
            anchors.right: parent.right
            anchors.rightMargin: Theme.space8
            anchors.verticalCenter: parent.verticalCenter
            visible: control.currentIndex === option.index
            name: "done"
            color: Theme.focus
        }
        background: Rectangle {
            radius: Theme.radiusSmall
            color: control.currentIndex === option.index ? Theme.goldPale
                : option.highlighted || option.hovered ? Theme.hover : Theme.white
            border.width: option.highlighted ? 2 : 0
            border.color: Theme.focus
        }
    }
    popup: Popup {
        y: control.height
        width: control.width
        padding: Theme.space4
        implicitHeight: Math.min(contentItem.implicitHeight + 2 * padding, 280,
                                 control.Window.window ? control.Window.window.height - 24 : 280)
        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
            ScrollBar.vertical: PaperScrollBar {}
        }
        background: Rectangle { color: Theme.white; radius: Theme.radiusSmall; border.color: Theme.controlEdge }
    }
}
