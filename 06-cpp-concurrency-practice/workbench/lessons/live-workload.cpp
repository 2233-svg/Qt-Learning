#include "concurrency_trace.hpp"
#include <chrono>
#include <thread>
#include <vector>

int main()
{
    using namespace std::chrono;
    const int phases = 4;
    std::thread worker([&] {
        std::vector<std::vector<unsigned char>> buffers;
        unsigned work = 1;
        for (int phase = 1; phase <= phases; ++phase) {
            buffers.emplace_back(2 * 1024 * 1024, 0x5a);
            lesson::threadEvent("工作线程", "运行中", "分配内存后持续计算",
                                {{"保留内存（MiB）", lesson::number(2 * buffers.size())}});
            const auto until = steady_clock::now() + milliseconds(300);
            do {
                for (int index = 0; index < 4096; ++index)
                    work = work * 33u + buffers.back().at(index);
            } while (steady_clock::now() < until);
        }
        lesson::threadEvent("工作线程", "即将退出", "结束计算并释放内存", {{"校验值", lesson::number(work)}});
    });
    lesson::threadEvent("主线程", "等待中", "等待工作线程 join");
    worker.join();
    lesson::threadEvent("主线程", "运行中", "继续执行");
}
