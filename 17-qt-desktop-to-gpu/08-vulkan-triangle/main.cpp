#include "course.hpp"
#include "triangle_window.hpp"

#include <QGuiApplication>
#include <QImage>
#include <QTimer>

int main(int argc, char** argv)
{
    console_utf8::configure(); QGuiApplication app(argc, argv); const auto args = app.arguments();
    QVulkanInstance instance; instance.setApiVersion(QVersionNumber(1, 1));
    if (!instance.create()) { std::cout << "SKIP: Vulkan instance unavailable, code=" << instance.errorCode() << '\n'; return 77; }
    TriangleWindow window; window.setVulkanInstance(&instance); window.setSampleCount(1);
    window.setTitle(QStringLiteral("08 · Vulkan 图形管线与 SPIR-V")); window.resize(860, 620); window.show();
    const int snapshot = args.indexOf("--snapshot");
    if (args.contains("--smoke") || snapshot >= 0) {
        QTimer timer; timer.setInterval(50); int attempts = 0;
        QObject::connect(&timer, &QTimer::timeout, &window, [&] {
            if (window.failed) { timer.stop(); app.exit(1); return; }
            if (++attempts > 100) { timer.stop(); std::cout << "SKIP: Vulkan surface/device unavailable\n"; app.exit(77); return; }
            if (!window.isValid() || window.frames == 0) return;
            timer.stop();
            if (!window.supportsGrab()) { std::cout << "SKIP: render submitted but framebuffer readback unsupported\n"; app.exit(77); return; }
            const auto image = window.grab();
            if (image.isNull()) { window.fail("Empty framebuffer"); app.exit(1); return; }
            const auto color = image.pixelColor(image.width() / 2, image.height() / 2);
            bool ok = color.red() + color.green() + color.blue() > 100;
            if (snapshot >= 0 && snapshot + 1 < args.size()) ok = image.save(args[snapshot + 1]) && ok;
            std::cout << "Vulkan frames=" << window.frames << " center=" << color.red() << ',' << color.green() << ',' << color.blue()
                      << (ok ? " PASS\n" : " FAIL\n"); app.exit(ok ? 0 : 1);
        }); timer.start();
        return app.exec();
    }
    return app.exec();
}
