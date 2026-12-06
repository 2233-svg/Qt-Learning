#include "demo_support.hpp"
#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <vector>

class Cache {
    struct Line { bool valid = false; std::size_t tag = 0; std::uint64_t used = 0; };
    std::vector<std::vector<Line>> sets_;
    std::size_t block_bytes_;
    std::uint64_t clock_ = 0;
public:
    Cache(std::size_t sets, std::size_t ways, std::size_t block_bytes)
        : sets_(sets, std::vector<Line>(ways)), block_bytes_(block_bytes)
    { lesson::require(sets && ways && block_bytes, "缓存参数不能为零"); }
    bool touch(std::size_t address)
    {
        ++clock_;
        const auto block = address / block_bytes_;
        auto& set = sets_[block % sets_.size()];
        const auto tag = block / sets_.size();
        for (auto& line : set) {
            if (line.valid && line.tag == tag) { line.used = clock_; return true; }
        }
        auto victim = std::find_if(set.begin(), set.end(), [](const Line& line) { return !line.valid; });
        if (victim == set.end()) victim = std::min_element(set.begin(), set.end(),
            [](const Line& a, const Line& b) { return a.used < b.used; });
        *victim = {true, tag, clock_};
        return false;
    }
};
int main()
{
    return lesson::run("07", "缓存映射与局部性", "用相同 64 字节容量比较顺序访问和同组地址冲突", [] {
        Cache sequential(4, 1, 16);
        unsigned hits = 0;
        for (std::size_t address = 0; address != 64; ++address) hits += sequential.touch(address);
        lesson::expect(hits, 60u, "顺序读 64 字节的命中数");
        lesson::expect(64u - hits, 4u, "每 16 字节块第一次访问的失效数");
        Cache direct(4, 1, 16);
        Cache two_way(2, 2, 16);
        unsigned direct_hits = 0;
        unsigned associative_hits = 0;
        for (const std::size_t address : {0u, 64u, 0u, 64u, 0u, 64u}) {
            const bool d = direct.touch(address);
            const bool a = two_way.touch(address);
            direct_hits += d;
            associative_hits += a;
            std::cout << "地址=" << address << "，直接映射=" << (d ? "HIT" : "MISS")
                      << "，两路组相联=" << (a ? "HIT" : "MISS") << '\n';
        }
        lesson::expect(direct_hits, 0u, "同组轮流访问的直接映射命中数");
        lesson::expect(associative_hits, 4u, "两路组相联命中数");
        std::cout << "这里统计确定的模型命中次数，没有把一次 wall-clock 测量当作真实缓存结论。\n";
    });
}
