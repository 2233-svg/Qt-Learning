#include "lesson_trace.hpp"

#include <filesystem>
#include <fstream>

bool save(const char* path, const char* content)
{
    std::ofstream file(path);
    file << content << '\n';
    file.close();
    return bool(file);
}

int main()
{
    const char* target = "settings.txt";
    const char* temporary = "settings.tmp";
    if (!save(target, "旧配置") || !save(temporary, "新配置"))
        return 1;
    lesson::step("新内容先写到临时文件", {{"正式文件", target}, {"临时文件", temporary}});
    const bool failBeforeReplace = false;
    if (failBeforeReplace) {
        lesson::step("模拟替换前失败", {{"下一动作", "停止提交"}});
    } else {
        std::error_code error;
        std::filesystem::rename(temporary, target, error);
        lesson::check(!error, "尝试用临时文件替换正式文件",
            {{"替换成功", lesson::yes(!error)}, {"系统错误码", lesson::number(error.value())}});
        if (error)
            return 1;
    }
    std::ifstream file(target);
    std::string content;
    if (!std::getline(file, content))
        return 1;
    lesson::step("重新读取正式文件", {{"当前内容", content}});
}
