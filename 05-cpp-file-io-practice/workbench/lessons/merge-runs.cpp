#include "file_trace.hpp"

#include <fstream>

int main()
{
    // 用两个小文件代替上一阶段生成的有序段。
    {
        std::ofstream leftRun("left.run");
        std::ofstream rightRun("right.run");
        leftRun << "1 4 4";
        rightRun << "2 4 7";
        leftRun.close();
        rightRun.close();
        if (!leftRun || !rightRun)
            return 1;
    }
    // 每段在归并时只需要保留一个候选值。
    std::ifstream left("left.run");
    std::ifstream right("right.run");
    std::ofstream output("merged.txt");
    if (!left || !right || !output)
        return 1;
    int a = 0;
    int b = 0;
    bool hasA = bool(left >> a);
    bool hasB = bool(right >> b);
    while (hasA || hasB) {
        const bool takeLeft = hasA && (!hasB || a <= b);
        const int picked = takeLeft ? a : b;
        lesson::fileEvent("copy", takeLeft ? "left.run" : "right.run", "取较小的段首", {{"左段候选", hasA ? lesson::number(a) : "结束"},
            {"右段候选", hasB ? lesson::number(b) : "结束"},
            {"选中", lesson::number(picked)}, {"推进的段", takeLeft ? "左段" : "右段"}}, {}, false, "merged.txt");
        output << picked << '\n';
        if (takeLeft)
            hasA = bool(left >> a);
        else
            hasB = bool(right >> b);
    }
    output.close();
    return output && left.eof() && right.eof() && !left.bad() && !right.bad() ? 0 : 1;
}
