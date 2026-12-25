#include "file_trace.hpp"

#include <array>
#include <cstdint>
#include <fstream>

int main()
{
    const std::uint16_t value = 0x1234;
    // 每个字节的含义由格式约定，与本机整数在内存中的顺序无关。
    const std::array<unsigned char, 2> bytes{
        static_cast<unsigned char>(value & 0xFF),
        static_cast<unsigned char>(value >> 8),
    };
    std::ofstream file("little-endian.bin", std::ios::binary);
    file.write(reinterpret_cast<const char*>(bytes.data()), bytes.size());
    file.close();
    if (!file)
        return 1;
    lesson::fileEvent("write", "little-endian.bin", "按小端规则写入两个字节", {{"偏移 0", lesson::number(bytes[0])},
                      {"偏移 1", lesson::number(bytes[1])}}, {0, 2, 2, 2, {reinterpret_cast<const char*>(bytes.data()), 2}});

    std::array<unsigned char, 2> stored{};
    std::ifstream input("little-endian.bin", std::ios::binary);
    if (!input.read(reinterpret_cast<char*>(stored.data()), stored.size()))
        return 1;
    const unsigned decoded = stored[0] | (unsigned{stored[1]} << 8);
    lesson::fileEvent("read", "little-endian.bin", "按位重组", {{"原值", lesson::number(value)},
                      {"读回", lesson::number(decoded)}}, {0, 2, 2, 2, {reinterpret_cast<const char*>(stored.data()), 2}}, decoded != value);
    return decoded == value ? 0 : 1;
}
