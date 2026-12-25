# C++ 工程构建与依赖管理练习

从仓库根目录运行 `.\tools\build.ps1 -Practice engineering -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-engineering/Debug/Debug/engineering_practice.exe`。

工作台现有 **5 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

本项目将一个小型库 `practice_core` 拆成 public header + implementation，提供 alias target、安装导出、版本兼容 package config、consumer、Preset、CI 和可选 sanitizer。

```powershell
cmake --preset vs-debug
cmake --build --preset debug
ctest --preset debug
cmake --install out/build/debug --prefix install --config Debug
```

验证安装包可供另一个工程使用：新建 consumer 的 CMakeLists，调用 `find_package(PracticeCore 1 CONFIG REQUIRED)`，并链接 `practice::core`。配置第二个工程时加 `-DCMAKE_PREFIX_PATH=<本项目>/install`。导出的 target 传播头文件目录与 C++20 要求，消费者不需要知道本项目源码布局。

依赖练习：`vcpkg.json` 是 manifest 起点；为引入库时固定可复现版本并记录许可。可用 `-DCMAKE_TOOLCHAIN_FILE=<vcpkg>/scripts/buildsystems/vcpkg.cmake` 配置。FetchContent 的真实可选示例可用 `-DPRACTICE_FETCH_GTEST=ON` 打开（需要联网）；关闭时核心库和自测不需要外部库。示例固定了 GTest tag；生产项目应尽量固定到经审查的 commit/hash，并评估供应链。系统包管理器适合由平台统一维护的依赖。

质量与性能：`PRACTICE_ENABLE_ASAN=ON` 在 GCC/Clang 启用 ASan+UBSan，在 MSVC 启用 ASan；TSan 需要单独工具链，不能和 ASan 混用。`.clang-tidy` 给出静态分析起点。`core_benchmark` 练微基准，`algorithm_benchmark` 真实比较 O(n²) 与 O(n log n) 并验证答案一致。按 [调试/质量/性能练习](docs/debug_quality_perf.md) 操作断点、sanitizer、覆盖率和 profiler；正式微基准可再用 Google Benchmark。

常用直接命令：`cmake -S . -B build -DPRACTICE_ENABLE_ASAN=ON`、`cmake --build build --config Debug`、`ctest --test-dir build -C Debug --output-on-failure`。CI 工作流在 `.github/workflows/ci.yml`，覆盖 Windows、Linux、macOS。
