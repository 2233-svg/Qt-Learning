#include "lesson_trace.hpp"
#include <fstream>

int main(int argc, char* argv[])
{
    const std::string name = argc > 1 ? argv[1] : "message.txt";
    std::string text;
    if (!std::getline(std::cin, text))
        text = "Hello, file I/O!";

    std::ofstream output(name, std::ios::binary);
    output << text << '\n';
    output.close();
    lesson::check(bool(output), "写入一行文本", {{"文件名", name}, {"内容", text}});
    return output ? 0 : 1;
}
