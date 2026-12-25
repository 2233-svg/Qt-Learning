// 学习目标：选择只检出一个目录，核对未检出的文件仍在提交中。
// 动手实验：将选择目录从 a 改成 b，比较两个目录的存在状态。
// 运行前预测：工作区里看不到 b/file.txt，代表提交里也没有了吗？
// 验收：默认只检出 a，HEAD 中 b/file.txt 内容仍可读取。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    QDir().mkpath(repo.path("a"));QDir().mkpath(repo.path("b"));
    repo.writeFile("a/file.txt","A\n");repo.writeFile("b/file.txt","B\n");repo.git({"add","a","b"});repo.git({"commit","-qm","folders"});
    repo.git({"sparse-checkout","init","--cone"});repo.git({"sparse-checkout","set","a"});
    lesson::step("工作区投影",{{"a 存在",lesson::yes(QFile::exists(repo.path("a/file.txt")))},
        {"b 存在",lesson::yes(QFile::exists(repo.path("b/file.txt")))},{"HEAD 的 b",repo.git({"show","HEAD:b/file.txt"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
