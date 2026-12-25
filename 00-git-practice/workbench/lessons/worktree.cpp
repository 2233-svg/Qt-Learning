// 学习目标：在临时仓库创建第二个工作树，并检查它们的状态隔离。
// 动手实验：将 editSecond 改成 false，比较第二个工作树状态。
// 运行前预测：另一个工作树里的编辑会出现在当前工作区 diff 吗？
// 验收：默认主工作树干净，第二个工作树 note.txt 被修改。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const auto second=repo.path("second");repo.git({"worktree","add","-b","parallel",second});
    const bool editSecond=true;if(editSecond)repo.writeFile("second/note.txt","parallel edit\n");
    lesson::step("两个工作区",{{"主工作区 note",repo.git({"status","--short","--","note.txt"})},
        {"第二工作区",repo.git({"-C",second,"status","--short"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
