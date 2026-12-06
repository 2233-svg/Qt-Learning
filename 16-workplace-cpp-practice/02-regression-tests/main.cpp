#include "work_support.hpp"
#include <charconv>
#include <optional>
#include <string>
#include <string_view>
#include <system_error>
#include <vector>

std::optional<unsigned> parse_job_id(std::string_view input)
{
    if (input.empty()) return std::nullopt;
    unsigned id = 0;
    const auto result = std::from_chars(input.data(), input.data() + input.size(), id);
    if (result.ec != std::errc{} || result.ptr != input.data() + input.size() || id < 1 || id > 1000)
        return std::nullopt;
    return id;
}
struct Case { const char* name; std::string input; std::optional<unsigned> expected; };
int main(int argc, char** argv)
{
    return work::run("[02] 回归测试：任务 ID 必须是完整的十进制数，范围 1..1000", [&] {
        std::string selection = "all";
        if (argc == 3 && std::string(argv[1]) == "--case") selection = argv[2];
        else work::require(argc == 1, "usage: work02_regression [--case name]");
        const std::vector<Case> cases{{"valid", "42", 42u}, {"minimum", "1", 1u},
            {"maximum", "1000", 1000u}, {"zero", "0", std::nullopt},
            {"negative", "-1", std::nullopt}, {"trailing", "42oops", std::nullopt},
            {"overflow", "99999999999999999999999", std::nullopt}, {"empty", "", std::nullopt}};
        unsigned executed = 0;
        for (const auto& test : cases) {
            if (selection != "all" && selection != test.name) continue;
            ++executed;
            const auto actual = parse_job_id(test.input);
            std::cout << "case=" << test.name << " input='" << test.input << "' actual="
                      << (actual ? std::to_string(*actual) : "rejected") << " expected="
                      << (test.expected ? std::to_string(*test.expected) : "rejected") << '\n';
            work::require(actual == test.expected, "输入校验回归失败");
        }
        work::require(executed != 0, "未知用例名称，未运行任何测试");
        std::cout << "executed=" << executed << '\n';
    });
}
