// 学习目标：对照 HEAD、暂存区和工作区，明确两种 diff 比较谁。
// 动手实验：把 editAfterStaging 改成 false，再看两份 diff。
// 运行前预测：暂存之后继续编辑，下一次 commit 会保存第二版还是第三版？
// 验收：默认暂存 second、工作区 third；关闭再次编辑后未暂存 diff 为空。

#include "lesson_trace.hpp"
#include "git_sandbox.hpp"

int main()
try {
    GitSandbox repo;
    repo.write("first\n");
    repo.git({"add", "note.txt"});
    repo.git({"commit", "-qm", "base"});
    repo.write("second\n");
    repo.git({"add", "note.txt"});

    // 新编辑发生在暂存之后，工作区与暂存区可以同时有不同的版本。
    const bool editAfterStaging = true;
    if (editAfterStaging)
        repo.write("third\n");
    lesson::step("对照三个版本", {{"HEAD", repo.git({"show", "HEAD:note.txt"})},
        {"暂存区", repo.git({"show", ":note.txt"})}, {"状态", repo.git({"status", "--short"})}});
    lesson::step("两种 diff 的比较对象", {{"未暂存", repo.git({"diff", "--", "note.txt"})},
        {"已暂存", repo.git({"diff", "--cached", "--", "note.txt"})}});
} catch (const std::exception& error) {
    lesson::check(false, "Git 命令失败", {{"原因", error.what()}});
    return 1;
}
