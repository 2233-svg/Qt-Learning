#include "lesson_trace.hpp"

int main()
{
    const unsigned value = 5;
    std::vector<int> bits(8);
    for (int index = 0; index < 8; ++index) {
        bits[index] = (value >> index) & 1u;
        trace::array(bits, index, -1, "从最低位开始提取");
    }
}
