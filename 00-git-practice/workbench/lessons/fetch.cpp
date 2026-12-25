// 学习目标：在临时目录创建本地裸仓库，分别观察远端引用和 HEAD。
// 动手实验：将 integrate 改成 true，比较本地 HEAD 与 upstream/main。
// 运行前预测：fetch 完成是否意味着本地分支已经前进？
// 验收：默认 upstream/main 是 remote update，本地 HEAD 仍是 base；合并后两者一致。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const auto remote=repo.path("remote.git");repo.git({"init","--bare","--quiet",remote});
    repo.git({"remote","add","upstream",remote});repo.git({"push","upstream","HEAD:main"});
    repo.write("remote update\n");repo.git({"commit","-qam","remote update"});
    repo.git({"push","upstream","HEAD:main"});repo.git({"reset","--hard","HEAD^"});
    repo.git({"fetch","upstream"});const bool integrate=false;
    if(integrate)repo.git({"merge","--ff-only","upstream/main"});
    lesson::step("本地引用与远端跟踪引用",{{"HEAD",repo.git({"log","-1","--format=%s","HEAD"})},
        {"upstream/main",repo.git({"log","-1","--format=%s","upstream/main"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
