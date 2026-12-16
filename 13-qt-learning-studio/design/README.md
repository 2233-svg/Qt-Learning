# 设计参考与资源

本目录只放学习用的设计资料，不会被 CMake 链接进程序。请先读 `reference/工作台界面参考图.svg` 和 `specs/组件尺寸与绘制说明.md`，再按课程亲手实现 `src/presentation/widgets/` 中的控件。

![Qt Learning Studio 工作台参考图](reference/工作台界面参考图.svg)

- `reference/工作台界面参考图.svg`：完整桌面工作台静态稿，放大后可查看组件尺寸与文本层级。
- `assets/tokens.json`：颜色、间距、圆角、字号与布局宽度的单一参考。
- `assets/icons/`：用于理解图标线宽和比例的独立 SVG。最终程序中的基础图标要用 `QPainter` 亲手画，不直接把整张界面截图当背景。
- `specs/组件尺寸与绘制说明.md`：状态、坐标和自绘边界说明。

设计稿不是控件代码。手绘时允许修正细节，但请先保证布局结构、状态反馈、键盘操作与最小窗口下的可读性。
