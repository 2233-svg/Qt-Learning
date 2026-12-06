#include "demo_support.hpp"
#include <array>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <iomanip>

struct Record { char tag; std::uint32_t count; };
int main()
{
    return lesson::run("03", "字节序、对象布局与数组地址", "区分数值、内存字节、填充与元素步长", [] {
        const std::uint32_t value = 0x12345678;
        std::array<unsigned char, sizeof(value)> bytes{};
        std::memcpy(bytes.data(), &value, sizeof(value));
        std::cout << "0x12345678 在本机由低地址到高地址的字节：";
        for (auto byte : bytes) std::cout << std::hex << std::setw(2) << std::setfill('0') << +byte << ' ';
        std::cout << std::dec << std::setfill(' ') << '\n';
        const std::array<std::uint8_t, 4> little{{0x78, 0x56, 0x34, 0x12}};
        std::uint32_t decoded = 0;
        for (unsigned i = 0; i != little.size(); ++i)
            decoded |= static_cast<std::uint32_t>(little[i]) << (i * 8);
        lesson::expect(decoded, value, "显式按小端协议解码");
        std::cout << "Record sizeof=" << sizeof(Record) << " alignof=" << alignof(Record)
                  << " count 偏移=" << offsetof(Record, count) << '\n';
        lesson::require(offsetof(Record, count) % alignof(std::uint32_t) == 0, "成员应满足其对齐要求");
        std::array<std::uint32_t, 3> array{{10, 20, 30}};
        for (std::size_t i = 0; i != array.size(); ++i)
            std::cout << "元素 " << i << " 地址=" << static_cast<const void*>(&array[i]) << '\n';
        lesson::expect(&array[2] - &array[0], std::ptrdiff_t{2}, "同一数组内指针相减得到元素数");
        std::cout << "数组元素步长=" << sizeof(array[0]) << " 字节；具体地址、对象大小和填充由 ABI 决定。\n";
    });
}
