#pragma once

#include "lesson_trace.hpp"

#if !defined(_WIN32)
#include <pthread.h>
#include <unistd.h>
#ifdef __linux__
#include <sys/syscall.h>
#endif
#endif

namespace lesson {
namespace detail {
inline long long processId()
{
#ifdef _WIN32
    return GetCurrentProcessId();
#else
    return getpid();
#endif
}

inline long long threadId()
{
#ifdef _WIN32
    return GetCurrentThreadId();
#elif defined(__linux__)
    return syscall(SYS_gettid);
#elif defined(__APPLE__)
    std::uint64_t id = 0;
    pthread_threadid_np(nullptr, &id);
    return static_cast<long long>(id);
#else
    return 0;
#endif
}

} // namespace detail

inline void threadEvent(const std::string& name, const std::string& state, const std::string& message,
                        std::initializer_list<std::pair<std::string, std::string>> values = {},
                        bool failed = false,
                        std::source_location source = std::source_location::current())
{
    const auto fields = ",\"pid\":" + number(detail::processId()) + ",\"tid\":" + number(detail::threadId())
        + ",\"actor\":\"" + trace::escapeJson(name) + "\",\"state\":\"" + trace::escapeJson(state) + '"';
    detail::publishValues(message, values, source, failed, fields);
}

// A parent reports the exit status only after it has reaped the child.
inline void childExited(long long childPid, int exitCode, bool normalExit, const std::string& output,
                        std::source_location source = std::source_location::current())
{
    const auto fields = ",\"pid\":" + number(childPid) + ",\"exitCode\":" + number(exitCode)
        + ",\"crashed\":" + (normalExit ? "false" : "true");
    detail::publishValues("父进程取到管道输出与退出码",
                          {{"输出", output}, {"退出码", number(exitCode)}}, source, false, fields);
}
} // namespace lesson
