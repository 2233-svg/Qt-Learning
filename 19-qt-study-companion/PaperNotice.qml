import QtQuick
import QtQuick.Controls

Label {
    id: notice
    property string stateName: "neutral"
    property bool inset: true
    readonly property string iconName: stateName === "neutral" ? "" : stateName
    color: stateName === "error" ? Theme.error : stateName === "done" ? Theme.success
        : stateName === "pending" ? Theme.pending : stateName === "busy" ? Theme.busy : Theme.muted
    font.pixelSize: Theme.metaSize
    lineHeightMode: Text.FixedHeight
    lineHeight: 18
    textFormat: Text.PlainText
    wrapMode: Text.Wrap
    leftPadding: inset ? (iconName.length ? Theme.space8 + Theme.iconSize + Theme.space4 : Theme.space8) : 0
    rightPadding: inset ? Theme.space8 : 0
    topPadding: inset ? Theme.space4 : 0
    bottomPadding: topPadding
    background: Rectangle {
        visible: notice.inset
        radius: Theme.radiusSmall
        color: notice.stateName === "error" ? Theme.errorSurface : notice.stateName === "done" ? Theme.successSurface
            : notice.stateName === "pending" ? Theme.goldPale : notice.stateName === "busy" ? Theme.busySurface : Theme.paper
    }
    PaperIcon {
        visible: notice.inset && notice.iconName.length > 0
        x: Theme.space8
        y: Theme.space4 + 1
        name: notice.iconName
        color: notice.color
    }
}
