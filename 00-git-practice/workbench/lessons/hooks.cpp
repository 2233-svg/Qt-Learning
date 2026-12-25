// 学习目标：在临时仓库安装最小 pre-commit，检查它如何阻止提交。
// 动手实验：将 reject 改成 false，比较提交是否生成。
// 运行前预测：检查脚本打印了失败但返回 0 能阻止提交吗？
// 验收：默认 Hook 返回 1，HEAD 保持 base；返回 0 时提交成功。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const bool reject=true;
    repo.writeFile(".git/hooks/pre-commit",reject?"#!/bin/sh\nexit 1\n":"#!/bin/sh\nexit 0\n");
#ifndef Q_OS_WIN
    QFile::setPermissions(repo.path(".git/hooks/pre-commit"),QFile::ReadOwner|QFile::WriteOwner|QFile::ExeOwner);
#endif
    repo.write("checked\n");bool committed=false;
    try{repo.git({"commit","-qam","checked"});committed=true;}catch(const std::runtime_error&){if(!reject)throw;}
    lesson::step("提交检查",{{"生成新提交",lesson::yes(committed)},
        {"HEAD",repo.git({"log","-1","--format=%s"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
