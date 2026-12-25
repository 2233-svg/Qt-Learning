// 学习目标：区分已跟踪内容和新文件的忽略行为。
// 动手实验：把规则 note.txt 改成 other.txt，对照两份状态。
// 运行前预测：已提交过的文件写进 gitignore 后会停止跟踪吗？
// 验收：note.txt 仍显示修改，other.txt 默认未跟踪。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    repo.writeFile(".gitignore","note.txt\n");repo.write("edited\n");repo.writeFile("other.txt","new\n");
    lesson::step("忽略与跟踪",{{"状态",repo.git({"status","--short"})},
        {"已跟踪",repo.git({"ls-files"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
