#pragma once
#include <coroutine>
#include <exception>
#include <utility>

namespace reference20 {
// 最小拥有型生成器：禁止复制，转移句柄，析构释放协程帧。
class Generator {
public:
    // 编译器通过 promise_type 连接协程函数和 Generator。这里用 current 保存 co_yield 交出的值。
    struct promise_type {
        int current = 0;
        std::exception_ptr error;
        // 协程创建时用 from_promise 取得控制句柄，并用它构造调用者收到的 Generator。
        Generator get_return_object() {
            return Generator{std::coroutine_handle<promise_type>::from_promise(*this)};
        }
        // initial_suspend 让函数体等到第一次 next() 才运行。final_suspend 保留协程帧，直到 Generator 销毁它。
        std::suspend_always initial_suspend() noexcept { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        // co_yield value 会调用 yield_value。先保存值，再通过 suspend_always 暂停。
        std::suspend_always yield_value(int value) noexcept { current = value; return {}; }
        // 执行到函数末尾时调用 return_void。若有未捕获异常，先存起来，之后在 next() 中重新抛出。
        void return_void() noexcept {}
        void unhandled_exception() noexcept { error = std::current_exception(); }
    };
private:
    std::coroutine_handle<promise_type> handle_;
    explicit Generator(std::coroutine_handle<promise_type> h) : handle_(h) {}
public:
    Generator(const Generator&) = delete;
    Generator& operator=(const Generator&) = delete;
    // exchange 取出旧句柄并将源句柄清空。移动后只有新对象负责 destroy()。
    Generator(Generator&& other) noexcept : handle_(std::exchange(other.handle_, {})) {}
    Generator& operator=(Generator&& other) noexcept {
        if (this != &other) {
            if (handle_) handle_.destroy();
            handle_ = std::exchange(other.handle_, {});
        }
        return *this;
    }
    ~Generator() { if (handle_) handle_.destroy(); }
    bool next() {
        // 空句柄或已结束的协程不能继续 resume。resume 返回时，协程要么交出了新值，要么已经结束。
        if (!handle_ || handle_.done()) return false;
        handle_.resume();
        if (handle_.promise().error) std::rethrow_exception(handle_.promise().error);
        return !handle_.done();
    }
    int value() const { return handle_.promise().current; } // 只在 next()==true 后读取。
};
}
