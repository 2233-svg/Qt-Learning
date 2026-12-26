#pragma once

#include <QMatrix4x4>
#include <QOpenGLBuffer>
#include <QOpenGLFunctions_3_3_Core>
#include <QOpenGLShaderProgram>
#include <QOpenGLVertexArrayObject>
#include <QOpenGLWidget>
#include <iostream>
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
