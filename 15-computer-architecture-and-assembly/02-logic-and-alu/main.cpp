#include "demo_support.hpp"
#include <cstdint>

struct AdderBit { bool sum; bool carry; };
AdderBit full_adder(bool a, bool b, bool carry)
{
    return {static_cast<bool>(a ^ b ^ carry), (a && b) || (a && carry) || (b && carry)};
}
struct Result { std::uint8_t value; bool cf; bool zf; bool sf; bool of; };
Result add8(std::uint8_t a, std::uint8_t b)
{
    unsigned value = 0;
    bool carry = false;
    for (unsigned bit = 0; bit != 8; ++bit) {
        const auto next = full_adder((a >> bit) & 1u, (b >> bit) & 1u, carry);
        value |= static_cast<unsigned>(next.sum) << bit;
        carry = next.carry;
    }
    const bool overflow = ((~(a ^ b) & (a ^ value)) & 0x80u) != 0;
    return {static_cast<std::uint8_t>(value), carry, value == 0, (value & 0x80) != 0, overflow};
}
int main()
{
    return lesson::run("02", "逻辑门、全加器与 ALU", "用 8 个全加器区分进位 CF 和带符号溢出 OF", [] {
        std::cout << "A B Cin | Sum Cout\n";
        for (unsigned input = 0; input != 8; ++input) {
            const bool a = (input >> 2) & 1u;
            const bool b = (input >> 1) & 1u;
            const bool carry = input & 1u;
            const auto result = full_adder(a, b, carry);
            std::cout << a << ' ' << b << ' ' << carry << "   | " << result.sum << "   " << result.carry << '\n';
            lesson::require(static_cast<unsigned>(result.sum) + 2u * result.carry
                                == static_cast<unsigned>(a + b + carry),
                            "全加器真值表错误");
        }
        const auto signed_overflow = add8(0x7F, 1);
        const auto unsigned_carry = add8(0xFF, 1);
        const auto negative = add8(0x80, 0x80);
        for (const auto result : {signed_overflow, unsigned_carry, negative})
            std::cout << "结果=" << +result.value << " CF=" << result.cf << " ZF=" << result.zf
                      << " SF=" << result.sf << " OF=" << result.of << '\n';
        lesson::require(signed_overflow.value == 128 && !signed_overflow.cf && signed_overflow.of,
                        "127+1 应只有带符号溢出");
        lesson::require(unsigned_carry.value == 0 && unsigned_carry.cf && unsigned_carry.zf && !unsigned_carry.of,
                        "255+1 应产生无符号进位");
        lesson::require(negative.value == 0 && negative.cf && negative.of, "两个负数相加溢出检查失败");
    });
}
