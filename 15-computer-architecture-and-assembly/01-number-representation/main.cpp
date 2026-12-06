#include "demo_support.hpp"
#include <bitset>
#include <cstdint>
#include <iomanip>

int decode_twos_complement(std::uint8_t bits)
{
    return bits < 128 ? bits : static_cast<int>(bits) - 256;
}

int main()
{
    return lesson::run("01", "进制、补码与位运算", "同一组位如何解释为无符号数、带符号数和字段", [] {
        const std::uint8_t pattern = 0xFE;
        std::cout << "0xFE 的二进制=" << std::bitset<8>(pattern)
                  << "，按无符号解释=" << +pattern
                  << "，按 8 位补码解释=" << decode_twos_complement(pattern) << '\n';
        lesson::expect(decode_twos_complement(pattern), -2, "补码解码");
        const auto wide = static_cast<std::uint16_t>(250 + 10);
        const auto low = static_cast<std::uint8_t>(wide);
        lesson::expect(+low, 4, "250+10 截取低 8 位");
        lesson::expect(wide >> 8, 1, "超出 8 位的进位");
        const unsigned status = 0b10101100;
        const auto field = (status >> 2) & 0b111u;
        lesson::expect(field, 3u, "提取第 4..2 位");
        lesson::expect(status | 1u, 173u, "把最低位置 1");
        std::cout << "这里显式模拟 8 位截断；C++ 有符号整数溢出不能用来演示可靠的回绕。\n";
    });
}
