import QtQuick
import QtQuick.Controls

Label {
    id: status
    property string stateName: "neutral"
    leftPadding: 8
    rightPadding: 8
    topPadding: 3
    bottomPadding: 3
    font.pixelSize: 12
    font.weight: Font.DemiBold
    color: stateName === "error" ? Theme.error : stateName === "busy" ? Theme.busy
        : stateName === "pending" ? Theme.pending : stateName === "done" ? Theme.success : Theme.ink
    Accessible.name: text
    background: Rectangle {
        radius: 6
        color: status.stateName === "pending" ? Theme.goldPale : Theme.paper
    }
}
