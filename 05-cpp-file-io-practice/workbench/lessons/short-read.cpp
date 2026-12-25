#include "file_trace.hpp"
#include <array>
#include <fstream>

int main()
{
    std::ofstream("sample.bin", std::ios::binary) << "ABC";
    std::ifstream input("sample.bin", std::ios::binary);
    if (!input)
        return 1;

    constexpr std::size_t requested = 5;
    static_assert(requested > 0);
    std::array<char, requested> buffer{};
    input.read(buffer.data(), buffer.size());
    const auto actual = input.gcount();
    lesson::fileEvent("read", "sample.bin", "检查读取状态", {
        {"请求字节", lesson::number(requested)},
        {"实际字节", lesson::number(input.gcount())},
        {"eofbit", lesson::yes(input.eof())}, {"failbit", lesson::yes(input.fail())},
    }, {0, static_cast<long long>(buffer.size()), actual, 3, {buffer.data(), static_cast<std::size_t>(actual)}});
}
