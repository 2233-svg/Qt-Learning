import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 520
    height: 320
    visible: true
    title: qsTr("Qt Quick · QML 界面与 C++ 逻辑分层")

    Column {
        anchors.centerIn: parent
        spacing: 16
        Label { text: qsTr("这是 Qt Quick 入门练习") }
        Button {
            text: qsTr("点击次数：%1").arg(counter)
            property int counter: 0
            onClicked: counter += 1
        }
    }
}
