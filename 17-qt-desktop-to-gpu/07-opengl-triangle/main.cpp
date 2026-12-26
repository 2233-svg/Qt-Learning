#include "course.hpp"
#include "triangle_widget.hpp"

#include <QApplication>
#include <QImage>
#include <QLabel>
#include <QMainWindow>
#include <QSlider>
#include <QSurfaceFormat>
#include <QTimer>
#include <QVBoxLayout>

int main(int argc, char** argv)
{
    console_utf8::configure(); QSurfaceFormat format;
    format.setVersion(3, 3); format.setProfile(QSurfaceFormat::CoreProfile); QSurfaceFormat::setDefaultFormat(format);
    QApplication app(argc, argv); const auto args = app.arguments();
    QMainWindow window; window.setWindowTitle(QStringLiteral("07 · OpenGL 顶点、着色器与变换")); window.resize(860, 620);
    auto* panel = new QWidget; auto* layout = new QVBoxLayout(panel);
    layout->addWidget(new QLabel(QStringLiteral("OpenGL 3.3 · VBO / VAO / GLSL · 拖动滑块旋转三角形")));
    auto* triangle = new Triangle; layout->addWidget(triangle, 1);
    auto* slider = new QSlider(Qt::Horizontal); slider->setRange(-180, 180); layout->addWidget(slider);
    QObject::connect(slider, &QSlider::valueChanged, triangle, [triangle](int angle) { triangle->angle = float(angle); triangle->update(); });
    window.setCentralWidget(panel); window.show();
    const auto snapshot = args.indexOf("--snapshot");
    if (args.contains("--smoke") || snapshot >= 0) {
        auto* check = new QTimer(&window); check->setInterval(50); int attempts = 0;
        QObject::connect(check, &QTimer::timeout, &window, [&, attempts]() mutable {
            ++attempts;
            if (triangle->failed) { check->stop(); std::cerr << "FAIL: shader/context initialization\n"; app.exit(1); return; }
            if (triangle->frames == 0) {
                if (attempts >= 100) { check->stop(); std::cout << "SKIP: OpenGL context unavailable\n"; app.exit(77); }
                return;
            }
            check->stop(); const auto image = triangle->grabFramebuffer();
            if (image.isNull()) { std::cerr << "FAIL: empty framebuffer\n"; app.exit(1); return; }
            const auto color = image.pixelColor(image.width() / 2, image.height() / 2);
            bool ok = !image.isNull() && color.red() + color.green() + color.blue() > 100;
            if (snapshot >= 0 && snapshot + 1 < args.size()) ok = image.save(args[snapshot + 1]) && ok;
            std::cout << "GPU frames=" << triangle->frames << " center=" << color.red() << ',' << color.green() << ',' << color.blue()
                      << (ok ? " PASS\n" : " FAIL\n"); app.exit(ok ? 0 : 1);
        }); check->start();
    }
    return app.exec();
}
