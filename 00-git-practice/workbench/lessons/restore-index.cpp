// 学习目标：只恢复 index，保留尚未提交的编辑。
// 动手实验：将 unstage 改成 false，比较暂存内容与工作区差异。
// 运行前预测：把暂存区还原成 HEAD，工作区会一起丢失吗？
// 验收：默认撤销暂存但保留工作区修改。

#include "lesson_trace.hpp"
#include "git_sandbox.hpp"

int main()
try {
    GitSandbox repo;
    repo.write("base\n");
    repo.git({"add", "note.txt"});
    repo.git({"commit", "-qm", "base"});
    repo.write("keep this edit\n");
    repo.git({"add", "note.txt"});
    lesson::step("变更已暂存", {{"状态", repo.git({"status", "--short"})}});

    const bool unstage = true;
    if (unstage)
        repo.git({"restore", "--staged", "--", "note.txt"});
    lesson::step("重新查看状态和暂存内容", {{"状态", repo.git({"status", "--short"})},
        {"暂存内容", repo.git({"show", ":note.txt"})}, {"工作区差异", repo.git({"diff", "--", "note.txt"})}});
} catch (const std::exception& error) {
    lesson::check(false, "Git 命令失败", {{"原因", error.what()}});
    return 1;
}
