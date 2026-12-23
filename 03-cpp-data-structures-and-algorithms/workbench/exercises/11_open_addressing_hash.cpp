#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <string>
#include <utility>
#include <vector>

int main()
{
    std::vector<std::string> keys(5);
    std::vector<int> values(5, 0);
    int size = 0;
    auto display = [&] {
        std::vector<std::string> labels(keys.size(), "空");
        for (std::size_t index = 0; index < keys.size(); ++index) {
            if (!keys[index].empty())
                labels[index] = keys[index] + "=" + std::to_string(values[index]);
        }
        return labels;
    };
    auto hash = [](const std::string& key, std::size_t capacity) {
        unsigned int sum = 0;
        for (const unsigned char character : key)
            sum += character;
        return static_cast<std::size_t>(sum) % capacity;
    };

    trace::hashTable(display(), -1, "空槽表示尚未占用，冲突时向后线性探测");
    const std::vector<std::pair<std::string, int>> entries{
        {"A", 10}, {"F", 20}, {"K", 30}, {"B", 40}, {"G", 50}, {"C", 60}
    };

    for (const auto& [key, value] : entries) {
        if ((size + 1) * 10 >= static_cast<int>(keys.size()) * 7) {
            const auto oldKeys = keys;
            const auto oldValues = values;
            keys.assign(keys.size() * 2, "");
            values.assign(values.size() * 2, 0);
            for (std::size_t index = 0; index < oldKeys.size(); ++index) {
                if (oldKeys[index].empty())
                    continue;
                std::size_t slot = hash(oldKeys[index], keys.size());
                while (!keys[slot].empty())
                    slot = (slot + 1) % keys.size();
                keys[slot] = oldKeys[index];
                values[slot] = oldValues[index];
            }
            trace::hashTable(display(), -1, "负载率达到阈值，扩容并重新散列");
        }

        std::size_t slot = hash(key, keys.size());
        while (!keys[slot].empty() && keys[slot] != key) {
            trace::hashTable(display(), static_cast<int>(slot),
                             "发生冲突，检查下一个槽位");
            slot = (slot + 1) % keys.size();
        }
        if (keys[slot].empty())
            ++size;
        keys[slot] = key;
        values[slot] = value;
        trace::hashTable(display(), static_cast<int>(slot),
                         "写入 " + key + "=" + std::to_string(value));
    }

    const std::string lookup = "K";
    std::size_t slot = hash(lookup, keys.size());
    while (!keys[slot].empty() && keys[slot] != lookup) {
        trace::hashTable(display(), static_cast<int>(slot), "查找遇到冲突，继续探测");
        slot = (slot + 1) % keys.size();
    }
    trace::hashTable(display(), static_cast<int>(slot),
                     keys[slot] == lookup ? "找到 K=" + std::to_string(values[slot])
                                          : "未找到目标键");
}
