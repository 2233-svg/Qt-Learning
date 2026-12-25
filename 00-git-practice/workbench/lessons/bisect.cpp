// 学习目标：让 Git 在四笔提交里二分，并用确定规则标记好坏。
// 动手实验：将 badFrom 改成 2，比较最终找到哪笔提交。
// 运行前预测：一次测试结果能直接判断整个历史上所有提交吗？
// 验收：默认 c3 为首个坏提交；badFrom=2 时找到 c2。

#include "lesson_trace.hpp"

#include "git_sandbox.hpp"
int main() try {
    GitSandbox repo;
    repo.write("base\n");repo.git({"add","note.txt"});repo.git({"commit","-qm","base"});

    for(int i=1;i<=4;++i){repo.write((std::to_string(i)+"\n").c_str());repo.git({"commit","-qam",QString("c%1").arg(i)});}
    repo.git({"bisect","start","HEAD","HEAD~4"});const int badFrom=3;
    bool located=false;
    for(int step=0;step<5;++step){
        const auto current=repo.git({"show","HEAD:note.txt"});const bool bad=std::stoi(current)>=badFrom;
        lesson::step("测试候选提交",{{"内容",current},{"坏版本",lesson::yes(bad)}});
        repo.git({"bisect",bad?"bad":"good"});
        // 用提交集合大小判断收敛，不解析会因 Git 版本或语言改变的提示文本。
        const auto remaining=repo.git({"rev-list","--count","refs/bisect/bad","--not","--glob=refs/bisect/good-*"});
        if(remaining=="1"){
            lesson::step("定位结果",{{"首个错误提交",repo.git({"log","-1","--format=%s","refs/bisect/bad"})}});
            located=true;break;
        }
    }
    repo.git({"bisect","reset"});
    if(!located)return 1;

} catch(const std::exception& error){lesson::check(false,"命令失败",{{"原因",error.what()}});return 1;}
