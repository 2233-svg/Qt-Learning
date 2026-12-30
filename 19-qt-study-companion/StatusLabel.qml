import QtQuick
import QtQuick.Controls

Label {
    id: status
    property string stateName: "neutral"
    leftPadding: Theme.space8 + Theme.iconSize + Theme.space4
    rightPadding: Theme.space8
    topPadding: Theme.space4
    bottomPadding: Theme.space4
    font.pixelSize: Theme.metaSize
    font.weight: Font.DemiBold
    color: stateName === "error" ? Theme.error : stateName === "busy" ? Theme.busy
        : stateName === "pending" ? Theme.pending : stateName === "done" ? Theme.success : Theme.ink
    Accessible.name: text
    background: Rectangle {
        radius: height / 2
        color: status.stateName === "pending" ? Theme.goldPale : status.stateName === "error" ? Theme.errorSurface
            : status.stateName === "busy" ? Theme.busySurface : status.stateName === "done" ? Theme.successSurface : Theme.paper
    }
    PaperIcon {
        x: Theme.space8
        anchors.verticalCenter: parent.verticalCenter
        name: status.stateName
        color: status.color
    }
}
