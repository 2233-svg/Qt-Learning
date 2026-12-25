// 学习目标：实际保存和恢复未提交的工作。
// 动手实验：将 restore 改成 false，比较最后工作区 diff。
// 运行前预测：stash 后工作区内容变了，编辑是否就丢失了？
// 验收：保存后工作区干净；pop 后恢复 edited 改动。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    repo.write("edited\n");repo.git({"stash","push","-m","unfinished"});
    lesson::step("收起编辑",{{"状态",repo.git({"status","--short"})},{"保存项",repo.git({"stash","list"})}});
    const bool restore=true;if(restore)repo.git({"stash","pop"});
    lesson::step("是否恢复",{{"工作区差异",repo.git({"diff","--","note.txt"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
