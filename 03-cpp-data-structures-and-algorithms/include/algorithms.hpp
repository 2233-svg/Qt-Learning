#pragma once

#include <cstddef>
#include <functional>
#include <vector>

namespace dsa {

inline std::size_t linear_search(const std::vector<int>& values, int key)
{
    for (std::size_t index = 0; index < values.size(); ++index)
        if (values[index] == key)
            return index;
    return values.size();
}

inline std::size_t binary_search_index(const std::vector<int>& values, int key)
{
    std::size_t first = 0;
    std::size_t last = values.size();
    while (first < last) {
        const std::size_t middle = first + (last - first) / 2;
        if (values[middle] < key)
            first = middle + 1;
        else
            last = middle;
    }
    return first < values.size() && values[first] == key ? first : values.size();
}

template <typename T, typename Compare = std::less<>>
void stable_merge_sort(std::vector<T>& values, Compare compare = {})
{
    if (values.size() < 2)
        return;
    std::vector<T> buffer(values.size());
    auto sort = [&](auto&& self, std::size_t first, std::size_t last) -> void {
        if (last - first < 2)
            return;
        const std::size_t middle = first + (last - first) / 2;
        self(self, first, middle);
        self(self, middle, last);
        std::size_t left = first;
        std::size_t right = middle;
        std::size_t output = first;
        while (left < middle && right < last) {
            if (compare(values[right], values[left]))
                buffer[output++] = values[right++];
            else
                buffer[output++] = values[left++];
        }
        while (left < middle)
            buffer[output++] = values[left++];
        while (right < last)
            buffer[output++] = values[right++];
        for (std::size_t index = first; index < last; ++index)
            values[index] = buffer[index];
    };
    sort(sort, 0, values.size());
}

} // namespace dsa
