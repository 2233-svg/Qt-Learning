#include "game/check.hpp"
#include "game/pool.hpp"
#include <chrono>
#include <memory>
#include <string_view>

struct Particle { double x = 0, velocity = 1; };
int main(int argc, char** argv) {
    const bool benchmark = argc > 1 && std::string_view(argv[1]) == "--benchmark";
    return game::run("06 bounded pool and stale handles", [&] {
        using namespace game;
        Pool<Particle> pool(2);
        auto a = pool.spawn({0, 1}), b = pool.spawn({0, 2});
        check(a && b && !pool.spawn({}), "capacity bound");
        check(pool.release(*a) && !pool.release(*a), "double release");
        auto c = pool.spawn({10, 3});
        check(c && c->index == a->index && !pool.get(*a), "old handle cannot access reused slot");
        check(pool.get(*c)->x == 10 && pool.get(*b)->velocity == 2, "other slots survive");
        check(!pool.get({999, 0}), "invalid index");
        check(!Pool<Particle>(0).spawn({}), "zero capacity");
        if (!benchmark) return;
        // Identical spawn/update/despawn workloads. Timing is evidence, never a PASS criterion.
        constexpr int count = 1000;
        double heapSum = 0, poolSum = 0;
        auto measure = [](auto body) {
            auto start = std::chrono::steady_clock::now(); body();
            return std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now() - start).count();
        };
        std::vector<std::unique_ptr<Particle>> heap; heap.reserve(count);
        const double heapMs = measure([&] {
            for (int r = 0; r < 1000; ++r) {
                for (int i = 0; i < count; ++i) heap.push_back(std::make_unique<Particle>(Particle{double(i), 1}));
                for (auto& p : heap) { p->x += p->velocity; heapSum += p->x; }
                heap.clear();
            }
        });
        Pool<Particle> particles(count);
        std::vector<Handle> handles; handles.reserve(count);
        const double poolMs = measure([&] {
            for (int r = 0; r < 1000; ++r) {
                for (int i = 0; i < count; ++i) handles.push_back(*particles.spawn({double(i), 1}));
                for (auto h : handles) { auto* p = particles.get(h); p->x += p->velocity; poolSum += p->x; }
                for (auto h : handles) particles.release(h);
                handles.clear();
            }
        });
        check(almostEqual(heapSum, poolSum), "benchmark workloads differ");
        std::cout << "heap_ms=" << heapMs << " pool_ms=" << poolMs << " checksum=" << poolSum << '\n';
    });
}
