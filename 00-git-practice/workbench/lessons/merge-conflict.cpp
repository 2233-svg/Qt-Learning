// 学习目标：在一次性仓库经历真实合并冲突、编辑、暂存和提交。
// 动手实验：把 resolve 改成 false，比较未合并路径。
// 运行前预测：写好合并内容以后，为什么仍需要 add？
// 验收：默认先出现 UU，解决并提交后状态为空。

#include "lesson_trace.hpp"
#include "git_sandbox.hpp"

int main()
try {
    GitSandbox repo;
    repo.write("base\n");
    repo.git({"add", "note.txt"});
    repo.git({"commit", "-qm", "base"});
    const auto primary = repo.git({"branch", "--show-current"});
    repo.git({"switch", "-qc", "feature"});
    repo.write("feature\n");
    repo.git({"commit", "-qam", "feature edit"});
    repo.git({"switch", "--quiet", QString::fromStdString(primary)});
    repo.write("primary\n");
    repo.git({"commit", "-qam", "primary edit"});

    const bool resolve = true;
    try {
        repo.git({"merge", "feature"});
    } catch (const std::runtime_error&) {
        const auto unresolved = repo.git({"diff", "--name-only", "--diff-filter=U"});
        if (unresolved.empty())
            throw;
        lesson::step("同一行在两边都被修改", {{"冲突文件", unresolved},
            {"状态", repo.git({"status", "--short"})}});
        if (resolve) {
            repo.write("primary and feature\n");
            repo.git({"add", "note.txt"});
            repo.git({"commit", "-qm", "resolve conflict"});
        }
    }
    lesson::step("检查是否仍有未合并的路径", {{"未合并", repo.git({"diff", "--name-only", "--diff-filter=U"})},
        {"状态", repo.git({"status", "--short"})}});
} catch (const std::exception& error) {
    lesson::check(false, "Git 命令失败", {{"原因", error.what()}});
    return 1;
}
