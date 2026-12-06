# 07 Qt 开发时常用的工作习惯

复用 [12 Qt 课程](../../12-qt-cpp-learning/README.md)和 [14 三个练手项目](../../14-qt-frontier-projects/README.md)，不再创建第四个重复 GUI。每次选一个小需求，同时验收正常、失败和窗口关闭三个场景。

| 任务 | 应怎么实现/观察 | 验收 |
|---|---|---|
| 导入文件时界面不卡 | 长任务移出 GUI；用 queued 信号或受控调度传结果；状态/进度走模型 | 导入大文件时仍能拖动窗口和取消，不用 processEvents 掩盖阻塞设计 |
| 异步回调不访问已销毁对象 | connect 传 QObject 上下文；按需要用 QPointer 观察；取消后清理 reply/process | 请求进行中关闭窗口，不崩溃、不更新旧窗口；复开可再次运行 |
| 所有权说得清 | QObject parent、智能指针与栈对象各用一致规则；不让 parent 和独占智能指针双重拥有 | 能画出对象归属与销毁顺序，避免临时 lambda 把短命引用保存起来 |
| 线程安全收尾 | worker-object、线程亲和性、停止标记/事件、quit/wait 协议；避免强制 terminate | 取消、异常、正常退出三条路径都没有悬挂线程；不在 GUI 的等待中无限卡住 |
| Model/View 正确通知 | 源数据进模型，begin/endInsertRows 等成对；不直接改视图当数据库 | 插入/删除/排序后选择一致、模型行数正确；能加 QAbstractItemModelTester 检查 |
| 网络失败也能解释 | 状态码、TLS、超时、大小上限和错误码；分段 JSON/SSE 解析；一次完整操作一个关联 ID | 断网、错误证书、截断、超限、取消分别有可辨识状态，不永久显示“加载中” |
| 文本和路径 | QString、UTF-8 边界、BOM/换行、Unicode 文件名；用户数据走 QStandardPaths | 中文/空格/emoji 文件名往返；不把可写数据塞进安装目录 |
| 桌面适配 | Qt 布局、高 DPI、多屏、键盘 Tab、快捷键、可访问名称、翻译 | 缩放/改语言后不遮挡主要按钮；键盘可完成核心操作 |
| 部署 | 使用匹配 kit 的 windeployqt 和运行时，检查 platform/sql/image 插件 | 新目录或干净机器不依赖开发环境 PATH 能启动；Qt SQL 驱动可用 |

调试插件问题时可临时设置 QT_DEBUG_PLUGINS=1，读取加载搜索路径和失败库；定位完再移除诊断环境变量。运行库缺失、架构不匹配、插件路径错误是不同原因，不能都用复制一堆 DLL 解决。

SQL 对象按 Qt 当前版本约束在其所属线程使用；不要跨线程传一个活跃 QSqlQuery。给异步槽传入容器或 QString 时考虑值语义、隐式共享和变更时机；共享本身不等于线程同步。

建议任务：在 Vault 增加“导入取消+事务回滚”，用本模块第 05 节的迁移/备份机制保存数据；在 Agent Workbench 增加超时和进程退出后的状态清理。日志记 action/request ID 与错误分类，不记完整私密文档或 API key。
