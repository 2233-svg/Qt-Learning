#pragma once

#include "trace_api.hpp"

#include <optional>
#include <stdexcept>

namespace ring_queue_exercise {

template <typename T>
class RingQueue {
public:
    explicit RingQueue(std::size_t capacity) : slots_(capacity)
    {
        if (capacity == 0)
            throw std::invalid_argument("capacity must be positive");
    }

    void push(T value)
    {
        if (size_ == slots_.size())
            throw std::overflow_error("queue is full");
        slots_[(head_ + size_) % slots_.size()].emplace(std::move(value));
        ++size_;
    }

    const T& front() const
    {
        if (size_ == 0)
            throw std::underflow_error("queue is empty");
        return *slots_[head_];
    }

    T pop()
    {
        if (size_ == 0)
            throw std::underflow_error("queue is empty");
        T value = std::move(*slots_[head_]);
        slots_[head_].reset();
        head_ = (head_ + 1) % slots_.size();
        --size_;
        return value;
    }

    std::size_t head() const { return head_; }
    std::size_t size() const { return size_; }
    const std::vector<std::optional<T>>& slots() const { return slots_; }

private:
    std::vector<std::optional<T>> slots_;
    std::size_t head_ = 0;
    std::size_t size_ = 0;
};

inline void show(const RingQueue<int>& queue, const std::string& message,
                 std::source_location source = std::source_location::current())
{
    std::vector<int> values;
    for (const auto& slot : queue.slots())
        values.push_back(slot.value_or(0));
    trace::ringQueue(values, static_cast<int>(queue.head()),
                     static_cast<int>(queue.size()), -1, message, source);
}

} // namespace ring_queue_exercise
