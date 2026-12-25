// 学习目标：实际形成分叉并 rebase；比较提交父节点。
// 动手实验：将 replay 改成 false，比较 HEAD 的父提交主题。
// 运行前预测：rebase 会让原来的提交对象保持相同父节点吗？
// 验收：默认 feature 提交父节点变成 primary update；跳过则仍是 base。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const auto primary=QString::fromStdString(repo.git({"branch","--show-current"}));
    repo.git({"switch","-qc","feature"});repo.writeFile("feature.txt","feature\n");
    repo.git({"add","feature.txt"});repo.git({"commit","-qm","feature"});
    repo.git({"switch","-q",primary});repo.write("primary\n");repo.git({"commit","-qam","primary update"});
    repo.git({"switch","-q","feature"});const bool replay=true;
    if(replay)repo.git({"rebase",primary});
    lesson::step("检查新父节点",{{"父提交",repo.git({"log","-1","--format=%s","HEAD^"})},
        {"当前历史",repo.git({"log","--format=%s"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
