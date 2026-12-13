# 第 15 课：QML 前端复用同一应用服务

本课增加可选 Qt Quick 前端，对照 Widgets 自绘版。C++ 继续拥有领域规则与应用用例；QML 负责布局、动效和声明式状态。为了让实验可以独立运行，下面的 bridge 使用固定离线回复；将来可把 bridge 内部换成第 08 课的 use case，而 QML API 不变。

## 1. C++ bridge

`labs/quick/study_bridge.h`：

```cpp
#pragma once

#include <QObject>
#include <QString>

class StudyBridge final : public QObject
{
    Q_OBJECT

public:
    explicit StudyBridge(QObject* parent = nullptr);
    Q_INVOKABLE void sendMessage(const QString& text);

signals:
    void replyReady(const QString& reply);
    void inputRejected(const QString& reason);
};
```

`study_bridge.cpp`：

```cpp
#include "study_bridge.h"

StudyBridge::StudyBridge(QObject* parent) : QObject(parent)
{
}

auto StudyBridge::sendMessage(const QString& text) -> void
{
    if (text.trimmed().isEmpty())
    {
        emit inputRejected(tr("请输入内容后再发送。"));
        return;
    }
    emit replyReady(tr("已收到：%1\n这是离线 QML 实验，没有连接模型服务。").arg(text.trimmed()));
}
```

## 2. QML 页面

`labs/quick/Main.qml`：

```qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 1180
    height: 760
    minimumWidth: 900
    minimumHeight: 600
    visible: true
    title: qsTr("Qt Learning Studio · Quick Lab")
    color: "#0D0F12"

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.preferredWidth: 220
            Layout.fillHeight: true
            color: "#14171B"
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                Text { text: "Qt Learning"; color: "#F0F2F4"; font.pixelSize: 18; font.bold: true }
                Button { text: "＋  新建学习对话"; Layout.fillWidth: true }
                Item { Layout.fillHeight: true }
                Text { text: "QML 实验前端"; color: "#737C86" }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 24
            spacing: 16

            RowLayout {
                Layout.fillWidth: true
                Text { text: "学习对话"; color: "#F0F2F4"; font.pixelSize: 18; font.bold: true }
                Item { Layout.fillWidth: true }
                Text { text: "本地练习模式"; color: "#A3ABB4" }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 16
                color: "#14171B"
                border.color: "#2A3037"
                Flickable {
                    anchors.fill: parent
                    anchors.margins: 18
                    contentHeight: transcript.implicitHeight
                    clip: true
                    Column {
                        id: transcript
                        width: parent.width
                        spacing: 14
                        Text {
                            width: parent.width
                            text: "从一个空窗口开始，逐步学习布局、绘制、会话、网络和存储。"
                            color: "#E3E7EA"
                            wrapMode: Text.Wrap
                        }
                        Text {
                            id: reply
                            width: parent.width
                            text: "QML 的布局和状态由声明式对象表达。"
                            color: "#A3ABB4"
                            wrapMode: Text.Wrap
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                TextArea {
                    id: editor
                    Layout.fillWidth: true
                    placeholderText: "写下你要学习的问题……"
                    color: "#F0F2F4"
                    background: Rectangle { color: "#171B20"; radius: 12; border.color: "#303740" }
                    Keys.onPressed: event => {
                        if ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_Return) {
                            studyBridge.sendMessage(editor.text)
                            editor.clear()
                            event.accepted = true
                        }
                    }
                }
                Button {
                    text: "发送"
                    onClicked: {
                        studyBridge.sendMessage(editor.text)
                        editor.clear()
                    }
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: 300
            Layout.fillHeight: true
            color: "#14171B"
            Text { anchors.centerIn: parent; text: "资料面板\n复用同一目录服务"; color: "#A3ABB4"; horizontalAlignment: Text.AlignHCenter }
        }
    }

    Connections {
        target: studyBridge
        function onReplyReady(value) { reply.text = value }
        function onInputRejected(reason) { reply.text = reason }
    }
}
```

## 3. QML app main

`labs/quick/main.cpp`：

```cpp
#include "study_bridge.h"

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

auto main(int argc, char* argv[]) -> int
{
    QGuiApplication app{argc, argv};
    QQmlApplicationEngine engine;
    StudyBridge bridge;
    engine.rootContext()->setContextProperty(QStringLiteral("studyBridge"), &bridge);
    engine.loadFromModule("StudioQuickLab", "Main");
    if (engine.rootObjects().isEmpty())
    {
        return 1;
    }
    return app.exec();
}
```

`studyBridge` 由 C++ main 注入为 context property。保持注入点唯一，避免 QML 页面自己创建另一份业务服务。

## 4. CMake target 与边界

在第 16 课启用可选 `qt_add_qml_module()` target。Quick 模块缺失时 Widgets 主程序仍能构建。QML 不直接访问 SQL、QNetworkReply 或 API key；bridge 只暴露窄的命令和状态。

## 验收

- 同一用户动作在 Widgets 与 QML 两种前端都有清晰输入/输出。
- Widgets build 不依赖 Qt Quick。
- `TextArea` 键盘、焦点和中文输入正常。
- 说明 QML 绑定失效、C++ signal 和 `QAbstractListModel` role 的关系。
