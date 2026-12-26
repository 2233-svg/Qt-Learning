#include "retry.hpp"

using namespace workplace;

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
