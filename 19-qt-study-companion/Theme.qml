pragma Singleton
import QtQuick

QtObject {
    readonly property color ink: "#242E45"
    readonly property color muted: "#626978"
    readonly property color paper: "#F6F3EA"
    readonly property color white: "#FFFDFA"
    readonly property color edge: "#DED8CB"
    readonly property color gold: "#F1C777"
    readonly property color goldPale: "#F9ECD1"
    readonly property color error: "#A34342"
    readonly property color sidebar: "#F1EEE6"
    readonly property color focus: "#79541F"
    readonly property color controlEdge: "#8C8374"
    readonly property color busy: "#4B4273"
    readonly property color pending: "#75521F"
    readonly property color success: "#365844"
    readonly property color weak: "#6D685F"
    readonly property color hover: "#F5F0E5"
    readonly property color pressed: "#EAE4D6"
    readonly property color disabled: "#EDE9E0"
    readonly property color inkHover: "#35435F"
    readonly property color inkPressed: "#192131"
    readonly property color lightText: "#FFF8E5"
    readonly property color errorHover: "#923836"
    readonly property color errorPressed: "#7B302E"
    readonly property color errorSurface: "#F9ECEA"
    readonly property color successSurface: "#E7F0E8"
    readonly property color busySurface: "#EEEAF7"
    readonly property color overlay: "#3D242E45"

    readonly property int space4: 4
    readonly property int space8: 8
    readonly property int space12: 12
    readonly property int space16: 16
    readonly property int space24: 24
    readonly property int radiusSmall: 8
    readonly property int radiusCard: 12
    readonly property int radiusPanel: 16
    readonly property int radiusBubble: 12
    readonly property int buttonHeight: 36
    readonly property int compactHeight: 30
    readonly property int fieldHeight: 38
    readonly property int titleSize: 20
    readonly property int sectionSize: 16
    readonly property int bodySize: 14
    readonly property int metaSize: 12
    readonly property int iconSize: 16
    readonly property int hoverDuration: 120
    readonly property int selectionDuration: 140
    readonly property int progressDuration: 180

    function animate(window) {
        return !!window && "reducedMotion" in window && !window.reducedMotion
    }
}
