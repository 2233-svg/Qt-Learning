#include "file_trace.hpp"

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
    lesson::fileEvent("open", "source.bin", "打开输入与输出流", {}, {}, !input || !output, "copy.bin");
    if (!input || !output)
        return 1;
    constexpr std::size_t chunkSize = 4;
    static_assert(chunkSize > 0);
    std::array<char, chunkSize> buffer{};
    std::streamsize total = 0;
    const auto requested = static_cast<std::streamsize>(buffer.size());
    while (input) {
        input.read(buffer.data(), buffer.size());
        const auto received = input.gcount(); // 最后一次仍可能带回有效数据。
        if (received == 0) {
            lesson::fileEvent("read", "source.bin", "本次读取没有字节", {{"eofbit", lesson::yes(input.eof())}},
                              {total, requested, 0, static_cast<long long>(sample.size())}, input.bad());
            break;
        }
        lesson::fileEvent("read", "source.bin", "把文件块填入缓冲区",
                          {{"eofbit", lesson::yes(input.eof())}, {"failbit", lesson::yes(input.fail())}},
                          {total, requested, received, static_cast<long long>(sample.size()),
                           {buffer.data(), static_cast<std::size_t>(received)}});
        if (!output.write(buffer.data(), received))
            return 1;
        lesson::fileEvent("write", "copy.bin", "仅写回本次实际读到的字节",
                          {{"请求字节", lesson::number(requested)}, {"实际字节", lesson::number(received)},
                           {"累计字节", lesson::number(total + received)}},
                          {total, received, received, static_cast<long long>(sample.size()),
                           {buffer.data(), static_cast<std::size_t>(received)}});
        total += received;
    }
    output.close();
    const bool complete = input.eof() && !input.bad() && output && total == sample.size();
    lesson::fileEvent("close", "copy.bin", "关闭后核对末尾与总字节", {{"复制完成", lesson::yes(complete)}},
                      {total, -1, -1, static_cast<long long>(sample.size())}, !complete);
    return complete ? 0 : 1;
}
