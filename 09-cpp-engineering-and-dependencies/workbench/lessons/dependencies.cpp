#include "lesson_trace.hpp"

int main()
{
    // 这里画的是构建关系示意。上一课实际调用了库函数。
    std::vector<std::vector<trace::Edge>> dependencies(3);
    const std::vector<std::string> targets{"math.cpp", "practice_core 库", "调用方"};
    dependencies[0].push_back({1});
    lesson::diagram("math.cpp 编译后的目标文件被打包进库", targets, dependencies, 1);
    dependencies[1].push_back({2});
    lesson::diagram("调用方链接 practice_core 库", targets, dependencies, 2);
}
