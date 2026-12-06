#include "demo_support.hpp"
#include <array>
#include <cstdint>
#include <string>

class Bus {
    std::array<std::uint8_t, 256> ram_{};
    unsigned remaining_ = 0;
    char pending_ = 0;
    bool irq_enabled_ = false;
    bool irq_pending_ = false;
public:
    static constexpr std::uint8_t tx = 0xF0, status = 0xF1, control = 0xF2;
    std::string output;
    std::uint8_t read(std::uint8_t address) const
    {
        if (address == status) return remaining_ == 0 ? 1 : 0;
        return ram_[address];
    }
    void write(std::uint8_t address, std::uint8_t value)
    {
        if (address == control) { irq_enabled_ = value != 0; return; }
        if (address == tx) {
            lesson::require(remaining_ == 0, "设备忙时不能覆盖待发数据");
            pending_ = static_cast<char>(value); remaining_ = 3; return;
        }
        lesson::require(address != status, "状态寄存器是只读的");
        ram_[address] = value;
    }
    void tick()
    {
        if (remaining_ && --remaining_ == 0) { output += pending_; irq_pending_ = irq_enabled_; }
    }
    bool acknowledge_interrupt()
    {
        const bool pending = irq_pending_;
        irq_pending_ = false;
        return pending;
    }
};
int main()
{
    return lesson::run("09", "MMIO、轮询与中断", "相同三拍设备延迟，CPU 是反复查状态还是继续做其他工作", [] {
        Bus polling;
        polling.write(0x10, 0xAB);
        lesson::expect(+polling.read(0x10), 0xAB, "普通 RAM 的读回");
        polling.write(Bus::tx, 'A');
        unsigned polls = 0;
        while (!(polling.read(Bus::status) & 1u)) { ++polls; polling.tick(); }
        lesson::expect(polls, 3u, "轮询等待次数");
        lesson::expect(polling.output, std::string("A"), "轮询设备输出");
        Bus interrupt;
        interrupt.write(Bus::control, 1);
        interrupt.write(Bus::tx, 'B');
        unsigned useful_work = 0;
        unsigned handlers = 0;
        for (unsigned tick = 0; tick != 3; ++tick) {
            ++useful_work;
            interrupt.tick();
            if (interrupt.acknowledge_interrupt()) ++handlers;
        }
        lesson::expect(useful_work, 3u, "等待期间完成的其他工作单元");
        lesson::expect(handlers, 1u, "设备就绪中断处理次数");
        lesson::expect(interrupt.output, std::string("B"), "中断设备输出");
        lesson::require(!interrupt.acknowledge_interrupt(), "应答后中断请求应清除");
        std::cout << "0xF0/0xF1/0xF2 是模型地址，未访问真实设备；tick 是模拟时钟，不是实际硬件中断。\n";
    });
}
