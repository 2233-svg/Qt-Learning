#include "work_support.hpp"
#include <cstddef>
#include <string>
#include <vector>

struct Job { bool completed; };

std::size_t legacy_summary(const std::vector<Job>& jobs)
{
    std::size_t completed = 0;
    // 故意保留的复现样本：<= 比合法下标多走一次；at() 抛异常，不制造越界未定义行为。
    for (std::size_t index = 0; index <= jobs.size(); ++index) {
        std::cout << "visit index=" << index << " count=" << jobs.size() << '\n';
        completed += jobs.at(index).completed;
    }
    return completed;
}

std::size_t safe_summary(const std::vector<Job>& jobs)
{
    std::size_t completed = 0;
    for (const auto& job : jobs) completed += job.completed;
    return completed;
}

int main(int argc, char** argv)
{
    console_utf8::configure();
    const std::string mode = argc == 1 ? "--fixed" : argv[1];
    if (argc > 2 || (mode != "--fixed" && mode != "--empty" && mode != "--bug")) {
        std::cerr << "usage: work01_triage [--fixed | --empty | --bug]\n";
        return 64;
    }
    const std::vector<Job> jobs = mode == "--empty" ? std::vector<Job>{}
                                                      : std::vector<Job>{{true}, {false}, {true}};
    std::cout << "[01] 缺陷复现：mode=" << mode << " input_count=" << jobs.size() << '\n';
    try {
        const auto completed = mode == "--bug" ? legacy_summary(jobs) : safe_summary(jobs);
        std::cout << "completed=" << completed << '\n';
        work::require(completed == (jobs.empty() ? 0u : 2u), "统计结果错误");
        std::cout << "PASS\n";
        return 0;
    } catch (const std::out_of_range&) {
        const std::string diagnostic = "[E_RANGE] summary input_count=" + std::to_string(jobs.size())
                                      + "；在 legacy_summary 的 at(index) 处查看调用栈。\n";
        std::cerr << diagnostic;
        return 2;
    } catch (const std::exception& error) {
        std::cerr << "[E_INTERNAL] " << error.what() << '\n';
        return 1;
    }
}
