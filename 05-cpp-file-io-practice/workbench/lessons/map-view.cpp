#include "file_trace.hpp"

#include <fstream>

int main()
{
#ifdef _WIN32
    std::ofstream seed("mapped.txt", std::ios::binary);
    seed << "ABCDE";
    seed.close();
    if (!seed)
        return 1;

    const HANDLE file = CreateFileW(L"mapped.txt", GENERIC_READ, FILE_SHARE_READ,
                                    nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE)
        return 1;
    const HANDLE mapping = CreateFileMappingW(file, nullptr, PAGE_READONLY, 0, 0, nullptr);
    if (!mapping) {
        CloseHandle(file);
        return 1;
    }
    const auto* view = static_cast<const char*>(MapViewOfFile(mapping, FILE_MAP_READ, 0, 0, 5));
    if (!view) {
        CloseHandle(mapping);
        CloseHandle(file);
        return 1;
    }
    lesson::fileEvent("map", "mapped.txt", "将文件范围映射到地址空间", {}, {0, 5, 5, 5, {view, 5}});
    const std::size_t index = 2;
    if (index < 5)
        lesson::fileEvent("read", "mapped.txt", "从映射视图取字节", {{"起始偏移", "0"}, {"映射字节数", "5"},
            {"下标", lesson::number(index)}, {"读到的字符", std::string(1, view[index])}},
            {static_cast<long long>(index), 1, 1, 5, {view + index, 1}}, false, "映射视图");
    else
        lesson::step("下标在视图外", {{"下标", lesson::number(index)}});
    const BOOL unmapped = UnmapViewOfFile(view);
    const BOOL mapClosed = CloseHandle(mapping);
    const BOOL fileClosed = CloseHandle(file);
    lesson::fileEvent("close", "mapped.txt", "解除映射，再关闭映射与文件句柄",
                      {{"解除映射", lesson::yes(unmapped)}}, {}, !(unmapped && mapClosed && fileClosed));
    return unmapped && mapClosed && fileClosed ? 0 : 1;
#else
    lesson::step("本实验使用 Windows 文件映射", {{"平台", "Windows"}});
#endif
}
