// 学习目标：用标准有序集合的行为作为之后红黑树的验证基准。
// 动手实验：把第二个 8 改成 6，再观察 size 和有序序列。
// 运行前预测：重复值是否应该再占一个节点？
// 验收：默认只有 3 个键，遍历顺序 3、8、10；原课再解释平衡维护。

#include "lesson_trace.hpp"

#include <set>
int main(){
    std::set<int> keys;
    for(int key:{8,3,10,8}){
        const bool inserted=keys.insert(key).second;
        lesson::step("插入",{{"key",lesson::number(key)},{"新增",lesson::yes(inserted)},{"size",lesson::number(keys.size())}});
    }
    for(int key:keys)lesson::step("按键遍历",{{"key",lesson::number(key)}});
}
