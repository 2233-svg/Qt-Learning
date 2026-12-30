import QtQuick
import QtQuick.Controls

TabBar {
    spacing: Theme.space4
    leftPadding: Theme.space8
    rightPadding: leftPadding
    background: Rectangle {
        color: Theme.white
        Rectangle { anchors.bottom: parent.bottom; width: parent.width; height: 1; color: Theme.edge }
    }
}
