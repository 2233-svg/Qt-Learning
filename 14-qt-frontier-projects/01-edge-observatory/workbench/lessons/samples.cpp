#include "lesson_trace.hpp"

int main()
{
    std::vector<std::pair<double, double>> readings;
    for (const int value : {20, 21, 25, 22}) {
        readings.emplace_back(static_cast<double>(readings.size()), value);
        lesson::plot("随采样顺序观察传感器读数", readings);
    }
}
