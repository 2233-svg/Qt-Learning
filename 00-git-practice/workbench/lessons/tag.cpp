// 学习目标：创建附注标签后再提交，比较两者所指内容。
// 动手实验：把 tagFirst 改成 false，观察标签指向哪版内容。
// 运行前预测：标签会像当前分支那样随 commit 前进吗？
// 验收：默认标签内容 base，HEAD 内容 next；推迟打标签后两者都是 next。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const bool tagFirst=true;if(tagFirst)repo.git({"tag","-a","v1","-m","first release"});
    repo.write("next\n");repo.git({"commit","-qam","next"});
    if(!tagFirst)repo.git({"tag","-a","v1","-m","later release"});
    lesson::step("固定版本与活动分支",{{"标签内容",repo.git({"show","v1:note.txt"})},
        {"HEAD 内容",repo.git({"show","HEAD:note.txt"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
