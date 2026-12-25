#include "lesson_trace.hpp"
#include <filesystem>
#include <fstream>

int main()
{
    const std::filesystem::path path = "reports/daily/today.txt";
    const bool createParents = true;
    if (createParents)
        std::filesystem::create_directories(path.parent_path());

    std::ofstream output(path);
    lesson::check(output.is_open(), "打开嵌套路径", {{"路径", path.generic_string()}});
    if (!output)
        return 1;

    output << "daily report\n";
    output.close();
    return output ? 0 : 1;
}
