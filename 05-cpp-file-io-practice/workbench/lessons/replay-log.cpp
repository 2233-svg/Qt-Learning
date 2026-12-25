#include "file_trace.hpp"

#include <fstream>
#include <map>
#include <sstream>

int main()
{
    // 教学日志约定：换行符标记一条记录写完。真实存储还需校验长度和校验码。
    const bool completeLastLine = false;
    std::ofstream seed("operations.log", std::ios::binary);
    seed << "stock 10\nstock 20\nstock 3";
    if (completeLastLine)
        seed << '\n';
    seed.close();
    if (!seed)
        return 1;

    std::map<std::string, int> state;
    std::ifstream input("operations.log", std::ios::binary);
    for (std::string line; std::getline(input, line);) {
        if (input.eof()) {
            lesson::fileEvent("verify", "operations.log", "未完成的尾部不重放", {{"尾部内容", line}});
            break;
        }
        std::istringstream record(line);
        std::string key;
        int value = 0;
        if (!(record >> key >> value) || !(record >> std::ws).eof()) {
            lesson::check(false, "完整记录格式错误，停止重放", {{"记录", line}});
            return 1;
        }
        state[key] = value;
        lesson::fileEvent("read", "operations.log", "应用一条完整记录", {{"键", key}, {"现在的值", lesson::number(value)}});
    }
    const auto stock = state.find("stock");
    lesson::step("恢复结果", {{"stock", stock == state.end() ? "无记录" : lesson::number(stock->second)}});
    return input.eof() && !input.bad() ? 0 : 1;
}
