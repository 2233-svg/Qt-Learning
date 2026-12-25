#include "file_trace.hpp"
#include "practice_paths.h"

#include <array>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <string_view>

int main()
{
    const auto root = std::filesystem::u8path(IO_PRACTICE_DATA_DIR_UTF8);
    const auto file = root / "corrupt" / "huge_count.bin";
    std::ifstream input(file, std::ios::binary);
    if (!input)
        return 1;
    std::array<unsigned char, 12> header{};
    if (!input.read(reinterpret_cast<char*>(header.data()), header.size())) {
        lesson::fileEvent("read", "huge_count.bin", "拒绝：文件头被截断", {{"读到的头部字节", lesson::number(input.gcount())}});
        return 0;
    }
    const std::string_view magic(reinterpret_cast<const char*>(header.data()), 4);
    const unsigned version = header[4] | (unsigned{header[5]} << 8);
    const unsigned flags = header[6] | (unsigned{header[7]} << 8);
    std::uint32_t count = 0;
    for (unsigned index = 0; index < 4; ++index)
        count |= std::uint32_t{header[8 + index]} << (index * 8);
    // 先用实际剩余字节计算最多能放多少条，避免先用 count 分配内存。
    const auto remaining = std::filesystem::file_size(file) - header.size();
    const auto possible = remaining / 14; // FIO1 每条记录至少 14 字节。
    const bool valid = magic == "FIO1" && version == 1 && flags == 0
        && count <= 100000 && count <= possible;
    lesson::fileEvent("verify", "huge_count.bin", valid ? "头部通过初筛" : "拒绝：头部与格式或文件大小不符",
        {{"魔数", std::string(magic)}, {"声明记录数", lesson::number(count)},
         {"剩余字节", lesson::number(remaining)}, {"最多容纳记录数", lesson::number(possible)}},
        {0, 12, input.gcount(), -1, {reinterpret_cast<const char*>(header.data()), header.size()}});
}
