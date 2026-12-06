# 第 16 课：CMake、部署与维护

本课整理 target、依赖、CI 和发行包，让学习工作台在干净环境中可复现构建与运行。

**学习内容**：CMake target 结构、Preset、依赖固定、安装导出、静态检查、CI、Qt 平台插件部署、版本与变更记录。构建目录、用户配置、令牌和测试数据库不进入仓库。

**仓库材料**：[`09-cpp-engineering-and-dependencies`](../../09-cpp-engineering-and-dependencies/README.md) 的 CMake/vcpkg/FetchContent/CI/clang-tidy/sanitizer；仓库 `tools/`、`.github/`、`CONTRIBUTING.md` 和验证记录。

**动手与验收**：使用匹配 Qt Kit 从干净构建目录生成程序；部署 Qt 运行库与平台插件；在没有开发 Kit 的 Windows 环境启动；记录可选组件和未验证边界。
