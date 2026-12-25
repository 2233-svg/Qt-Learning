// 学习目标：通过请求 ID 关联响应，而不是依赖返回次序。
// 动手实验：把响应 ID 2 改成 99，观察未知响应的分支。
// 运行前预测：第二个请求先返回，应该更新第一个请求吗？
// 验收：默认先匹配请求 2，再匹配请求 1；未知 ID 不插入新请求。

#include "lesson_trace.hpp"

#include <map>
int main(){
    std::map<int,std::string> pending{{1,"读取列表"},{2,"保存设置"}};
    for(int response:{2,1}){
        const auto found=pending.find(response);
        if(found==pending.end()){lesson::step("忽略未知响应",{{"ID",lesson::number(response)}});continue;}
        lesson::step("找到原请求",{{"ID",lesson::number(response)},{"操作",found->second}});
        pending.erase(found);
    }
    lesson::step("仍待响应",{{"数量",lesson::number(pending.size())}});
}
