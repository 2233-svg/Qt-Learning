pragma ComponentBehavior: Bound
import QtQuick
import QtWebEngine

WebEngineView {
    id: view
    objectName: "cppPracticeEditor"
    required property PracticeIde controller
    settings.localContentCanAccessFileUrls: false
    url: controller.url.toString().length ? controller.url : "about:blank"
    focus: true

    onNavigationRequested: request => {
        if (request.isMainFrame && request.url.toString() !== "about:blank" && !controller.allowsNavigation(request.url)) {
            request.action = WebEngineNavigationRequest.IgnoreRequest
            if (request.navigationType === WebEngineNavigationRequest.LinkClickedNavigation
                    && /^https?:\/\//.test(request.url.toString()))
                Qt.openUrlExternally(request.url)
        }
    }
    onLoadingChanged: request => {
        if (request.status === WebEngineView.LoadSucceededStatus) {
            const script = controller.loginScript(request.url)
            if (script.length)
                runJavaScript(script)
        } else if (request.status === WebEngineView.LoadFailedStatus && controller.allowsNavigation(request.url)) {
            controller.reportWebError()
        }
    }
    onRenderProcessTerminated: controller.reportWebError()
}
