#pragma once
#include "../../common/lab.hpp"
#include <mutex>
#include <thread>

namespace practice11 {
// 11.13（文章总结补充）：两个 std::thread 各将 mutex 保护的计数器加 1000 次。
inline int threaded_count() { throw lab::Pending(); }
}
