#include "demo_support.hpp"
#include <bitset>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <iomanip>
#include <limits>

int main()
{
    return lesson::run("04", "IEEE 754 浮点表示", "拆分符号、指数与小数域，并观察十进制小数的舍入", [] {
        if (sizeof(float) != sizeof(std::uint32_t) || !std::numeric_limits<float>::is_iec559
            || std::numeric_limits<float>::digits != 24)
            throw lesson::Unsupported("本课要求 IEEE 754 binary32 float");
        const float value = 1.5f;
        std::uint32_t bits = 0;
        std::memcpy(&bits, &value, sizeof(bits));
        const auto sign = bits >> 31;
        const auto exponent = (bits >> 23) & 0xFFu;
        const auto fraction = bits & 0x7FFFFFu;
        std::cout << "1.5 的位=" << std::bitset<32>(bits) << '\n';
        lesson::expect(sign, 0u, "符号位");
        lesson::expect(exponent, 127u, "有偏指数");
        lesson::expect(fraction, 0x400000u, "小数域 .100...，隐含首位为 1");
        const double actual = 0.1 + 0.2;
        const double expected = 0.3;
        std::cout << std::setprecision(std::numeric_limits<double>::max_digits10)
                  << "0.1+0.2=" << actual << "，0.3=" << expected
                  << "，差=" << actual - expected << '\n';
        lesson::require(std::abs(actual - expected) < 1e-15, "数值误差超过本例允许范围");
        lesson::require(std::isinf(std::numeric_limits<float>::infinity()), "无穷大分类错误");
        lesson::require(std::isnan(std::numeric_limits<float>::quiet_NaN()), "NaN 分类错误");
        std::cout << "金额等精确十进制需求通常使用整数分或十进制定点；浮点比较的容差要由问题尺度决定。\n";
    });
}
