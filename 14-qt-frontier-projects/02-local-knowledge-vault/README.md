# 02 · Local Knowledge Vault：隐私优先的知识库

从仓库根目录运行 `.\tools\build.ps1 -Practice vault -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-vault/Debug/Debug/vault_practice.exe`。

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

把个人笔记、代码和课程资料变成可检索的本地知识库。MVP 递归导入 UTF-8 文本，使用 BM25 检索并以 SQLite 保存索引；PDF、DOCX、图片等非文本资料保留目录项并用系统程序打开。后续增加 OCR/版面解析、向量混合检索和本地模型。

## MVP 功能

- Qt Widgets 文件夹导入、关键词搜索、匹配片段查看、上下文包导出。
- UTF-8 错误可见；单文件 2 MiB、文件数 5000、导入总量 128 MiB 上限。
- SQLite 参数绑定、事务替换、用户数据目录中的数据库。
- BM25 排名与 Top-K；核心检索有自动测试。
- 不向外部服务传资料；没有模型密钥，也没有自动联网。

## 构建和运行

    cd C:\path\to\Qt-Learning
    .\tools\build.ps1 -Project local-knowledge-vault -Configuration Debug

Qt Kit 路径统一配置在仓库根目录的 `tools/qt-toolchain.json`；Qt Creator 可打开本项目的 CMakeLists.txt；Qt 需带 SQLite driver。

## 练习阶段

- Stage 1：导入来源 QtLearning 资料根目录，验证中文、空格路径和换行；坏编码、超限文件不得悄悄截断。
- Stage 2：增量索引、变更检测、CSV/配置解析和原子导出；用来源 05 的坏 CSV、BOM、CR/LF、大文件样本在 sandbox 验收。
- Stage 3：为 PDF/DOCX 加可选解析插件，为图片加 OCR；保留页码、段落和抽取置信度，并能打开原件。
- Stage 4：倒排表/Trie/Top-K 与 SQLite FTS5 对比；加入查询历史、收藏、会话和重启恢复。
- Stage 5：可选接入 Ollama 或兼容 Chat API；默认只传用户勾选片段。API Key 取自环境变量/系统凭据；TLS 校验证书和主机名；支持取消、流式响应、超时。
- Stage 6：增加 embeddings 与向量/关键词混合召回；测 Recall@K、MRR、p95 和索引时间，记录模型版本和来源引用。
- Stage 7：目录扫描移到可取消 worker；fake 服务测试失败/超时；增加 GoogleTest、安全扫描、fuzz 和干净部署。

验收：重复导入不产生重复记录；搜索顺序可复现；SQL 参数绑定；超限/非法输入不崩溃；导出安全替换；离线模式可用。
