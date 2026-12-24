#include "trace_api.hpp"
#include <string>
#include <vector>

int main()
{
    constexpr int capacity = 5;
    std::vector<std::string> slots(capacity, "空");
    const int first = 2 % capacity;
    slots[first] = "2";
    trace::hashTable(slots, first, "先写入键 2");

    int second = 7 % capacity;
    trace::hashTable(slots, second, "键 7 到达已占用的槽位");
    // 这个小例子只发生一次冲突，后面的完整练习会连续探测。
    if (slots[second] != "空")
        second = (second + 1) % capacity;
    slots[second] = "7";
    trace::hashTable(slots, second, "把键 7 放入下一槽");
}
