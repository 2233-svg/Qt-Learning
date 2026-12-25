#include "lesson_trace.hpp"
#include "practice_paths.h"

#include <filesystem>
#include <fstream>
#include <iterator>

int main()
{
    const char* sample = "bom_crlf.txt";
    const auto root = std::filesystem::u8path(IO_PRACTICE_DATA_DIR_UTF8);
    std::ifstream input(root / "encoding" / sample, std::ios::binary);
    if (!input)
        return 1;
    const std::string bytes{std::istreambuf_iterator<char>(input), {}};
    const bool hasBom = bytes.starts_with("\xEF\xBB\xBF");
    lesson::step("读取原始字节", {{"素材", sample}, {"原始字节数", lesson::number(bytes.size())},
        {"开头有 UTF-8 BOM", lesson::yes(hasBom)}});

    int crlf = 0;
    int cr = 0;
    std::string normalized;
    for (std::size_t index = hasBom ? 3 : 0; index < bytes.size(); ++index) {
        if (bytes[index] != '\r') {
            normalized += bytes[index];
            continue;
        }
        if (index + 1 < bytes.size() && bytes[index + 1] == '\n') {
            ++index;
            ++crlf;
        } else {
            ++cr;
        }
        normalized += '\n';
    }
    lesson::step("统计转换后的字节", {{"CRLF 组数", lesson::number(crlf)}, {"单独 CR", lesson::number(cr)},
        {"末尾有 LF", lesson::yes(normalized.ends_with('\n'))},
        {"结果字节数", lesson::number(normalized.size())}});
    std::ofstream out("normalized.txt", std::ios::binary);
    out << normalized;
    out.close();
    return out ? 0 : 1;
}
