#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QFormLayout>
#include <QLineEdit>
#include <QPushButton>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QWidget form;
    form.setObjectName("profileForm");
    form.setWindowTitle("个人资料");

    auto* layout = new QFormLayout(&form);
    layout->setObjectName("profileLayout");
    layout->setContentsMargins(16, 16, 16, 16);
    layout->setSpacing(12);
    auto* name = new QLineEdit(&form);
    name->setObjectName("nameEdit");
    name->setPlaceholderText("输入名称");
    auto* save = new QPushButton("保存", &form);
    save->setObjectName("saveButton");
    layout->addRow("名称", name);
    layout->addRow(save);

    form.resize(320, 150);
    lesson::widget("宽度 320：检查表单边距和输入框宽度", form);
    form.resize(460, 150);
    lesson::widget("宽度 460：比较布局接管的控件几何", form);
}
