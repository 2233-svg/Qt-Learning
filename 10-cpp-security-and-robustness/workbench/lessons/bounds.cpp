#include "lesson_trace.hpp"

int main()
{
    const int minimum = 4;
    const std::vector<unsigned char> data{42, 21, 15, 10, 9, 8, 7, 6};
    for (const std::size_t size : {0u, 3u, 4u, 8u}) {
        const bool canRead = size >= minimum;
        lesson::step(canRead ? "尺寸足够，读取边界位置" : "提前返回，避免越界访问",
            {{"收到字节", lesson::number(size)}, {"最低要求", lesson::number(minimum)},
             {"读取结果", canRead ? lesson::number(data.at(minimum - 1)) : "未访问数据"}});
    }
}
