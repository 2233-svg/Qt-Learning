#include "work_support.hpp"
#include <algorithm>
#include <functional>
#include <map>
#include <string>

enum class Plan { timeout_after_apply, unavailable, invalid_input };
enum class Reply { success, timeout, unavailable, invalid_input };
class Service {
    Plan plan_;
    unsigned calls_ = 0;
    std::map<std::string, unsigned> accepted_;
public:
    unsigned writes = 0;
    explicit Service(Plan plan) : plan_(plan) {}
    Reply submit(const std::string& request_key)
    {
        ++calls_;
        if (plan_ == Plan::invalid_input) return Reply::invalid_input;
        if (plan_ == Plan::unavailable) return Reply::unavailable;
        if (accepted_.find(request_key) == accepted_.end()) accepted_[request_key] = ++writes;
        if (calls_ == 1) return Reply::timeout; // 服务已执行，响应丢失；客户端仅知道超时。
        return Reply::success;
    }
};
struct Outcome { bool success = false; unsigned attempts = 0; unsigned elapsed = 0; std::string reason; };
Outcome call_with_budget(Service& service, const std::string& key, unsigned max_attempts,
                         unsigned total_ms, const std::function<bool(unsigned)>& cancelled)
{
    work::require(max_attempts > 0 && max_attempts <= 8, "本例最多支持 8 次尝试");
    Outcome result;
    constexpr unsigned operation_ms = 2;
    for (unsigned attempt = 1; attempt <= max_attempts; ++attempt) {
        if (cancelled(result.elapsed)) { result.reason = "cancelled"; return result; }
        if (result.elapsed > total_ms || total_ms - result.elapsed < operation_ms) {
            result.reason = "deadline"; return result;
        }
        ++result.attempts;
        result.elapsed += operation_ms; // 伪时钟；不调用 sleep，也不访问真实网络。
        const auto reply = service.submit(key);
        std::cout << "attempt=" << attempt << " elapsed_ms=" << result.elapsed << '\n';
        if (reply == Reply::success) { result.success = true; result.reason = "success"; return result; }
        if (reply == Reply::invalid_input) { result.reason = "permanent_error"; return result; }
        if (attempt == max_attempts) { result.reason = "attempt_limit"; return result; }
        const unsigned backoff = 1u << std::min(attempt, 3u);
        const unsigned fixed_jitter = attempt % 2 == 0 ? 1u : 0u;
        const unsigned delay = backoff + fixed_jitter;
        if (total_ms - result.elapsed < delay + operation_ms) { result.reason = "deadline"; return result; }
        result.elapsed += delay;
    }
    return result;
}
int main()
{
    return work::run("[04] 有预算的重试、取消与幂等", [] {
        const auto never_cancel = [](unsigned) { return false; };
        Service service(Plan::timeout_after_apply);
        const auto good = call_with_budget(service, "stable-request-1", 3, 20, never_cancel);
        work::require(good.success, "瞬时失败后应恢复");
        work::expect(good.attempts, 2u, "成功前尝试次数");
        work::expect(good.elapsed, 6u, "2ms 操作+2ms 退避+2ms 操作");
        work::expect(service.writes, 1u, "相同幂等键的实际写入次数");
        Service naive(Plan::timeout_after_apply);
        (void)naive.submit("new-key-1"); (void)naive.submit("new-key-2");
        work::expect(naive.writes, 2u, "错误地每次更换键会重复写入");
        Service permanent(Plan::invalid_input);
        const auto bad = call_with_budget(permanent, "invalid", 3, 20, never_cancel);
        work::require(!bad.success && bad.reason == "permanent_error", "永久错误不应重试");
        work::expect(bad.attempts, 1u, "永久错误尝试次数");
        Service unavailable(Plan::unavailable);
        const auto exhausted = call_with_budget(unavailable, "retry-limit", 3, 20, never_cancel);
        work::require(!exhausted.success && exhausted.reason == "attempt_limit", "应遵守尝试上限");
        work::expect(exhausted.attempts, 3u, "失败重试上限");
        Service tight(Plan::unavailable);
        const auto deadline = call_with_budget(tight, "budget", 3, 3, never_cancel);
        work::require(deadline.reason == "deadline" && deadline.attempts == 1, "重试不能超出总预算");
        Service cancelled_service(Plan::timeout_after_apply);
        const auto cancelled = call_with_budget(cancelled_service, "cancel", 3, 20,
                                                [](unsigned now) { return now >= 4; });
        work::require(cancelled.reason == "cancelled" && cancelled.attempts == 1, "应在下一次尝试前响应取消");
        work::expect(cancelled_service.writes, 1u, "取消前服务可能已执行，不能据此认定没有副作用");
        std::cout << "deadline=" << deadline.reason << " cancelled=" << cancelled.reason
                  << " limit=" << exhausted.reason << "；时间均为可重复的模拟毫秒。\n";
    });
}
