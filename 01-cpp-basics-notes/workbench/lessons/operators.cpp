#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Points {
    int count;

    Points operator+(const Points& right) const
    {
        return {count + right.count};
    }
};

int main()
{
    const Points alice{3}, bob{4};
    const Points combined = alice + bob;
    lesson::step("检查新对象", {{"alice", lesson::number(alice.count)},
        {"bob", lesson::number(bob.count)}, {"combined", lesson::number(combined.count)}});
}
