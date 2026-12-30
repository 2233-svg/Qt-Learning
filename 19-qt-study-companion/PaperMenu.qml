import QtQuick
import QtQuick.Controls

Menu {
    padding: Theme.space4
    background: Rectangle {
        implicitWidth: 196
        radius: Theme.radiusSmall
        color: Theme.white
        border.color: Theme.controlEdge
    }

    delegate: PaperMenuItem {}
}
