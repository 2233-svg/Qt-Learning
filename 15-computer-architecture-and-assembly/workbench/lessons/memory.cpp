#include "lesson_trace.hpp"
#include <cstdint>
#include <cstring>

int main()
{
    const std::uint32_t value = 0x01020304u;
    unsigned char bytes[sizeof(value)]{};
    std::memcpy(bytes, &value, sizeof(value));
    std::vector<int> snapshot;
    for (const auto byte : bytes) {
        snapshot.push_back(byte);
        trace::array(snapshot, static_cast<int>(snapshot.size()) - 1, -1, "按内存顺序读取");
    }
}
