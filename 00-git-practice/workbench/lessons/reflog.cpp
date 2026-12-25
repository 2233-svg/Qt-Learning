// 学习目标：仅在临时仓库移动分支，并恢复记录下的提交。
// 动手实验：将 recover 改成 false，比较 HEAD 内容。
// 运行前预测：reset 后 log 看不到的提交，reflog 是否还能记录它？
// 验收：默认先回到 base，再通过 HEAD@{1} 找回 saved。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    repo.write("saved\n");repo.git({"commit","-qam","saved"});repo.git({"reset","--hard","HEAD^"});
    const auto previous=QString::fromStdString(repo.git({"rev-parse","HEAD@{1}"}));
    lesson::step("移动分支以后",{{"HEAD 内容",repo.git({"show","HEAD:note.txt"})}});
    const bool recover=true;if(recover)repo.git({"reset","--hard",previous});
    lesson::step("恢复引用以后",{{"HEAD 内容",repo.git({"show","HEAD:note.txt"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
