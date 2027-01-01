pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    required property StudyCompanion companion
    contentWidth: availableWidth
    clip: true
    ScrollBar.vertical: PaperScrollBar {}

    ColumnLayout {
        x: 16
        y: 12
        width: Math.max(0, root.availableWidth - 32)
        spacing: Theme.space12

        Label {
            Layout.fillWidth: true
            text: qsTr("可选的本机网页访问")
            font.pixelSize: Theme.titleSize
            font.weight: Font.DemiBold
            color: Theme.ink
            Accessible.role: Accessible.Heading
        }
        Label {
            Layout.fillWidth: true
            text: qsTr("这个入口让手机或另一台设备上的浏览器查看今日计划、到期复习进度并添加学习计划。服务只监听 127.0.0.1，默认关闭；它本身不提供 TLS，也没有开放局域网端口。远程使用必须经由你自行配置的加密隧道，例如 SSH 端口转发或可信的私有组网。")
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: notice.implicitHeight + 24
            radius: Theme.radiusCard
            color: Theme.paper
            border.color: Theme.edge
            Label {
                id: notice
                anchors.fill: parent
                anchors.margins: 12
                text: qsTr("访问需要一次性的高随机入口地址来换取仅保存在浏览器内存期间的 HttpOnly 会话 Cookie。错误尝试会限流，会话 30 分钟后失效，关闭服务后立即失效。页面只提供计划与待办操作，不显示 API Key、聊天原文或本地资料。")
                wrapMode: Text.Wrap
                color: Theme.ink
                font.pixelSize: Theme.metaSize
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space8
            PaperButton {
                objectName: "toggleRemoteAccessButton"
                text: root.companion.remoteAccessEnabled ? qsTr("关闭本机访问") : qsTr("启用本机访问")
                primary: !root.companion.remoteAccessEnabled
                onClicked: root.companion.setRemoteAccessEnabled(!root.companion.remoteAccessEnabled)
            }
            PaperButton {
                objectName: "copyRemoteAccessButton"
                text: qsTr("复制访问地址")
                enabled: root.companion.remoteAccessEnabled
                onClicked: root.companion.copyRemoteAccessUrl()
            }
        }
        Label {
            Layout.fillWidth: true
            objectName: "remoteAccessAddress"
            visible: root.companion.remoteAccessEnabled
            text: root.companion.remoteAccessUrl
            wrapMode: Text.WrapAnywhere
            color: Theme.ink
            font.family: "Consolas"
            font.pixelSize: Theme.metaSize
            Accessible.name: qsTr("本机回环访问地址，包含临时凭据")
        }
        Label {
            Layout.fillWidth: true
            objectName: "remoteAccessStatus"
            visible: text.length > 0
            text: root.companion.remoteAccessStatus
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Label {
            Layout.fillWidth: true
            text: qsTr("安全边界：只绑定本机回环地址，不创建系统防火墙规则，只接受固定路由、限长 JSON 请求、同源与自定义请求头校验。请使用你信任且会验证服务器身份的加密隧道；不要把该 HTTP 端口直接暴露给公网或不可信局域网。")
            wrapMode: Text.Wrap
            color: Theme.muted
            font.pixelSize: Theme.metaSize
        }
        Item { Layout.preferredHeight: 12 }
    }
}
