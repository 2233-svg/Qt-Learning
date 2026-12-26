#include "project_qt.hpp"
#include "triangle_window.hpp"

#include <QGuiApplication>

int main(int argc, char** argv)
{
    QGuiApplication app(argc, argv);
    QVulkanInstance instance;
    instance.setApiVersion(QVersionNumber(1, 1));
    if (!instance.create()) {
        std::cerr << "Vulkan instance unavailable, code=" << instance.errorCode() << '\n';
        return 1;
    }
    TriangleWindow window;
    window.setVulkanInstance(&instance);
    window.setSampleCount(1);
    window.setTitle("Vulkan 课堂预览");
    window.resize(610, 400);
    window.show();

    if (!lesson::waitUntil([&] { return window.failed || window.frames > 0; }, 4500)
        || window.failed || !window.isValid() || !window.supportsGrab()) {
        std::cerr << "The current Vulkan device cannot provide a framebuffer for this lesson.\n";
        return 1;
    }
    const auto image = window.grab();
    if (image.isNull())
        return 1;
    const auto device = QString::fromUtf8(window.physicalDeviceProperties()->deviceName);
    lesson::renderedImage("实际 Vulkan 输出 · 当前着色器", image, "Vulkan · 原项目图形管线",
                          {QJsonArray{"device", device}, QJsonArray{"frames", int(window.frames)}});
}
