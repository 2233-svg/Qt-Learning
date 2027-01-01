pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    id: root
    objectName: "cppPracticePage"
    spacing: Theme.space8
    readonly property bool running: ide.url.toString().length > 0
    onRunningChanged: {
        if (running && editorLoader.source.toString().length === 0)
            editorLoader.setSource(Qt.resolvedUrl("PracticeEditor.qml"), {controller: ide})
    }

    PracticeIde { id: ide }

    PaperDialog {
        id: confirmEditor
        title: qsTr("允许练习台运行本机程序？")
        acceptLabel: qsTr("允许并打开")
        implicitHeight: 260
        returnFocus: openEditor
        contentItem: PaperNotice {
            text: qsTr("本次会话的终端、构建任务、调试器和扩展使用当前 Windows 帐户的权限，可访问该帐户能访问的文件与网络。桌宠会把编辑器进程树放入 Windows 作业对象，限制为最多 64 个活动进程、单进程 2 GB 与整组 6 GB 已提交内存，并在关闭或退出时终止整组进程；这不是文件或网络沙箱。请确认你信任练习目录中的代码、配置和已安装扩展。")
        }
        onAccepted: ide.start(true)
    }

    PaperDialog {
        id: closeEditor
        title: "关闭 C++ 编辑器？"
        acceptLabel: "关闭编辑器"
        implicitHeight: 215
        contentItem: PaperNotice { text: "请先保存编辑中的文件。关闭会结束本次终端、编译和调试会话。" }
        onAccepted: ide.stop()
    }

    Flow {
        Layout.fillWidth: true
        Layout.leftMargin: Theme.space12
        Layout.rightMargin: Theme.space12
        Layout.topMargin: Theme.space8
        spacing: Theme.space8
        visible: root.running
        PaperButton {
            compact: true
            text: "打开练习文件夹"
            onClicked: {
                if (!ide.openWorkspaceFolder())
                    folderNotice.text = "暂时无法打开练习文件夹。"
            }
        }
        PaperButton {
            compact: true
            quiet: true
            text: "关闭编辑器…"
            onClicked: closeEditor.open()
        }
    }
    PaperNotice {
        id: folderNotice
        Layout.fillWidth: true
        Layout.leftMargin: Theme.space12
        Layout.rightMargin: Theme.space12
        visible: root.running && text.length > 0
    }
    PaperNotice {
        Layout.fillWidth: true
        Layout.leftMargin: Theme.space12
        Layout.rightMargin: Theme.space12
        visible: root.running
        text: "保存 Ctrl+S · 编译 Ctrl+Shift+B · 运行「Tasks: Run Test Task」· 调试 F5"
    }
    Loader {
        id: editorLoader
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: root.running
        onStatusChanged: if (status === Loader.Error) ide.reportWebError()
    }
    PaperNotice {
        Layout.fillWidth: true
        Layout.leftMargin: Theme.space12
        Layout.rightMargin: Theme.space12
        visible: root.running && text.length > 0
        text: ide.status
        stateName: "error"
    }

    ColumnLayout {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.margins: Theme.space24
        spacing: Theme.space12
        visible: !root.running
        Label {
            text: "边写边验证 C++"
            color: Theme.ink
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
        }
        PaperNotice {
            Layout.fillWidth: true
            text: ide.supported
                ? "打开完整的代码工作台，在 main.cpp 里手写练习。已配好补全、CMake、编译运行和 GDB 调试。练习文件保存在本地资料目录。启动后可用作业对象限制进程数量与内存，并在关闭时结束编辑器进程树；进程仍具有当前 Windows 用户的文件与网络权限。"
                : "此构建未包含 C++ 工作台。该功能使用 Windows x64 运行包及 Qt WebEngine。"
        }
        PaperButton {
            id: openEditor
            objectName: "openCppPractice"
            primary: true
            enabled: ide.supported && !ide.starting
            text: ide.starting ? "正在启动…" : "打开 C++ 练习台"
            onClicked: confirmEditor.open()
        }
        PaperNotice {
            Layout.fillWidth: true
            visible: text.length > 0
            text: ide.status
            stateName: ide.starting ? "busy" : "error"
        }
        Item { Layout.fillHeight: true }
    }
}
