#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Marker {
    Marker() { lesson::step("构造", {}); }
    ~Marker() { lesson::step("析构", {}); }
};

int main()
{
    Marker{};
    lesson::step("下一条语句", {});
}
