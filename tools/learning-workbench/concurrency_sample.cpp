#include "concurrency_sample.hpp"

#ifdef Q_OS_WIN
#include <QHash>
#include <QSet>
#include <qt_windows.h>
#include <tlhelp32.h>
#include <psapi.h>
#include <algorithm>

namespace {
quint64 ticks(const FILETIME& time)
{
    return (static_cast<quint64>(time.dwHighDateTime) << 32) | time.dwLowDateTime;
}
}
#endif

ConcurrencySample sampleConcurrency(qint64 rootPid, qint64 elapsedMs, const ConcurrencySample* previous)
{
    ConcurrencySample sample{elapsedMs, {}};
#ifdef Q_OS_WIN
    if (rootPid <= 0)
        return sample;

    const auto processSnapshot = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if (processSnapshot == INVALID_HANDLE_VALUE)
        return sample;
    QList<SampledProcess> candidates;
    PROCESSENTRY32W process{};
    process.dwSize = sizeof(process);
    if (Process32FirstW(processSnapshot, &process)) {
        do {
            const auto name = QString::fromWCharArray(process.szExeFile);
            const bool consoleHost = name.compare(QStringLiteral("conhost.exe"), Qt::CaseInsensitive) == 0
                                  || name.compare(QStringLiteral("OpenConsole.exe"), Qt::CaseInsensitive) == 0;
            // Windows can create a console host for a console program even with no visible window.
            if (!consoleHost || process.th32ProcessID == rootPid)
                candidates.append({process.th32ProcessID, process.th32ParentProcessID, name});
        } while (Process32NextW(processSnapshot, &process));
    }
    CloseHandle(processSnapshot);

    QSet<qint64> included{rootPid};
    qsizetype count;
    do {
        count = included.size();
        for (const auto& candidate : candidates) {
            if (included.contains(candidate.parent))
                included.insert(candidate.pid);
        }
    } while (included.size() != count);

    QHash<qint64, QList<qint64>> threads;
    const auto threadSnapshot = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
    if (threadSnapshot != INVALID_HANDLE_VALUE) {
        THREADENTRY32 thread{};
        thread.dwSize = sizeof(thread);
        if (Thread32First(threadSnapshot, &thread)) {
            do {
                if (included.contains(thread.th32OwnerProcessID))
                    threads[thread.th32OwnerProcessID].append(thread.th32ThreadID);
                thread.dwSize = sizeof(thread);
            } while (Thread32Next(threadSnapshot, &thread));
        }
        CloseHandle(threadSnapshot);
    }

    const auto logicalProcessors = qMax<DWORD>(1, GetActiveProcessorCount(ALL_PROCESSOR_GROUPS));
    for (auto& candidate : candidates) {
        if (!included.contains(candidate.pid))
            continue;
        candidate.threads = threads.take(candidate.pid);
        const auto handle = OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE, static_cast<DWORD>(candidate.pid));
        if (handle) {
            PROCESS_MEMORY_COUNTERS memory{};
            memory.cb = sizeof(memory);
            if (GetProcessMemoryInfo(handle, &memory, sizeof(memory)))
                candidate.workingSet = memory.WorkingSetSize;

            FILETIME created{}, exited{}, kernel{}, user{};
            if (GetProcessTimes(handle, &created, &exited, &kernel, &user)) {
                candidate.created = ticks(created);
                candidate.cpuTime = ticks(kernel) + ticks(user);
                if (previous && elapsedMs > previous->elapsedMs) {
                    const auto prior = std::ranges::find(previous->processes, candidate.pid, &SampledProcess::pid);
                    if (prior != previous->processes.cend() && prior->created == candidate.created
                        && candidate.cpuTime >= prior->cpuTime) {
                        const double capacity = (elapsedMs - previous->elapsedMs) * 10000.0 * logicalProcessors;
                        candidate.cpuPercent = qBound(0.0, (candidate.cpuTime - prior->cpuTime) * 100.0 / capacity, 100.0);
                    }
                }
            }
            CloseHandle(handle);
        }
        sample.processes.append(std::move(candidate));
    }
#else
    Q_UNUSED(rootPid);
    Q_UNUSED(previous);
#endif
    return sample;
}
