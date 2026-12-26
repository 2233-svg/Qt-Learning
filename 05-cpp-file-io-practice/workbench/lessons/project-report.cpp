#include "file_trace.hpp"

#include <filesystem>
#include <fstream>
#include <string>

int main()
{
    const std::string temporary = "report.tmp";
    const std::string final = "report.csv";
    {
        std::ofstream out(temporary, std::ios::binary);
        out << "phase,rows\nimport,2\nexport,1\n";
        if (!out)
            return 1;
    }
    lesson::fileEvent("write", temporary, "生成报表临时文件", {{"内容格式", "CSV"}});
    std::error_code error;
    std::filesystem::rename(temporary, final, error);
    if (error)
        return 1;
    lesson::fileEvent("rename", temporary, "发布报表", {{"输出文件", final}}, {}, false, final);
    std::ifstream in(final, std::ios::binary);
    std::string line;
    int lines = 0;
    while (std::getline(in, line)) {
        ++lines;
        lesson::fileEvent("read", final, "重新读回报表", {{"实际内容", line}});
    }
    lesson::projectCheck("file", in.eof() && !in.bad() && lines == 3, "实际报表文件生成并重新读回",
                         {{"报表行数", lesson::number(lines)}, {"输出路径", final}});
}
