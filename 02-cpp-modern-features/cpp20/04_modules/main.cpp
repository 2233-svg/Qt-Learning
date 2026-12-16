// import 后可以直接调用模块公开的 add 和 square。构建目标决定导入演示版还是练习版。
import practice.math;
#include "../../common/lab.hpp"

int main() {
    console_utf8::configure();
    try {
        lab::equal(add(3,4), 7, "20.04: add(3,4) 应为 7");
        lab::equal(add(-2,2), 0, "20.04: add(-2,2) 应为 0");
        lab::equal(square(5), 25, "20.04: square(5) 应为 25");
        lab::equal(square(-3), 9, "20.04: square(-3) 应为 9");
        std::cout << "[20.04] Modules PASS: add=7, square=25\n";
        return 0;
    } catch (const std::exception& e) { std::cerr << "FAIL: " << e.what() << '\n'; return 1; }
}
