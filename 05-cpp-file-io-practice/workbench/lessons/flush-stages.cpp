#include "file_trace.hpp"

int main()
{
#ifdef _WIN32
    const HANDLE file = CreateFileW(L"flush.txt", GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS,
                                    FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE)
        return 1;
    const char content[] = "42\n";
    DWORD written = 0;
    const bool accepted = WriteFile(file, content, sizeof(content) - 1, &written, nullptr)
        && written == sizeof(content) - 1;
    lesson::fileEvent("write", "flush.txt", "操作系统接受写入", {{"实际写入字节", lesson::number(written)}},
                      {0, sizeof(content) - 1, written, -1, {content, written}}, !accepted);
    const bool requestFlush = true;
    bool flushed = true;
    if (accepted && requestFlush) {
        flushed = FlushFileBuffers(file) != 0;
        const DWORD error = flushed ? ERROR_SUCCESS : GetLastError();
        lesson::fileEvent("flush", "flush.txt", "显式请求文件刷新",
            {{"API 返回成功", lesson::yes(flushed)}, {"错误码", lesson::number(error)}}, {}, !flushed);
    }
    const bool closed = CloseHandle(file) != 0;
    lesson::fileEvent("close", "flush.txt", "关闭文件句柄", {{"关闭成功", lesson::yes(closed)}}, {}, !closed);
    return accepted && flushed && closed ? 0 : 1;
#else
    lesson::step("本实验使用 Windows 文件刷新接口", {{"平台", "Windows"}});
#endif
}
