#include "lesson_trace.hpp"

int main()
{
    const unsigned value = @NODE_VALUE@;
    std::vector<int> bits(8);
    for (int index = 0; index < 8; ++index) {
        bits[index] = (value >> index) & 1u;
        trace::array(bits, index, -1, "第 " + std::to_string(index)
            + " 位：右移后与 1 做按位与，得到 " + std::to_string(bits[index]));
    }
}
