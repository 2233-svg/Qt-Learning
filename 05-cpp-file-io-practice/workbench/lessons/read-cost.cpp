#include "lesson_trace.hpp"

#include <array>
#include <fstream>

int main()
{
    std::ofstream seed("sample.bin", std::ios::binary);
    seed << "abcdefghijk";
    seed.close();
    if (!seed)
        return 1;

    constexpr int blockSize = 4;
    static_assert(blockSize >= 1 && blockSize <= 64);
    int referenceSum = 0;
    for (const int size : {1, blockSize}) {
        std::ifstream stream("sample.bin", std::ios::binary);
        if (!stream)
            return 1;
        std::array<char, 64> buffer{};
        int reads = 0;
        int sum = 0;
        while (stream) {
            stream.read(buffer.data(), size);
            const auto count = stream.gcount();
            if (count > 0)
                ++reads;
            for (std::streamsize index = 0; index < count; ++index)
                sum += static_cast<unsigned char>(buffer[index]);
        }
        if (size == 1)
            referenceSum = sum;
        lesson::check(stream.eof() && !stream.bad() && sum == referenceSum,
            "对照读取次数与字节和", {{"每次请求字节", lesson::number(size)},
             {"读到数据的调用次数", lesson::number(reads)}, {"字节和", lesson::number(sum)}});
    }
}
