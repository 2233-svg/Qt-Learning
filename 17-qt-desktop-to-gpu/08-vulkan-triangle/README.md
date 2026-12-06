# 08 · Vulkan：图形管线与命令缓冲

完成 07 后再做。画的仍是三角形，但你需要显式准备 shader module、pipeline layout、graphics pipeline，并向 command buffer 录制绘制命令。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 08 -Run -FetchVulkanHeaders
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 08 -Smoke -FetchVulkanHeaders
```

第一条首次联网获取固定版本头文件并构建，打开真实 Vulkan 窗口；第二条检查绘制帧与中心像素后退出。已有 SDK 可把 `-FetchVulkanHeaders` 换成 `-VulkanHeaders 'SDK/Include'`，路径下必须存在 vulkan/vulkan.h。下载失败不会伪造可运行目标。

## 依赖与真实实现范围

头文件固定 Vulkan-Headers v1.3.290，官方仓库归档 SHA256 为 `918a8bb31b8312fd649fd1d1826443da870f33f3187c16c4528aa94927409bab`，许可证 Apache-2.0 OR MIT。下载落在忽略构建目录；没有安装完整 SDK 或修改驱动。运行依赖本机 Vulkan loader/显卡驱动。

构建时 Qt ShaderTools 的 qsb 把 `triangle.vert/.frag` 编为 shader pack，再提取 SPIR-V；CMake 将其打包为 Qt 资源。不是把 OpenGL 绘制换个名字。

Qt QVulkanWindow 提供 instance 接入、设备/队列、交换链、默认 render pass 和帧同步。`main.cpp` 自己创建着色器模块、管线布局/图形管线，设置 viewport/scissor，录制 vkCmdDraw。没有自行实现交换链和完整同步系统，后面的练习再逐步接触这些。

## 跟着生命周期读

1. initResources：加载对齐的 SPIR-V，创建 shader module 和 pipeline layout。
2. initSwapChainResources：按 Qt 的默认 render pass 创建图形管线。
3. startNextFrame：开始 render pass，绑定 pipeline，设置 viewport/scissor，draw 3 个顶点，结束并 frameReady。
4. releaseSwapChainResources / releaseResources：分别释放依赖交换链的管线与长期资源。

顶点暂由 gl_VertexIndex 生成，不需要 VBO。Y 轴在顶点 shader 中翻转；别直接照搬 OpenGL 的裁剪空间和深度范围。静态图不需要持续 requestUpdate 烧满 CPU。

## 你来做

| 次序 | 任务 | 验收 |
|---|---|---|
| 1 | 改顶点/颜色，再改窗口尺寸 | shader 重新生成；多次 resize 仍正常，资源重建路径能解释 |
| 2 | 加顶点缓冲和 staging 上传 | 说明内存类型选择、映射、拷贝完成后何时能回收 |
| 3 | 每帧独立 uniform buffer / descriptor set | 旋转矩阵更新，不覆盖 GPU 仍在读取的那一帧资源 |
| 4 | 在安装完整 SDK 后启用可用的 validation layer | 记录层版本与消息，解决实际出现的错误；没有层就标未验证 |
| 5 | 读 Qt 的帧同步实现，再做独立的小型 Vulkan 项目 | 能画出 acquire、submit、present、semaphore、fence 的依赖 |

不要把 frameReady 当作“GPU 已完成”。释放/重用资源必须考虑 GPU 仍可能在执行的工作。缺驱动、没有桌面表面或不支持帧读取时会 SKIP，不能当作画面测试通过。

想走图形岗位，再继续线性代数、纹理/采样、深度/混合、同步与内存模型、RenderDoc 和性能分析；兴趣学习可以先停在能解释这条管线。

回到[总路线](../README.md)。
