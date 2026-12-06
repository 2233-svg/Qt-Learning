#include "demo_support.hpp"
#include <cstdint>
#include <iomanip>
#include <map>

struct Page { std::uint8_t frame; bool writable; };
class Translation {
    std::map<std::uint8_t, Page> table_;
    std::map<std::uint8_t, Page> tlb_;
public:
    unsigned hits = 0;
    unsigned walks = 0;
    void map(std::uint8_t virtual_page, std::uint8_t frame, bool writable)
    {
        table_[virtual_page] = {frame, writable};
        tlb_.erase(virtual_page); // 映射变化必须失效旧转换。
    }
    std::uint16_t translate(std::uint16_t address, bool write)
    {
        const auto vpn = static_cast<std::uint8_t>(address >> 8);
        const auto offset = address & 0xFFu;
        auto found = tlb_.find(vpn);
        Page page{};
        if (found != tlb_.end()) { ++hits; page = found->second; }
        else {
            ++walks;
            const auto entry = table_.find(vpn);
            if (entry == table_.end()) throw std::runtime_error("page fault: 虚拟页尚未映射");
            page = entry->second;
            if (tlb_.size() == 2) tlb_.erase(tlb_.begin()); // 为简化模型，按 VPN 淘汰，非真实 TLB 策略。
            tlb_[vpn] = page;
        }
        if (write && !page.writable) throw std::runtime_error("protection fault: 只读页禁止写入");
        return static_cast<std::uint16_t>((static_cast<unsigned>(page.frame) << 8) | offset);
    }
};
int main()
{
    return lesson::run("08", "分页、TLB 与保护", "把 16 位虚拟地址拆为页号和 256 字节页内偏移", [] {
        Translation memory;
        memory.map(0x12, 0x2A, false);
        const auto physical = memory.translate(0x1234, false);
        std::cout << "虚拟 0x1234 -> 物理 0x" << std::hex << physical << std::dec << '\n';
        lesson::expect(physical, std::uint16_t{0x2A34}, "首次页表转换");
        lesson::expect(memory.translate(0x1255, false), std::uint16_t{0x2A55}, "同页的 TLB 转换");
        lesson::expect(memory.hits, 1u, "同页第二次访问命中 TLB");
        lesson::expect(memory.walks, 1u, "首次访问页表次数");
        bool protected_page = false;
        try { (void)memory.translate(0x1234, true); }
        catch (const std::runtime_error& error) { protected_page = true; std::cout << error.what() << '\n'; }
        lesson::require(protected_page, "TLB 命中也必须检查写权限");
        bool page_fault = false;
        try { (void)memory.translate(0x2200, false); }
        catch (const std::runtime_error& error) { page_fault = true; std::cout << error.what() << '\n'; }
        lesson::require(page_fault, "缺页必须进入异常路径");
        memory.map(0x22, 0x31, true);
        lesson::expect(memory.translate(0x2200, true), std::uint16_t{0x3100}, "模拟系统建立映射后的重试");
        memory.map(0x12, 0x40, true);
        lesson::expect(memory.translate(0x1234, true), std::uint16_t{0x4034}, "重映射后旧 TLB 不得继续生效");
        std::cout << "缺页不等于一定读磁盘；系统可能分配零页、建立映射或拒绝访问。这里不操作真实页表。\n";
    });
}
