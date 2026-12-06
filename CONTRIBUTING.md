# 维护练习内容

- 顶层课程目录统一为 `两位序号-小写英文-短横线`，例如 `03-cpp-data-structures-and-algorithms`；编号遵循学习顺序。修改目录名时同步更新文档链接、项目清单、脚本和工程路径。

- 每个项目是独立工程；先看该目录 README。不要假设根目录有一个全量 CMake 工程。
- 新练习写清目标、输入/输出、边界、验收方式、运行命令和所需标准/平台。
- 所有构建、依赖下载、生成文件、数据实验输出放入已忽略的 build/out/.build/sandbox。
- 测试素材如依赖字节原样，需在 `.gitattributes` 对其关闭换行转换，并验证 Git clone 后字节摘要一致。
- 不提交机器绝对路径、IDE 私人设置、CMakeCache、第三方 DLL、任务数据库、证书/密钥或带敏感数据的抓包。
- 新依赖须固定版本，标明联网步骤和许可证；不需要第三方库的核心流程应尽量保持离线可构建。
- C++ 源码和窄字符串使用 UTF-8；Windows 控制台 target 包含 `common/Utf8.cmake`，并在入口或共享运行时中调用 `common/console_utf8.hpp` 初始化控制台代码页。
- 变更后先运行相关子项目 CTest，再运行 `tools/build.ps1`；可选依赖的未验证情况要写入验证记录。
- Markdown 链接使用仓库相对路径，不依赖本机绝对路径；代码由 CMake target 传播 include/link 设置。
