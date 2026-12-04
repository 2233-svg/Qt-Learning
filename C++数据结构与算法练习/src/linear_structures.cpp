#include "demos.hpp"

#include "check.hpp"
#include <iostream>
#include <queue>
#include <stack>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {
template<class T> class RingQueue {
public:
    explicit RingQueue(std::size_t capacity) : data_(capacity) {
        if (capacity == 0) throw std::invalid_argument("capacity must be positive");
    }
    bool push(T value) {
        if (size_ == data_.size()) return false;
        data_[(head_ + size_) % data_.size()] = std::move(value); ++size_; return true;
    }
    bool pop(T& value) {
        if (size_ == 0) return false;
        value = std::move(data_[head_]); head_ = (head_ + 1) % data_.size(); --size_; return true;
    }
    std::size_t size() const { return size_; }
private:
    std::vector<T> data_; std::size_t head_ = 0, size_ = 0;
};
void run(std::ostream& out) {
    std::stack<char> brackets;
    for (char c : std::string("([]{})")) {
        if (c == '(' || c == '[' || c == '{') brackets.push(c);
        else { CHECK(!brackets.empty()); brackets.pop(); }
    }
    CHECK(brackets.empty()); // 栈：后进先出
    RingQueue<int> q(2); int value = 0;
    CHECK(q.push(10) && q.push(20) && !q.push(30));
    CHECK(q.pop(value) && value == 10 && q.push(30)); // 环形复用已释放槽位
    CHECK(q.pop(value) && value == 20 && q.pop(value) && value == 30);
    out << "栈与环形队列：括号栈、容量限制、队列绕回用例通过。\n";
}
}
namespace dsa { void demo_linear(std::ostream& out) { run(out); } }
