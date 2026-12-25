# C++ 线程与进程练习：从入门到进阶

从仓库根目录运行 `.\tools\build.ps1 -Practice concurrency -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-concurrency/Debug/Debug/concurrency_practice.exe`。

工作台现有 **8 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

这是一套可以逐步运行、阅读和改造的 C++20 小项目。示例先讲线程，再讲同步、任务抽象和线程池；进程部分演示创建子进程、管道通信和等待退出。Windows 使用 Win32 `CreateProcessW`，Linux/macOS 使用 `fork`、`exec`、`pipe`、`waitpid`。

## 目录

```text
06-cpp-concurrency-practice/
├── CMakeLists.txt
├── README.md
├── include/
│   ├── demos.hpp
│   └── thread_pool.hpp
└── src/
    ├── main.cpp
    ├── thread_demos.cpp
    └── process_demo.cpp
```

## 环境与编译

- C++20 编译器：Visual Studio 2022（MSVC 19.3x+）、GCC 10+ 或 Clang 12+
- CMake 3.20+
- Windows 的进程示例使用系统 Win32 API，无需额外依赖。

在项目目录打开 PowerShell：

```powershell
cmake -S . -B build
cmake --build build --config Release
.\build\Release\concurrency_demo.exe list
```

如果生成器输出到 `build\concurrency_demo.exe`，直接运行该路径即可。Visual Studio 也可通过“打开本地文件夹”打开项目目录并选择 CMake 配置。

## 学习顺序

### 1. 线程入门：`thread`

```powershell
.\build\Release\concurrency_demo.exe thread
```

观察 `std::thread` 的启动、参数传递和 `join()`。思考：若线程对象析构时仍然 `joinable()` 会怎样？把 `join()` 改成 `detach()` 后，如何保证被访问的对象仍然存活？

### 2. 共享数据与同步：`sync`

学习数据竞争、临界区、`std::mutex`、RAII 锁和 `std::atomic`。示例把锁保护的计数器与原子计数器分别递增。

练习：将 `lock_guard` 换成 `unique_lock`；在不使用锁的情况下实现一个安全的原子计数器；用 ThreadSanitizer（GCC/Clang 支持时）观察故意制造的数据竞争。

### 3. 等待与通知：`cv`

有界队列演示生产者/消费者模型。重点看 `condition_variable::wait(lock, predicate)`：谓词可以正确处理虚假唤醒，且队列状态必须在同一把互斥锁保护下读写。

练习：将单个生产者和消费者改为多个；增加容量为 0/1 的边界测试；用 `std::optional<int>` 或停止标记设计优雅的关闭协议。

### 4. 异步结果：`future`

`std::async`、`std::future::get()` 可传回结果，也会把异步任务中的异常重新抛到调用线程。

练习：比较 `std::launch::async` 和默认启动策略；使用 `std::promise/std::future` 手动传递结果；解释一个 `future` 为什么通常只能 `get()` 一次。

### 5. C++20 生命周期：`jthread`

`std::jthread` 析构会请求停止并自动等待线程结束。停止是协作式的：线程函数必须周期性检查 `stop_token`，不能靠它强制杀死线程。

练习：让线程在 `condition_variable_any` 上可停止地等待；让工作线程对一个较长任务分段检查停止请求。

### 6. 任务调度：`pool`

`include/thread_pool.hpp` 是教学用固定大小线程池，包含任务队列、工作线程、条件变量、`packaged_task` 和 `future`。析构时停止接收新任务，并处理完队列里已提交的任务。

练习：拒绝关闭后的提交；增加线程数查询；将任务异常通过 `future` 返回；为队列增加最大容量和背压。此实现用于学习，不是生产级通用线程池。

### 7. 进程与 IPC：`process`

父进程启动同一个程序的 `--child` 模式，将子进程标准输出接到匿名管道，再读取输出并等待子进程退出。该示例展示了进程间独立地址空间，以及通过操作系统 IPC 交换字节流的基本方式。

练习：把子进程输出改为结构化消息（长度前缀 + UTF-8 数据）；检查并报告非零退出码；创建两个子进程并分别收集结果；研究匿名管道、命名管道、共享内存、socket 的适用场景。

## 命令一览

```powershell
.\build\Release\concurrency_demo.exe list
.\build\Release\concurrency_demo.exe thread
.\build\Release\concurrency_demo.exe sync
.\build\Release\concurrency_demo.exe cv
.\build\Release\concurrency_demo.exe future
.\build\Release\concurrency_demo.exe jthread
.\build\Release\concurrency_demo.exe pool
.\build\Release\concurrency_demo.exe process
.\build\Release\concurrency_demo.exe all
```

## 从进阶到精通：建议补做的专题

1. **内存模型**：happens-before、release/acquire、顺序一致性、原子读改写。
2. **锁与性能**：死锁、锁顺序、读写锁、锁粒度、伪共享、基准测试。
3. **线程安全设计**：不可变对象、消息传递、线程所有权、取消与超时。
4. **进程 API**：Windows `CreateProcessW` 的句柄继承和作业对象；POSIX `exec`、信号、僵尸进程与进程组。
5. **IPC**：命名管道、共享内存 + 同步原语、Unix domain socket / TCP、协议 framing 和错误恢复。
6. **诊断**：日志中记录线程/进程 ID；使用调试器、性能分析器、AddressSanitizer / ThreadSanitizer（按平台支持情况）。

## 常见问题

- `std::thread` 对象必须 `join()` 或 `detach()`；优先使用 RAII 管理线程生命周期，C++20 可考虑 `std::jthread`。
- 共享非原子数据必须同步。`volatile` 不能代替互斥锁或原子变量。
- 条件变量应使用带谓词的 `wait`，不要假定唤醒必定代表条件成立。
- 线程适合共享内存中的并行工作；进程隔离更强，通信需要显式 IPC，创建和切换通常也更重。
- 运行 `all` 会依次执行每个示例；生产者/消费者的打印顺序会因调度而变化，这是正常现象。
