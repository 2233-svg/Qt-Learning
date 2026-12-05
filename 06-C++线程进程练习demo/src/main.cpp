#include "demos.hpp"
#include "../../common/console_utf8.hpp"

#include <iostream>
#include <string>

namespace {
void print_help() {
    std::cout << R"(C++线程与进程练习 demo

用法: concurrency_demo <命令>
  list          列出全部练习
  thread        创建线程、传参、join
  sync          互斥锁与原子变量
  cv            条件变量：生产者与消费者
  future        async、future 与异常传递
  jthread       C++20 协作式停止
  pool          固定大小线程池
  process       创建子进程并通过管道读取输出
  all           依次运行所有练习
  help          显示帮助
)";
}
}

int main(int argc, char** argv) {
    console_utf8::configure();
    if (argc == 2 && std::string(argv[1]) == "--child") return run_child_demo();
    if (argc < 2 || std::string(argv[1]) == "help") { print_help(); return 0; }
    const std::string command = argv[1];
    if (command == "list") { print_help(); return 0; }
    if (command == "process") return run_process_demo(argv[0]);
    if (command == "all") {
        for (const char* name : {"thread", "sync", "cv", "future", "jthread", "pool"})
            run_threads_demo(name);
        return run_process_demo(argv[0]);
    }
    run_threads_demo(argv[1]);
    return 0;
}
