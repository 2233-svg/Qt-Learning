#include "file_trace.hpp"
#include "practice_paths.h"

#include <algorithm>
#include <cctype>
#include <filesystem>

namespace fs = std::filesystem;

int main()
{
    const auto root = fs::u8path(IO_PRACTICE_DATA_DIR_UTF8) / "tree";
    const bool ignoreCase = true;
    std::vector<fs::path> files;
    for (const auto& entry : fs::recursive_directory_iterator(root)) {
        if (fs::is_regular_file(entry.symlink_status()))
            files.push_back(entry.path());
    }
    std::sort(files.begin(), files.end());
    int acceptedCount = 0;
    for (const auto& file : files) {
        const auto relative = file.lexically_relative(root).generic_u8string();
        std::string extension = file.extension().string();
        if (ignoreCase)
            std::transform(extension.begin(), extension.end(), extension.begin(),
                           [](unsigned char c) { return static_cast<char>(std::tolower(c)); });
        const bool accepted = extension == ".txt";
        acceptedCount += accepted;
        lesson::fileEvent("scan", std::string(relative.begin(), relative.end()),
                          accepted ? "保留文本文件" : "跳过此文件",
            {{"相对路径", std::string(relative.begin(), relative.end())},
             {"用于比较的扩展名", extension}, {"累计入选", lesson::number(acceptedCount)}});
    }
}
