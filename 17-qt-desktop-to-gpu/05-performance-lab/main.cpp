#include "course.hpp"
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <string>
#include <vector>

volatile std::uint64_t measured_sink = 0; // 仅用于让测量结果被使用，不表示线程同步。
std::uint64_t rows(const std::vector<unsigned>& data, std::size_t n)
{
    std::uint64_t sum = 0;
    for (std::size_t y = 0; y != n; ++y) for (std::size_t x = 0; x != n; ++x) sum += data[y * n + x];
    return sum;
}
std::uint64_t columns(const std::vector<unsigned>& data, std::size_t n)
{
    std::uint64_t sum = 0;
    for (std::size_t x = 0; x != n; ++x) for (std::size_t y = 0; y != n; ++y) sum += data[y * n + x];
    return sum;
}
template<class F> long long median_us(F action)
{
    measured_sink = action();
    std::vector<long long> samples;
    for (int repeat = 0; repeat != 7; ++repeat) {
        const auto begin = std::chrono::steady_clock::now();
        measured_sink = action();
        samples.push_back(std::chrono::duration_cast<std::chrono::microseconds>(std::chrono::steady_clock::now() - begin).count());
    }
    std::sort(samples.begin(), samples.end());
    return samples[samples.size() / 2];
}
int main(int argc, char** argv)
{
    return course::run("[05] 正确性先于快慢：行优先矩阵的两种遍历", [&] {
        const bool quick = argc == 2 && std::string(argv[1]) == "--self-test";
        course::require(argc == 1 || quick, "usage: path05_performance [--self-test]");
        const std::size_t n = quick ? 64 : 1024;
        std::vector<unsigned> data(n * n);
        for (std::size_t i = 0; i != data.size(); ++i) data[i] = static_cast<unsigned>(i % 97);
        const auto expected = rows(data, n);
        course::expect(columns(data, n), expected, "两种遍历的结果必须相同");
        std::cout << "N=" << n << " repeats=7 row_us=" << median_us([&] { return rows(data, n); })
                  << " column_us=" << median_us([&] { return columns(data, n); }) << '\n';
#ifdef NDEBUG
        std::cout << "Release：比较同一机器、编译器、数据集下的多次结果，不硬编码谁更快。\n";
#else
        std::cout << "Debug：用于验证行为；切 Release 再研究性能。\n";
#endif
    });
}
