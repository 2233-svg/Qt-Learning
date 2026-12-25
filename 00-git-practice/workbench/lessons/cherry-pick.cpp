// 学习目标：从另一分支选择一个提交应用到当前分支。
// 动手实验：将 pick 改成 false，比较当前提交内容。
// 运行前预测：cherry-pick 会同时引入来源分支的所有后续提交吗？
// 验收：默认 note.txt 为 feature；跳过则仍是 base。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const auto primary=QString::fromStdString(repo.git({"branch","--show-current"}));
    repo.git({"switch","-qc","feature"});repo.write("feature\n");repo.git({"commit","-qam","feature change"});
    const auto chosen=QString::fromStdString(repo.git({"rev-parse","HEAD"}));
    repo.git({"switch","-q",primary});const bool pick=true;
    if(pick)repo.git({"cherry-pick",chosen});
    lesson::step("应用选中的改动",{{"HEAD 内容",repo.git({"show","HEAD:note.txt"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
