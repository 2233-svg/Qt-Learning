#include "lesson_trace.hpp"

#include <array>
#include <fstream>

int main()
{
    const std::array<char, 11> sample{'A', '\0', '\r', '\n', 'B', 'C', 'D', 'E', 'F', 'G', 'H'};
    std::ofstream seed("source.bin", std::ios::binary);
    seed.write(sample.data(), sample.size());
    seed.close();
    if (!seed)
        return 1;

    std::ifstream input("source.bin", std::ios::binary);
    std::ofstream output("copy.bin", std::ios::binary);
    if (!input || !output)
        return 1;
    constexpr std::size_t chunkSize = 4;
    static_assert(chunkSize > 0);
    std::array<char, chunkSize> buffer{};
    std::streamsize total = 0;
    while (input) {
        input.read(buffer.data(), buffer.size());
        const auto received = input.gcount(); // 最后一次仍可能带回有效数据。
        if (received == 0)
            break;
        if (!output.write(buffer.data(), received))
            return 1;
        total += received;
        lesson::step("复制一个块", {{"请求字节", lesson::number(buffer.size())},
            {"实际字节", lesson::number(received)}, {"累计字节", lesson::number(total)}});
    }
    output.close();
    const bool complete = input.eof() && !input.bad() && output && total == sample.size();
    lesson::check(complete, "核对末尾与总字节", {{"复制完成", lesson::yes(complete)}});
    return complete ? 0 : 1;
}
