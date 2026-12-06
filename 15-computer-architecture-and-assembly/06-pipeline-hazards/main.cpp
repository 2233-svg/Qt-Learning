#include "demo_support.hpp"
#include <algorithm>
#include <array>
#include <iomanip>
#include <vector>

struct Instruction { const char* name; int destination; std::array<int, 2> sources; bool is_load; };
struct Schedule { int cycles; int stalls; };
Schedule schedule(bool forwarding)
{
    const std::vector<Instruction> code{{"LOAD r1,[A]", 1, {{-1, -1}}, true},
        {"ADD r2,r1,r1", 2, {{1, 1}}, false}, {"ADD r3,r2,r1", 3, {{2, 1}}, false}};
    std::array<int, 4> writeback_ready{};
    std::array<int, 4> execution_ready{};
    int fetch = 1;
    int stalls = 0;
    int last_writeback = 0;
    std::cout << (forwarding ? "允许转发\n" : "不转发，WB 前半拍写寄存器、ID 后半拍读\n")
              << std::left << std::setw(18) << "instruction" << " IF ID EX MEM WB\n";
    for (const auto& instruction : code) {
        const int baseline_id = fetch + 1;
        int decode = baseline_id;
        for (const auto reg : instruction.sources) {
            if (reg < 0) continue;
            decode = std::max(decode, forwarding ? execution_ready[reg] - 1 : writeback_ready[reg]);
        }
        const int execute = decode + 1;
        const int memory = execute + 1;
        const int writeback = memory + 1;
        stalls += decode - baseline_id;
        writeback_ready[instruction.destination] = writeback;
        execution_ready[instruction.destination] = execute + (instruction.is_load ? 2 : 1);
        std::cout << std::setw(18) << instruction.name << ' ' << fetch << "  " << decode
                  << "  " << execute << "  " << memory << "   " << writeback << '\n';
        fetch = decode;
        last_writeback = writeback;
    }
    return {last_writeback, stalls};
}
int main()
{
    return lesson::run("06", "五级流水线与数据冒险", "相同三条指令，转发如何减少停顿", [] {
        const auto without = schedule(false);
        const auto with = schedule(true);
        lesson::expect(without.cycles, 11, "无转发的总周期");
        lesson::expect(without.stalls, 4, "无转发停顿数");
        lesson::expect(with.cycles, 8, "有转发的总周期");
        lesson::expect(with.stalls, 1, "load-use 仍需一次停顿");
        std::cout << "无依赖的理想值是 N+4=7 周期；这里的周期属于所声明的单发射模型。\n"
                     "现代 x64 处理器有乱序、推测执行和多级缓存，不能用这张表预测实际耗时。\n";
    });
}
