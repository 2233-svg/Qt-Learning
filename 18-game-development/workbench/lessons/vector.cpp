#include "lesson_trace.hpp"
#include "game/math.hpp"

int main()
{
    game::Vec2 position{1, 2};
    const game::Vec2 move{3, -1};
    lesson::step("移动前", {{"x", std::to_string(position.x)}, {"y", std::to_string(position.y)}});
    position = position + move;
    lesson::step("移动后", {{"x", std::to_string(position.x)}, {"y", std::to_string(position.y)}});
}
