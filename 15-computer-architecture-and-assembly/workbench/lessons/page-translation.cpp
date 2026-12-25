// 学习目标：先检查页是否映射及权限，再合成物理地址。
// 动手实验：将 write 改成 true；再将 virtualAddress 改成 520。
// 运行前预测：物理页存在时，写操作一定被允许吗？
// 验收：默认虚拟地址 300 映射到物理 812；写只读页或访问未映射页被拒绝。

#include "lesson_trace.hpp"

#include <map>
int main(){
    struct Page{int frame;bool writable;};const std::map<int,Page> table{{1,{3,false}}};
    const int virtualAddress=300;const bool write=false;const int page=virtualAddress/256,offset=virtualAddress%256;
    const auto found=table.find(page);const bool valid=found!=table.end() && (!write||found->second.writable);
    lesson::step("页表检查",{{"页号",lesson::number(page)},{"偏移",lesson::number(offset)},
        {"允许",lesson::yes(valid)},{"物理地址",valid?lesson::number(found->second.frame*256+offset):"无"}});
}
