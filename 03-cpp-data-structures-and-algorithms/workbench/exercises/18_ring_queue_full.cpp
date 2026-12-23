#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <memory>
#include <optional>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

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
        const std::size_t tail = (head_ + size_) % slots_.size();
        slots_[tail].emplace(std::move(value));
        ++size_;
    }

    T& front()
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

    std::size_t size() const { return size_; }
    bool empty() const { return size_ == 0; }
    bool full() const { return size_ == slots_.size(); }

private:
    std::vector<std::optional<T>> slots_;
    std::size_t head_ = 0;
    std::size_t size_ = 0;
};

struct MoveOnly {
    explicit MoveOnly(int value) : data(std::make_unique<int>(value)) {}
    MoveOnly(MoveOnly&&) noexcept = default;
    MoveOnly& operator=(MoveOnly&&) noexcept = default;
    MoveOnly(const MoveOnly&) = delete;
    MoveOnly& operator=(const MoveOnly&) = delete;
    std::unique_ptr<int> data;
};

int main()
{
    RingQueue<int> queue(3);
    std::vector<int> slots(3, -1);
    std::size_t head = 0;
    auto publish = [&](int active, const std::string& message) {
        trace::ringQueue(slots, static_cast<int>(head),
                         static_cast<int>(queue.size()), active, message);
    };
    auto push = [&](int value) {
        queue.push(value);
        const std::size_t index = (head + queue.size() - 1) % slots.size();
        slots[index] = value;
        publish(static_cast<int>(index), "入队 " + std::to_string(value));
    };
    auto pop = [&] {
        const int index = static_cast<int>(head);
        const int value = queue.pop();
        slots[static_cast<std::size_t>(index)] = -1;
        head = (head + 1) % slots.size();
        publish(index, "出队 " + std::to_string(value));
    };

    publish(-1, "空队列的 front() 会抛出 underflow_error");
    try {
        (void)queue.front();
    } catch (const std::underflow_error&) {
        publish(-1, "空队列边界已检查，队列状态保持有效");
    }
    push(10);
    push(20);
    push(30);
    publish(0, "front() 返回队头 " + std::to_string(queue.front()));
    try {
        push(40);
    } catch (const std::overflow_error&) {
        publish(-1, "满队列的 push() 会抛出 overflow_error");
    }
    pop();
    push(40);
    pop();
    pop();
    pop();

    RingQueue<MoveOnly> moveOnlyQueue(1);
    moveOnlyQueue.push(MoveOnly(99));
    const MoveOnly item = moveOnlyQueue.pop();
    trace::emitMessage("支持不可复制、没有默认构造函数的元素，取出值 "
                       + std::to_string(*item.data));
}
