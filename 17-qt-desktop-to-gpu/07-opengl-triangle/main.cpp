#include "course.hpp"
#include <QApplication>
#include <QImage>
#include <QMainWindow>
#include <QMatrix4x4>
#include <QOpenGLFunctions_3_3_Core>
#include <QOpenGLShaderProgram>
#include <QOpenGLVertexArrayObject>
#include <QOpenGLBuffer>
#include <QOpenGLWidget>
#include <QSlider>
#include <QSurfaceFormat>
#include <QTimer>
#include <QVBoxLayout>
#include <QLabel>
#include <memory>

class Triangle : public QOpenGLWidget, protected QOpenGLFunctions_3_3_Core {
public:
    using QOpenGLWidget::QOpenGLWidget;
    bool initialized = false, failed = false;
    unsigned frames = 0;
    float angle = 0;
    ~Triangle() override { cleanup(); }
protected:
    void initializeGL() override
    {
        if (!initializeOpenGLFunctions()) { failed = true; return; }
        std::cout << "OpenGL renderer: " << reinterpret_cast<const char*>(glGetString(GL_RENDERER)) << '\n';
        program_ = std::make_unique<QOpenGLShaderProgram>();
        const char* vertex = R"(#version 330 core
layout(location=0) in vec2 position;
layout(location=1) in vec3 color;
uniform mat4 transform;
out vec3 vColor;
void main(){ gl_Position=transform*vec4(position,0,1); vColor=color; }
)";
        const char* fragment = R"(#version 330 core
in vec3 vColor;
out vec4 outColor;
void main(){ outColor=vec4(vColor,1); }
)";
        if (!program_->addShaderFromSourceCode(QOpenGLShader::Vertex, vertex)
            || !program_->addShaderFromSourceCode(QOpenGLShader::Fragment, fragment) || !program_->link()) {
            std::cerr << program_->log().toStdString() << '\n'; failed = true; return;
        }
        const float vertices[]{0, .65f, 1, .25f, .2f, -.65f, -.55f, .2f, 1, .4f, .65f, -.55f, .25f, .4f, 1};
        vao_.create(); vao_.bind(); buffer_.create(); buffer_.bind(); buffer_.allocate(vertices, sizeof(vertices));
        program_->bind();
        program_->enableAttributeArray(0); program_->setAttributeBuffer(0, GL_FLOAT, 0, 2, 5 * sizeof(float));
        program_->enableAttributeArray(1); program_->setAttributeBuffer(1, GL_FLOAT, 2 * sizeof(float), 3, 5 * sizeof(float));
        buffer_.release(); vao_.release(); program_->release(); initialized = true;
        connect(context(), &QOpenGLContext::aboutToBeDestroyed, this, [this] { cleanup(); }, Qt::DirectConnection);
    }
    void paintGL() override
    {
        if (!initialized || failed) return;
        glClearColor(.055f, .075f, .12f, 1); glClear(GL_COLOR_BUFFER_BIT);
        program_->bind(); QMatrix4x4 transform;
        const float aspect = height() > 0 ? float(width()) / height() : 1;
        transform.scale(1 / aspect, 1, 1); transform.rotate(angle, 0, 0, 1);
        program_->setUniformValue("transform", transform); vao_.bind(); glDrawArrays(GL_TRIANGLES, 0, 3);
        vao_.release(); program_->release(); ++frames;
    }
private:
    void cleanup()
    {
        if (!context() || !initialized) return;
        makeCurrent(); buffer_.destroy(); vao_.destroy(); program_.reset(); initialized = false; doneCurrent();
    }
    std::unique_ptr<QOpenGLShaderProgram> program_;
    QOpenGLVertexArrayObject vao_;
    QOpenGLBuffer buffer_{QOpenGLBuffer::VertexBuffer};
};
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
