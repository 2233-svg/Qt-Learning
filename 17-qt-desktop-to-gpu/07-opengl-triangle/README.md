# 07 · OpenGL：把顶点变成像素

GPU 路线先从 OpenGL 入门。这里用真实 QOpenGLWidget 和 OpenGL 3.3 Core，创建 VAO/VBO、编译 GLSL、画彩色三角形，并通过滑块修改变换矩阵。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 07 -Run
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 07 -Smoke
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 07 -Snapshot '.build/opengl.png'
```

依次是三种可选用法：打开可交互窗口；绘制后检查中心像素并退出；绘制后保存帧缓冲并退出。后两种输出 GPU renderer、帧数和中心 RGB。没有可用上下文时可能 SKIP，着色器出错则 FAIL。需要桌面会话与驱动，offscreen 不代表 GPU 渲染已验证。

## 读代码时跟住这条线

CPU 数组 → VBO 上传 → VAO 描述属性 → 顶点着色器乘矩阵 → 光栅化插值颜色 → 片元着色器输出 → Qt 呈现。

每个顶点有 2 个位置浮点数和 3 个颜色浮点数。attribute 的 stride 是 5×sizeof(float)，颜色 offset 是 2×sizeof(float)。绘图必须在当前上下文中操作；清理时 makeCurrent，释放后 doneCurrent。Qt 可能重建上下文，因此不能只依靠进程退出回收资源。

## 你来做

1. 不改窗口代码，只改顶点位置与颜色。验收：解释三角形三个角的坐标范围和中心颜色来源。
2. 添加 EBO，用四个顶点画两个三角形组成矩形。验收：索引数量、类型、缓冲绑定都能讲清。
3. 用模型/视图/投影矩阵画可旋转立方体，开启深度测试。验收：缩放窗口比例正常，远面不会盖住近面。
4. 加纹理与鼠标相机，检查图片上下方向、纹理过滤与颜色空间；记录每个 GPU 资源在哪里创建/释放。
5. 加一个故意错误的 shader，观察日志，再恢复。验收：失败原因可定位到编译/链接阶段。

先学会三角形、矩阵、纹理和深度，再去看 Vulkan 的显式管理。此例没有做模型导入、阴影、离屏后处理或图形引擎。

回到[总路线](../README.md)。
