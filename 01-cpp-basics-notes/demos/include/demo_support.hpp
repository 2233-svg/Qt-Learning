#pragma once

#include <ostream>
#include <stdexcept>
#include <string>

namespace note_demos {

// 教学示例的轻量运行时检查：失败时抛出异常，由 main 统一报告哪节 Demo 失败。
inline void require(bool condition, const std::string& message)
{
    if (!condition)
        throw std::runtime_error(message);
}

// 每节 Demo 共用输出流，既能输出到控制台，也方便以后改为写入文件或测试流。
inline void heading(std::ostream& out, const char* title)
{
    out << "\n--- " << title << " ---\n";
}

} // namespace note_demos
