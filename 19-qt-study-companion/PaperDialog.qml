import QtQuick
import QtQuick.Controls

Dialog {
    id: control
    property Item returnFocus
    property bool destructive: false
    property string acceptLabel: qsTr("确定")
    anchors.centerIn: Overlay.overlay
    width: Math.min(400, Overlay.overlay ? Overlay.overlay.width - 2 * Theme.space16 : 400)
    padding: Theme.space24
    spacing: Theme.space12
    modal: true
    focus: true
    background: Rectangle { color: Theme.white; radius: Theme.radiusCard; border.color: Theme.controlEdge }
    Overlay.modal: Rectangle { color: Theme.overlay }
    header: Label {
        text: control.title
        leftPadding: control.padding
        rightPadding: control.padding
        topPadding: control.padding
        color: Theme.ink
        font.pixelSize: Theme.sectionSize
        font.weight: Font.DemiBold
        wrapMode: Text.Wrap
        Accessible.role: Accessible.Heading
    }
    footer: DialogButtonBox {
        padding: control.padding
        topPadding: 0
        spacing: Theme.space8
        alignment: Qt.AlignRight
        background: null
        PaperButton {
            id: cancelButton
            text: qsTr("取消")
            DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
        }
        PaperButton {
            text: control.acceptLabel
            danger: control.destructive
            primary: !danger
            DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
        }
    }
    onOpened: cancelButton.forceActiveFocus(Qt.TabFocusReason)
    onClosed: if (returnFocus && returnFocus.visible) returnFocus.forceActiveFocus(Qt.TabFocusReason)
}
