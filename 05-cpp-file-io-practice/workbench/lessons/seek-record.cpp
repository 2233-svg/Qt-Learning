#include "file_trace.hpp"

#include <fstream>

int main()
{
    // 2 字节文件头，接着是三条 2 字节记录。每条记录由编号和数值组成。
    std::ofstream seed("records.bin", std::ios::binary);
    seed.write("R1" "\x01\x0A" "\x02\x14" "\x03\x1E", 8);
    seed.close();
    if (!seed)
        return 1;

    const int index = 1; // 从 0 开始。
    if (index < 0 || index >= 3) {
        lesson::step("记录号越界，停止读取", {{"记录号", lesson::number(index)}});
        return 0;
    }
    const std::streamoff offset = 2 + index * 2;
    std::ifstream file("records.bin", std::ios::binary);
    file.seekg(offset);
    const auto position = static_cast<std::streamoff>(file.tellg());
    lesson::fileEvent("seek", "records.bin", "跳到记录起始位置", {{"记录号", lesson::number(index)},
        {"偏移", lesson::number(position)}}, {position, -1, -1, 8}, !file);
    char record[2]{};
    if (!file.read(record, sizeof record))
        return 1;
    lesson::fileEvent("read", "records.bin", "读出两个字段", {{"编号", lesson::number(static_cast<unsigned char>(record[0]))},
        {"数值", lesson::number(static_cast<unsigned char>(record[1]))}}, {position, 2, file.gcount(), 8, {record, 2}});
}
