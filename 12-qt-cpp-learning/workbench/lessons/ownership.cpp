// 学习目标：通过 QPointer 验证 QObject 父子所有权。
// 动手实验：将 attach 改成 false，观察 parent.reset 后 child 是否存在。
// 运行前预测：对象有父对象后，需要再由谁 delete？
// 验收：默认父对象销毁时 child 自动销毁；无父时需主动释放。

#include "lesson_trace.hpp"

#include <QObject>
#include <QPointer>
#include <memory>
int main(){
    auto parent=std::make_unique<QObject>();const bool attach=true;
    QPointer<QObject> child=new QObject(attach?parent.get():nullptr);
    lesson::step("创建后",{{"子对象有效",lesson::yes(!child.isNull())}});
    parent.reset();
    lesson::step("父对象销毁后",{{"子对象有效",lesson::yes(!child.isNull())}});
    if(child)delete child.data();
}
