// 17.07 filesystem
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <filesystem>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
std::string path_parts() {
    // filesystem::path 表示路径。这里 / 拼接目录名和文件名，使用平台相应的路径规则。
    const std::filesystem::path path = std::filesystem::path("notes") / "file.txt";
    // filename 取末尾的 file.txt，extension 取带点的 .txt，string() 把路径部分转换成字符串。
    // 这里仅处理路径文本，无需磁盘上有这个文件。
    return path.filename().string() + ":" + path.extension().string();
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.07", "filesystem", "提取 file.txt:.txt（无需创建或删除文件）",
        [] { lesson_check::run(reference17::path_parts); },
        [] { lesson_check::run(practice17::path_parts); });
}
