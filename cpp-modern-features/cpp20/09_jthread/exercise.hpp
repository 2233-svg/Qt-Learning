#pragma once
#include "../../common/lab.hpp"
#include <atomic>
#include <condition_variable>
#include <mutex>
#include <thread>

namespace practice20 {
// 20.09：jthread + stop_token + condition_variable_any，验证 request_stop 后观察到停止且自动 join。
inline bool cooperative_stop() { throw lab::Pending(); }
}
