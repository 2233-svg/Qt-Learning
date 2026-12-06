#include "demo_support.hpp"
#include <algorithm>
#include <array>
#include <cstdint>
#include <iomanip>
#include <vector>

enum Opcode : std::uint8_t { immediate = 0x10, load = 0x11, store = 0x12,
                            add = 0x20, decrement = 0x21, jump_nonzero = 0x30, halt = 0xFF };
class Cpu {
public:
    std::array<std::uint8_t, 256> memory{};
    std::uint8_t accumulator = 0;
    bool zero = true;
    std::size_t pc = 0;

    void install(const std::vector<std::uint8_t>& program)
    {
        lesson::require(program.size() <= memory.size(), "程序超出模拟内存");
        std::copy(program.begin(), program.end(), memory.begin());
    }

    std::size_t run(bool trace, std::size_t budget = 100)
    {
        for (std::size_t step = 1; step <= budget; ++step) {
            lesson::require(pc + 1 < memory.size() && pc % 2 == 0, "PC 越界或未按指令边界对齐");
            const auto instruction_pc = pc;
            const auto op = memory[pc++];
            const auto operand = memory[pc++];
            switch (op) {
            case immediate: accumulator = operand; zero = accumulator == 0; break;
            case load: accumulator = memory[operand]; zero = accumulator == 0; break;
            case store: memory[operand] = accumulator; break;
            case add: accumulator = static_cast<std::uint8_t>(accumulator + memory[operand]);
                zero = accumulator == 0; break;
            case decrement: accumulator = static_cast<std::uint8_t>(accumulator - 1);
                zero = accumulator == 0; break;
            case jump_nonzero: if (!zero) pc = operand; break;
            case halt: break;
            default: throw std::runtime_error("非法操作码");
            }
            if (trace) std::cout << "step=" << std::setw(2) << step << " PC=" << std::setw(2) << instruction_pc
                << " opcode=0x" << std::hex << +op << std::dec << " operand=" << +operand
                << " ACC=" << +accumulator << " Z=" << zero << " nextPC=" << pc << '\n';
            if (op == halt) return step;
        }
        throw std::runtime_error("执行预算耗尽，可能有无限循环");
    }
};

int main()
{
    return lesson::run("05", "自制 8 位 CPU", "观察 PC、取指、译码、访存、条件跳转及停止", [] {
        Cpu cpu;
        cpu.memory[0x80] = 5;
        cpu.install({immediate, 0, store, 0x81,
                     load, 0x81, add, 0x80, store, 0x81,
                     load, 0x80, decrement, 0, store, 0x80, jump_nonzero, 4,
                     load, 0x81, halt, 0});
        const auto steps = cpu.run(true);
        lesson::expect(+cpu.accumulator, 15, "程序计算 5+4+3+2+1");
        lesson::expect(+cpu.memory[0x80], 0, "计数器最终值");
        lesson::expect(steps, std::size_t{39}, "执行的指令数");
        bool invalid_rejected = false;
        try { Cpu bad; bad.install({0x00, 0}); bad.run(false); }
        catch (const std::runtime_error&) { invalid_rejected = true; }
        lesson::require(invalid_rejected, "非法指令必须被拒绝");
        bool loop_rejected = false;
        try { Cpu loop; loop.install({immediate, 1, jump_nonzero, 0}); loop.run(false, 8); }
        catch (const std::runtime_error&) { loop_rejected = true; }
        lesson::require(loop_rejected, "无限循环必须受执行预算限制");
        std::cout << "非法指令和执行预算检查通过。这是自定义指令集模型，不是 x86 仿真器。\n";
    });
}
