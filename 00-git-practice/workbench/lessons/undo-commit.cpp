// 学习目标：实际运行 revert，观察内容恢复但历史保留。
// 动手实验：把 undo 改成 false，比较日志行数和 HEAD 内容。
// 运行前预测：revert 后原来的错误提交还在历史里吗？
// 验收：默认内容回到 base，历史包含 base、change 和 revert 三笔提交。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n"); repo.git({"add", "note.txt"}); repo.git({"commit", "-qm", "base"});
    repo.write("change\n"); repo.git({"commit", "-qam", "change"});
    const bool undo = true; // 改这一处，对照内容与历史的不同变化。
    if (undo) repo.git({"revert", "--no-edit", "HEAD"});
    lesson::step("恢复内容并保留记录", {{"HEAD 内容", repo.git({"show", "HEAD:note.txt"})},
        {"历史", repo.git({"log", "--format=%s"})}});
} catch (const std::exception& error) {
    lesson::check(false, "命令失败", {{"原因", error.what()}}); return 1;
}
