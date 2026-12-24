#include "lesson_trace.hpp"
#include "game/fixed_step.hpp"

int main()
{
    game::FixedStep simulation;
    double distance = 0;
    double time = 0;
    std::vector<std::pair<double, double>> path{{0, 0}};
    for (const double elapsed : {0.01, 0.04, 0.02}) {
        const int updates = simulation.advance(elapsed, [&](double dt) { distance += 60 * dt; });
        time += elapsed;
        path.emplace_back(time, distance);
        lesson::step("一帧渲染间隔", {{"真实间隔 (秒)", std::to_string(elapsed)},
            {"逻辑更新次数", lesson::number(updates)}, {"累计位移", std::to_string(distance)}});
        lesson::plot("渲染时刻与累计位移", path);
    }
}
