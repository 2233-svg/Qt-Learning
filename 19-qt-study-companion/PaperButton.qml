import QtQuick
import QtQuick.Controls
import QtQuick.Window

Button {
    id: control
    property bool primary: false
    property bool compact: false
    property bool quiet: false
    property bool selected: false
    property bool danger: false
    property bool link: false
    property bool wrapLabel: false
    property string glyph: ""
    property string leadingGlyph: ""
    property string accessibleLabel: text
    readonly property bool filled: primary || danger
    readonly property bool keyboardFocus: visualFocus
    Accessible.name: accessibleLabel
    Accessible.selected: selected
    focusPolicy: Qt.StrongFocus

    implicitHeight: Math.max(compact ? Theme.compactHeight : Theme.buttonHeight,
                             implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(compact ? Theme.compactHeight : Theme.buttonHeight,
                            implicitContentWidth + leftPadding + rightPadding)
    leftPadding: compact ? Theme.space8 : Theme.space12
    rightPadding: leftPadding
    topPadding: Theme.space4
    bottomPadding: topPadding
    font.pixelSize: compact ? Theme.metaSize : Theme.bodySize
    font.weight: filled || selected ? Font.DemiBold : Font.Normal

    contentItem: Item {
        implicitWidth: control.glyph.length ? Theme.iconSize : label.implicitWidth + labelInset
        implicitHeight: control.glyph.length ? Theme.iconSize : label.implicitHeight
        readonly property color foreground: !control.enabled ? Theme.weak
            : control.filled ? Theme.lightText : control.quiet && !control.link ? Theme.muted : Theme.ink
        readonly property int labelInset: control.leadingGlyph.length ? Theme.iconSize + Theme.space4 : 0
        PaperIcon {
            anchors.centerIn: parent
            visible: control.glyph.length > 0
            name: control.glyph
            color: parent.foreground
        }
        PaperIcon {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.leadingGlyph.length > 0
            name: control.leadingGlyph
            color: parent.foreground
        }
        Text {
            id: label
            anchors.fill: parent
            anchors.leftMargin: parent.labelInset
            visible: control.glyph.length === 0
            text: control.text
            textFormat: Text.PlainText
            color: parent.foreground
            font.pixelSize: control.font.pixelSize
            font.weight: control.font.weight
            font.underline: control.link
            horizontalAlignment: control.link ? Text.AlignLeft : Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            wrapMode: control.wrapLabel ? Text.Wrap : Text.NoWrap
            elide: control.wrapLabel ? Text.ElideNone : Text.ElideRight
        }
    }
    background: Rectangle {
        radius: Theme.radiusSmall
        color: !control.enabled ? Theme.disabled
            : control.danger ? (control.down ? Theme.errorPressed : control.hovered ? Theme.errorHover : Theme.error)
            : control.primary ? (control.down ? Theme.inkPressed : control.hovered ? Theme.inkHover : Theme.ink)
            : control.down ? Theme.pressed : control.selected ? Theme.goldPale
            : control.hovered ? Theme.hover : control.quiet || control.link ? "transparent" : Theme.white
        border.width: control.filled || ((control.quiet || control.link) && !control.selected) ? 0 : 1
        border.color: control.selected ? Theme.focus : Theme.controlEdge
        Behavior on color {
            enabled: Theme.animate(control.Window.window)
            ColorAnimation { duration: Theme.hoverDuration; easing.type: Easing.OutCubic }
        }
        Rectangle {
            anchors.fill: parent
            visible: control.keyboardFocus
            radius: parent.radius
            color: "transparent"
            border.width: 4
            border.color: Theme.focus
            Rectangle {
                anchors.fill: parent
                anchors.margins: 2
                radius: Theme.radiusSmall - 2
                color: "transparent"
                border.width: 2
                border.color: Theme.white
            }
        }
    }
    ToolTip {
        visible: (control.hovered || control.keyboardFocus) && control.accessibleLabel !== control.text
        text: control.accessibleLabel
        delay: 500
        width: Math.min(240, implicitWidth)
        padding: Theme.space8
        contentItem: Label {
            text: control.accessibleLabel
            color: Theme.lightText
            font.pixelSize: Theme.metaSize
            wrapMode: Text.Wrap
        }
        background: Rectangle { radius: Theme.radiusSmall; color: Theme.ink }
    }
}
