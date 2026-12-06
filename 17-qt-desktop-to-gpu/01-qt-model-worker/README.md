# 01 · Qt 模型、过滤与可取消后台任务

先练这一节，因为桌面应用最常遇到的就是“数据变了但界面没变”和“处理任务时窗口卡住”。先理解 QObject 父子关系、信号槽、lambda 捕获和线程基础。

## 先跑起来

在仓库根目录执行：

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 01 -Run
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 01 -Test
```

第一条重编后打开窗口；试试双击编辑标题、过滤、后台生成和取消。第二条检查模型协议、正常投递 3 项和预先取消后投递 0 项，成功显示 1 项测试通过。两条用途不同，不要求每次全执行。

## 已有代码怎么读

1. `task_model.hpp/.cpp`：数据存在模型中，插入/删除用 begin/end 通知，修改后发 dataChanged。
2. `main.cpp`：QTableView 通过 QSortFilterProxyModel 看模型，界面控件不直接维护另一份列表。
3. `worker.hpp/.cpp`：工作对象 moveToThread；结果排队回主线程，模型仍在主线程修改。
4. 取消令牌：工作线程检查 atomic 标记；关闭时请求取消并等待收尾。QThread::quit 不会强行中断正在执行的函数。

后台生成只是用 15ms 等待模拟耗时，不读真实文件；这里真实验证的是线程投递与生命周期。标题经 trim 后为 1–128 个 QString 代码单元，最多 1000 行；这不是按中文字符或 UTF-8 字节计数。

## 你来做

| 次序 | 要改什么 | 怎么验收 |
|---|---|---|
| 1 | 给“完成”列加 CheckStateRole 和可勾选 flags | 勾选后可读回状态，QAbstractItemModelTester 仍通过 |
| 2 | 加删除选中项，先用 proxy.mapToSource 转回源索引 | 过滤后删除 B，不误删源模型的 A |
| 3 | 后台导入文本文件，分批投递，限制行数和单行长度 | 大文件时能拖动窗口，取消后数量停止增长 |
| 4 | 保存/恢复窗口尺寸，补键盘 Tab 顺序和高 DPI 检查 | 重开尺寸恢复，键盘能完成添加/取消操作 |

断点放在 append、execute、取消检查处，比较当前线程。运行中立刻关闭窗口，重复几次检查没有“QThread destroyed while running”。不要用 terminate 代替取消协议。

下一节先把数据层写好，再把它接回这个模型。回到[总路线](../README.md)。
