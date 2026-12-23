#pragma once

// filesystem::path 可以拆解路径。这个示例只操作路径值。
#include <filesystem>
#include <iostream>

namespace article {
inline int run()
{
    const std::filesystem::path path = std::filesystem::path("documents") / "file.txt";
    // / 按平台规则拼接路径，generic_string 用 / 便于比较各平台输出。
    std::cout << "File name: " << path.filename().string() << '\n';
    std::cout << "Parent: " << path.parent_path().generic_string() << '\n';
    std::cout << "Extension: " << path.extension().string() << '\n';
    return 0;
}
}
