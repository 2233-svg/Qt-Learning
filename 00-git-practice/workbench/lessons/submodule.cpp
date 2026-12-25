// 学习目标：仅用本地临时源仓库添加子模块，查看 index 模式和提交号。
// 动手实验：将 source 的内容改动并提交后，观察父仓库是否自动更新记录。
// 运行前预测：子仓库有新提交时，父仓库记录会自动前进吗？
// 验收：父仓库 index 用 160000 记录一个确定提交，gitmodules 保存本地来源。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    const auto source=repo.path("source");repo.git({"init","-q",source});
    repo.writeFile("source/library.txt","library\n");
    repo.git({"-C",source,"add","library.txt"});
    repo.git({"-C",source,"-c","user.name=Learning","-c","user.email=learning@example.invalid","commit","-qm","library"});
    repo.git({"-c","protocol.file.allow=always","submodule","add",source,"vendor"});
    lesson::step("父仓库的记录",{{"index",repo.git({"ls-files","--stage","--","vendor"})},
        {"模块配置",repo.git({"config","--file",".gitmodules","--get","submodule.vendor.path"})}});

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
