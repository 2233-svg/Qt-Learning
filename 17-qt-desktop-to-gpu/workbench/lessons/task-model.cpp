// 学习目标：调用原 TaskModel，观察 setData 与非法空标题。
// 动手实验：把 title 改为空字符串，比较 append 返回值。
// 运行前预测：模型拒绝输入以后 rowCount 应该增加吗？
// 验收：正常标题插入后有一行；空标题被拒绝。

#include "lesson_trace.hpp"

#include "task_model.hpp"
#include <QCoreApplication>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);TaskModel model;const QString title="GPU 练习";
    const bool accepted=model.append(title);
    lesson::step("插入结果",{{"接受",lesson::yes(accepted)},{"行数",lesson::number(model.rowCount())}});
    if(accepted){
        const bool changed=model.setData(model.index(0,0),"已修改",Qt::EditRole);
        lesson::step("编辑结果",{{"成功",lesson::yes(changed)},{"标题",model.data(model.index(0,0)).toString().toStdString()}});
    }
}
