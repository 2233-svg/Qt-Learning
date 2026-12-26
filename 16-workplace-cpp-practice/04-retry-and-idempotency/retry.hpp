#pragma once

#include "work_support.hpp"
#include <algorithm>
#include <functional>
#include <map>
#include <string>

namespace workplace {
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
inline Outcome call_with_budget(Service& service, const std::string& key, unsigned max_attempts,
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
} // namespace workplace
