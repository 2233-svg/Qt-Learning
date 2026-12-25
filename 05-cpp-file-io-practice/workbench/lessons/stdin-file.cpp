#include "file_trace.hpp"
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
    const auto bytes = text + '\n';
    const auto length = static_cast<long long>(bytes.size());
    lesson::fileEvent("write", name, "写入一行文本", {{"文件名", name}, {"内容", text}},
                      {0, length, output ? length : -1, -1, output ? bytes : std::string{}}, !output);
    return output ? 0 : 1;
}
