#include "demos.hpp"

#include <iostream>
#include <string>

#ifdef _WIN32
#define NOMINMAX
#include <windows.h>
#else
#include <cerrno>
#include <cstring>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>
#endif

int run_child_demo() {
    std::cout << "来自子进程：PID=";
#ifdef _WIN32
    std::cout << GetCurrentProcessId();
#else
    std::cout << static_cast<long long>(getpid());
#endif
    std::cout << ", 父进程已启动我并通过管道接收这行文字。\n" << std::flush;
    return 0;
}

int run_process_demo(const char* executable) {
    std::cout << "\n[process] 创建子进程、重定向标准输出、等待退出\n";
#ifdef _WIN32
    (void)executable;
    SECURITY_ATTRIBUTES security{sizeof(SECURITY_ATTRIBUTES), nullptr, TRUE};
    HANDLE read_pipe = nullptr, write_pipe = nullptr;
    if (!CreatePipe(&read_pipe, &write_pipe, &security, 0)) {
        std::cerr << "CreatePipe 失败: " << GetLastError() << '\n'; return 1;
    }
    SetHandleInformation(read_pipe, HANDLE_FLAG_INHERIT, 0);
    STARTUPINFOW startup{};
    startup.cb = sizeof(startup);
    startup.dwFlags = STARTF_USESTDHANDLES;
    startup.hStdOutput = write_pipe;
    startup.hStdError = write_pipe;
    startup.hStdInput = GetStdHandle(STD_INPUT_HANDLE);
    PROCESS_INFORMATION process{};
    std::wstring command = L"\"";
    // GetModuleFileNameW avoids code-page problems in a non-ASCII project path.
    wchar_t path[32768]{};
    const DWORD length = GetModuleFileNameW(nullptr, path, static_cast<DWORD>(std::size(path)));
    if (length == 0 || length >= std::size(path)) {
        CloseHandle(read_pipe); CloseHandle(write_pipe);
        std::cerr << "GetModuleFileNameW 失败\n"; return 1;
    }
    command += path; command += L"\" --child";
    const BOOL created = CreateProcessW(nullptr, command.data(), nullptr, nullptr, TRUE,
        CREATE_NO_WINDOW, nullptr, nullptr, &startup, &process);
    CloseHandle(write_pipe);
    if (!created) {
        CloseHandle(read_pipe); std::cerr << "CreateProcessW 失败: " << GetLastError() << '\n'; return 1;
    }
    char buffer[256]; DWORD bytes = 0;
    while (ReadFile(read_pipe, buffer, sizeof(buffer), &bytes, nullptr) && bytes > 0)
        std::cout.write(buffer, static_cast<std::streamsize>(bytes));
    CloseHandle(read_pipe);
    WaitForSingleObject(process.hProcess, INFINITE);
    DWORD exit_code = 1; GetExitCodeProcess(process.hProcess, &exit_code);
    CloseHandle(process.hThread); CloseHandle(process.hProcess);
    std::cout << "父进程：子进程退出码=" << exit_code << '\n';
    return static_cast<int>(exit_code);
#else
    int pipefd[2];
    if (pipe(pipefd) == -1) { std::cerr << "pipe: " << std::strerror(errno) << '\n'; return 1; }
    const pid_t child = fork();
    if (child == -1) {
        std::cerr << "fork: " << std::strerror(errno) << '\n'; close(pipefd[0]); close(pipefd[1]); return 1;
    }
    if (child == 0) {
        close(pipefd[0]);
        if (dup2(pipefd[1], STDOUT_FILENO) == -1) _exit(126);
        close(pipefd[1]);
        execl(executable, executable, "--child", static_cast<char*>(nullptr));
        std::cerr << "exec: " << std::strerror(errno) << '\n'; _exit(127);
    }
    close(pipefd[1]);
    char buffer[256]; ssize_t bytes;
    while ((bytes = read(pipefd[0], buffer, sizeof(buffer))) > 0)
        std::cout.write(buffer, static_cast<std::streamsize>(bytes));
    close(pipefd[0]);
    int status = 0;
    if (waitpid(child, &status, 0) == -1) { std::cerr << "waitpid: " << std::strerror(errno) << '\n'; return 1; }
    const int exit_code = WIFEXITED(status) ? WEXITSTATUS(status) : 128;
    std::cout << "父进程：子进程退出码=" << exit_code << '\n';
    return exit_code;
#endif
}
