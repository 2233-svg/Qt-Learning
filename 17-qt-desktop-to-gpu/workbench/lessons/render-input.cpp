#include "lesson_trace.hpp"

int main()
{
    std::vector<std::pair<double, double>> points{{-5, 0}, {0, 5}, {5, 0}, {-5, 0}};
    const std::array<double, 4> axes{-10, 10, -2, 7};
    lesson::plot("输入的三角形顶点", points, axes);
    const int offset = 2;
    for (auto& [x, y] : points) x += offset;
    lesson::plot("顶点经过一次水平平移", points, axes);
}
