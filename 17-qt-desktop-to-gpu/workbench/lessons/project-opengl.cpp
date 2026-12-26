#include "project_qt.hpp"
#include "triangle_widget.hpp"

#include <QApplication>
#include <QSurfaceFormat>

int main(int argc, char** argv)
{
    QSurfaceFormat format;
    format.setVersion(3, 3);
    format.setProfile(QSurfaceFormat::CoreProfile);
    QSurfaceFormat::setDefaultFormat(format);
    QApplication app(argc, argv);
    Triangle triangle;
    triangle.setWindowTitle("OpenGL 预览");
    triangle.resize(620, 390);
    triangle.show();
    if (!lesson::waitUntil([&] { return triangle.frames > 0 || triangle.failed; }) || triangle.failed) {
        std::cerr << "OpenGL context or shader initialization failed. Check the driver and shader log.\n";
        return 1;
    }
    const auto before = triangle.grabFramebuffer();
    const bool transform = app.arguments().contains("--transform");
    const auto& renderer = QStringLiteral("OpenGL 3.3 · 原项目帧缓冲");
    lesson::renderedImage(transform ? "变换前的三角形" : "实际 OpenGL 输出", before, renderer,
                          {QJsonArray{"rotation", "0°"}, QJsonArray{"drawCalls", int(triangle.frames)}});
    if (before.isNull())
        return 1;
    if (transform) {
        const float angle = 45.0f;
        triangle.angle = angle;
        const auto after = triangle.grabFramebuffer();
        lesson::renderedImage("旋转后实际渲染的几何图形", after, renderer,
                              {QJsonArray{"rotation", QString::number(angle) + "°"},
                               QJsonArray{"drawCalls", int(triangle.frames)}});
        if (after.isNull() || before == after)
            return 1;
    }
}
