# 德蕾琪娜 · 学习陪伴

基于 Qt 6.5+、Qt Quick 3D 和 C++17 的独立桌宠。桌宠可拖到屏幕角落。左键打开主面板，右键可直达专注计时、模型设置和角色外观，也可切换桌宠置顶。Windows 托盘菜单可以召回主面板、打开专注计时和重置桌宠位置。

## 快速开始

1. 打开正式安装目录的 `out/install/bin/StudyCompanion.exe`。新克隆的源码先按 [Windows 构建](#windows-构建) 一节安装。
2. 左键点桌宠打开主面板。在「工具与设置 → 模型」填入本机或云端模型地址，先运行连接测试。
3. 在「知识库 → 资料」导入一份学习材料，并在「知识库 → 学习计划」添加今天的任务。开始专注、做一次资料测验，之后可在同一入口跟踪复习和学习报告。计划、计时和本地复习可离线使用。

| 想做什么 | 入口 |
| --- | --- |
| 聊天、文件和文件夹提问 | 主面板 → 聊天 |
| 导入、阅读、替换和删除资料 | 知识库 → 资料 → 管理已入库资料 |
| 安排学习、查看错题、收藏和报告 | 知识库 → 学习计划 |
| 核对 OCR 草稿和冲突 | 知识库 → 待确认 |
| 用本机工具练习 C++ | 主面板 → C++ 练习台 |
| 迁移聊天与知识库 | 工具与设置 → 备份与迁移 |

![知识库中的学习计划，使用演示数据](docs/study-planning.png)

## Windows 构建

在新电脑克隆仓库并切到所需分支后，进入 `19-qt-study-companion` 运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\reconfigure_cmake.ps1 -Run
```

源码构建需要 Windows x64、Git LFS、Visual Studio 2022/2026 的「使用 C++ 的桌面开发」工作负载，以及含 Qt Quick 3D 和 Qt WebEngine 的 Qt 6.5+ MSVC x64 Kit。脚本会检测当前 Visual Studio 和 CMake，查找 `QT_ROOT_DIR`、`CMAKE_PREFIX_PATH`、本地 `qt-kit.txt` 及各盘的标准 Qt 安装目录。自定义 Qt 目录可通过 `-QtRoot` 指定。首次构建需联网取回 Git LFS 文件和固定版本的运行组件。

磁盘占用取决于启用的本地运行时、角色和模型数量。可选音色训练整合包下载约 6.8 GB，目标磁盘需预留约 12 GB。普通聊天和本地复习没有专用 GPU 训练要求，音色微调的显存需求见 [音色训练](#本机学习记忆项目维护和音色训练准备)。

换盘符或者 Visual Studio 版本后再次运行同一脚本即可刷新缓存。默认构建 Release，安装到 `out/install`。用 `-Install` 可只构建并安装，用 `-Build` 可只构建。安装后的启动入口是 `out/install/bin/StudyCompanion.exe`，桌宠设置和个人文件保存在项目的 `data/`。

发布包保留模型自带的说明。部分模型的说明写明「请勿二次配布」，分享含这些模型的发布包前，请确认已取得再分发许可。

## 3D 角色和 PMX 导入

右键桌宠打开「角色与外观」，可以切换预设角色和皮肤，程序会记住当前选择。「导入 PMX…」可选本地 `.pmx`，请保留 PMX 原有的贴图目录。程序会把转换结果保存在项目的 `data/avatars`，独立运行时保存在应用本地数据目录。角色能使用哪些手势、眨眼和口型，取决于原模型提供的骨骼和表情。

27 个预设对应 17 位角色，同一角色的皮肤共用设定。右键打开「模型设置」，可以编辑当前角色的设定、恢复内置版本，或在「设定来源」查看官方代理人档案、角色展示及游戏内情报的转录。内置设定包含官方性格的摘要，以及桌宠的说话方式与学习陪伴设定。

预设模型按各自的皮肤、头发和衣料贴图使用卡通光照，并保留睫毛、眼部高光和半透明饰件的透明度。诺姆预设对面部贴图和大腿半透明材质做了轻微暖肤色校正。取景按身高确定缩放。带大翅膀或宽饰件的角色会自动加宽窗口。工作区太窄时，翅膀最外侧可能超出窗口。

手部接触动作通过四元数权重混合过渡到肩、肘和手腕，目光分开限制双眼内外转动，发梢从上游发骨继承回弹。各角色继续使用现有 PMX 骨骼，由 Qt Quick 3D 渲染。[ozz-animation](https://github.com/guillaumeblanc/ozz-animation) · [VRM LookAt 与 SpringBone 规范](https://github.com/vrm-c/vrm-specification)

原皮 PMX 和贴图位于本项目的 `assets/local-model/pmx`。需要重新转换时，安装 Python 的 Pillow，然后在本项目目录执行：

```powershell
$qtKit = Get-Content qt-kit.txt -TotalCount 1
python tools/prepare_avatar.py --pmx "assets/local-model/pmx/德蕾琪娜.pmx" --balsam "$qtKit/bin/balsam.exe" --output "assets/local-model/avatar"
```

转换保留原皮网格、原始贴图、骨骼和选用的 PMX 表情，并使用包里的皮肤和头发阴影渐变图。当前版本省略武器和叠在同一表面的两层 MMD 材质。源模型说明标注模型编辑为杏子酱Kyouko，模型版权归 miHoYo。原始模型和转换产物保存在本地，并由 Git 忽略。

默认读取 `assets/local-model/avatar`。构建和安装会把模型放到 exe 旁的 `avatars/dracaene`。模型转换到其他目录时，用 `STUDY_COMPANION_AVATAR_DIR` 指定路径。`assets/local-model/presets` 有 `presets.json` 时，构建和安装会一并复制该目录。可用 `python tools/prepare_presets.py <已解压模型目录> assets/local-model/presets <balsam路径>` 生成预设。

Windows x64 安装包包含 PMX 转换用的嵌入式 Python、Pillow 和 Qt Balsam。现成预设直接加载转换好的文件。已有定制转换包时，也可通过 `STUDY_COMPANION_PMX_RUNTIME` 指定。

## 接入模型

右键桌宠选择「模型设置」，或在主面板打开「工具与设置 → 模型」。支持 OpenAI 兼容的 Chat Completions 和 Responses 接口。

| 配置 | 本地 Ollama | 兼容的云端服务 |
| --- | --- | --- |
| API 地址 | `http://127.0.0.1:11434/v1` | 服务商的 HTTPS API 地址，例如 `https://api.openai.com/v1` |
| 模型名称 | 从 `ollama list` 复制准确的名称 | 服务商 API 提供的模型 ID |
| API Key | 留空 | 填入服务商的 Key |

使用 Chat Completions 时可填写 API 基础地址，或以 `/chat/completions` 结尾的完整地址。若 Codex 的 `wire_api` 为 `responses`，在其 `base_url` 后加 `/responses`，模型名称填写 Codex 配置里的 `model`。

模型设置支持保存多个本机供应商配置、在 Chat Completions 与 Responses 间切换、请求服务的 `/models` 列表，并用所选模型发起一次简短连接测试。模型列表端点和测试请求需要服务端允许相应接口。供应商名称、地址和模型 ID 保存在本机应用设置中；API Key 仍单独保存在当前 Windows 用户的凭据管理器中。

例如接入 Numes 的 DeepSeek 免费模型时：

| 配置 | 值 |
| --- | --- |
| API 地址 | `https://api.numes.ai/api/v1` |
| 模型名称 | `deepseek/deepseek-v4.1-flash:free` |
| API Key | Numes 控制台生成的 Key |

应用会自动补成 Chat Completions 地址，请求内容只经当前设备直接发往所填服务，不需要安装 OpenAI SDK。Numes 的免费模型默认不显式开启思考；在「模型设置 → 生成与推理」中把推理强度设为「中 / 高 / 最高」，模型返回的思考内容才会显示在对话气泡中。推理强度支持自动、关闭、低、中、高和最高；自动表示不在请求里发送强度字段。若服务商拒绝所选强度，改回「自动」即可。思考内容支持普通响应、流式增量、DeepSeek 的 `reasoning_content` 和 Responses 的 reasoning summary，只展示模型实际返回的内容，不会伪造思考，也不会保存进后续对话上下文或参与朗读。

Windows 版把界面填写的 Key 保存在当前 Windows 用户的本机凭据管理器中，并按接口地址分别保存。重启后可直接使用。在「模型设置」勾选「移除此地址的 Key」并保存即可删除该凭据。临时启动时也可通过 `STUDY_COMPANION_API_KEY` 环境变量为当前进程提供 Key。

模型名称、地址、角色设定和桌宠选项保存在项目的 `data/studycompanion.ini`。旧版注册表设置会在首次运行时复制到这里。对话记录与模型上下文保存在项目目录的 `data/studycompanion.sqlite3`，找不到项目目录时回退到应用本地数据目录。旧版本的本机设置会在首次启动时自动迁移，可导出 Markdown 或文本。上下文页展示最近一次请求实际发送的系统设定和对话消息。Token 页显示接口返回的精确用量，服务未返回用量时标注为估算，并按角色累计输入和输出。API Key 通过「模型设置」写入系统凭据存储。

可在本项目目录运行 `python tools/check_git_secrets.py` 扫描将纳入版本控制的本地文件，或追加 `history` 扫描本机已有提交。运行 `python tools/check_git_secrets.py install` 安装本地 `pre-push` 检查。它会检查即将推送的提交中的本项目文件，识别常见密钥格式、私密文件名和本项目在 Windows 凭据管理器中保存的 Key，发现匹配时只报告文件名。

聊天记录按条保存在 SQLite 中。打开聊天时显示最近 80 条，点「加载更早的聊天」可按页向前查看。导出包含当前角色的完整留存记录。

聊天发送时会携带当前角色的设定、与该角色最近八轮成功的对话和这条消息。切换到另一位角色会结束进行中的请求，并恢复本次运行中与新角色的对话。支持流式回答、请求取消、失败重试和超时提示。流式正文在服务确认完成后才会保存；断流、输出达到上限或服务明确报错时可重试。未配置模型时，桌宠和专注计时仍可使用。

思考过程在流式生成时显示在输入框上方，完成后收进对应回复气泡，默认折叠，点击「思考过程」即可展开或收起；可在模型设置中整体关闭显示。上下文和导出记录会把思考过程与最终正文区分开。

## 语音输入和朗读

聊天窗口提供本机听写、逐条朗读和自动朗读。Windows x64 完整版随构建附带 whisper.cpp、Whisper base 多语言模型和录音组件，听写优先用本机 whisper.cpp。备用 faster-whisper 首次需要时下载模型，缓存放在项目的 `data/asr-model-cache`。基础版可在「工具 → 语音与朗读」点击「构建语音环境」，或运行 `tools/build_voice_runtime.bat`。朗读优先匹配角色原声，也支持 Windows SAPI。音量设置由桌宠保存。

此构建流程参考了 [AnimeWwise 2026.12.20 的便携运行时启动方式](https://github.com/sshd-123/AnimeWwise-Dialogue-mapping-version/releases/tag/AnimeWwise-Dialogue_mapping_version-by_sshd_2026.12.20)。

聊天窗口的「接入游戏原声」会整理 AnimeWwise 提取目录里的音频和同名 `.txt` 台词，生成 `index.json` 与 GPT-SoVITS 格式的 `dataset.list`。索引使用语音库内的相对路径，整理时会把 WAV 或可转换的 WEM 放进语音库，因此移动程序目录后仍能播放。已配置角色映射时会按角色筛选音频；若该角色没有路径映射，请选择 AnimeWwise 输出中该角色自己的子目录。回复与原台词完全匹配时优先播放游戏原声。准备好本地 GPT-SoVITS HTTP 服务后，可以把生成的 `voice-model.example.json` 复制为 `voice-model.json`，未命中的新句子会交给角色音色模型合成，最后才回退到 Windows SAPI。

应用内导入的原声和个人音色配置保存在项目的 `data/voice-library/<角色 ID>`，独立运行时保存在应用本地数据目录。桌宠优先加载这里的个人语音。如果旧版曾把自定义语音或 `voice-model.json` 存在 exe 旁，清理 `out` 前请将相应的角色目录迁到 `data/voice-library`。这个个人素材目录由 Git 忽略。

仓库通过 Git LFS 保存 `assets/voice-library.zip`。换电脑后，如果 Git 没有自动取回压缩包，在项目目录运行 `git lfs install` 和 `git lfs pull`。CMake 配置时会自动解压，构建和安装会把语音放到 exe 旁。压缩包里的训练清单使用相对于各角色语音目录的音频路径。

个人整理的语音库可放到 `assets/voice-library`，例如包含 `dracaena/clip-catalog.json`。构建会优先使用这个目录，也可用 `-DSTUDY_COMPANION_VOICE_LIBRARY=本机语音库目录` 显式指定来源。`assets/voice-library` 由 Git 忽略，方便在本机保留个人导入的素材。

## 备份与迁移

换电脑时，在「工具与设置 → 备份与迁移」选择「导出整机迁移备份」，通过私有渠道复制生成的整个目录。包含聊天、知识库（含 OCR 草稿与记忆）、`data/` 中的个人素材、训练文件、Agent 会话和可移植设置。两份数据库使用 SQLite 快照，文件按清单逐项校验。历史备份和 API 凭据不在迁移范围内。

**换机后需要重新配置 API Key 并登录 Codex。历史备份也需要单独保存。** 在新电脑用同一入口点「恢复迁移备份」。校验通过后退出并重新打开桌宠，恢复将在数据库打开前生效。现有数据保存在原 `data` 目录旁的 `data.before-migration`，后续恢复会为已有的保留目录加上时间后缀。导出或恢复前请结束外部训练及对 `data` 的写入。

聊天窗口的「Agent 工作台 → 备份与迁移」可以导出和导入设置，包含长期记忆、角色设定、模型地址和偏好。导入设置后重新打开桌宠。导入素材、Agent 会话和 IDE 数据由 Git 忽略，从另一台电脑恢复时使用迁移备份。

「备份聊天数据库」生成可独立复制的 SQLite 快照。「恢复聊天数据库」会先验证所选快照并备份当前记录，再一次性载入。支持缺少思考过程字段的旧版聊天数据库。`data/backups` 由 Git 忽略。换电脑时可通过私有存储转移备份，或在退出桌宠后复制整个 `data` 目录。

「迁移旧版个人素材」把应用本地数据目录里的模型、语音库和训练文件复制到项目 `data`。训练器和训练结果使用 `data/gpt-sovits`。已有的同名项目文件会保留。

Agent 任务结束后，工作台会将最近的会话标识和该任务的会话文件保存到项目 `data`。把 `data` 随项目移动后，在新电脑上完成 Codex 登录即可从新路径继续同一会话。会话文件可能含任务内容，请随个人数据一起私下保存。

## 知识库与记忆

在「知识库 → 资料」选择文件或文件夹，聊天也可以添加这些资料。支持 PDF、DOCX、PPTX、XLSX、VSDX、ODF、EPUB、HTML、普通文本、常见源码和配置文件，以及常见栅格图片。Windows x64 版内置 Apache Tika 和 Java，打开旧版 DOC、XLS、PPT 时按需启动。ZIP、RAR、7z、TAR 和常见压缩 TAR 由 libarchive 读取，来源保留压缩包路径和内部文件名。代码作为文本入库，保留原有缩进和行号。

在主面板聊天框添加附件、输入问题后发送，桌宠会在本次成功入库的附件里检索相关片段，提供给可接收资料的模型参考；未授权远程模型或未配置模型时，直接展示入库原文和出处。点击出处可到知识库核对。读取失败或待 OCR 复核的内容会在导入结果中标明。附件检索在本机完成。

本地 `.html`、`.htm`、`.xhtml` 和 EPUB 网页章节使用 [Lexbor v3.0.0](https://github.com/lexbor/lexbor/releases/tag/v3.0.0) 解析 HTML，再提取静态标题、段落、列表和表格文字。只有脚本运行后才出现的正文需要先另存为包含正文的文件。

文件在后台分块读取并校验，单个源文件上限 512 MiB，单批最多 2048 项。每个文档独立提交，有逐文件报告。取消时已提交的文件保留，未完成的事务回滚。入库保留提取文字、片段行号和源文件 SHA-256。PDF、PowerPoint 幻灯片、Excel 工作表、Visio 页和 EPUB 章节会记录对应顺序。XLSX 保留单元格坐标、公式和原文件缓存值，日期等带显示格式的数据以原始单元格值为准。图形、版式和公式重算需在原应用核对。

「知识库 → 资料」会显示当前处理阶段和批次预计进度。文件夹扫描和压缩包展开时先显示状态，识别页仍需在批次结束后复核。

在「管理已入库资料」按名称查找文档，点「阅读」查看原页、入库文本和片段状态。点「停用检索」可暂时排除旧资料。点「替换版本」选择新文件，新版校验和入库成功后自动建立索引，旧版随后停用，可手动恢复。同名且内容相同的文档会去重。永久删除会移除该份资料的正文、索引、复习卡和片段笔记，磁盘上选入的原始文件会保留。保留的笔记可随停用的旧版继续阅读。

Windows x64 版默认随构建准备 RapidOCR、Docling、FlagEmbedding 及本地 CPU 模型。普通 PDF 沿用 Poppler，疑似双栏或表格页会增加 Docling 草稿，扫描页和图片优先使用 RapidOCR。草稿继续在原页复核中与源文件对照，带文字层的页面也保留 Poppler 的文本供核对。关闭 `STUDY_COMPANION_DOCUMENT_AI` 可构建基础版，基础版仍可使用 Poppler、Windows OCR 和本地向量检索。

「知识库 → 资料 → 关键词提炼」可按文档名查找已入库资料，也可以临时粘贴正文。结果最多 12 项，显示出现次数、首次出现的页码或行号及可选择的原文片段。提炼在本机后台执行，不修改知识库；每次最多处理约 209 万个字符。中文分词和 TF‑IDF 直接使用 [cppjieba v5.6.7](https://github.com/yanyiwu/cppjieba/releases/tag/v5.6.7)，构建固定版本并校验下载，安装包附带词典。

Windows x64 构建附带本地 Poppler。图片、包含位图的 PDF 页面和缺少可提取文字的 PDF 页面使用系统本机 OCR，多页 TIFF 按页识别。混合 PDF 页面复核时同时显示原文字层和整页 OCR 草稿。经重新渲染核实的 PDF 空白页会保留原页码，并跳过 OCR 复核。图片解码取决于本机 Windows 图像编解码器，WebP 在缺少解码器时会提示失败。OCR 草稿需在「OCR 文字复核」逐页确认后才会入库。无法识别且无法核实为空白的页面、加密或损坏文件会报告错误。压缩包解析依赖系统归档组件，拒绝不安全的成员路径和链接。语义索引在文档提交后后台建立。

先前已用旧版导入的混合 PDF，可按原文件名和导入来源重新选择。确认复核后，检索会采用修正后的文字，数据库保留先前记录。

「OCR 文字复核」支持切换待复核文件、按原页码跳转、批量确认和暂缓页面。未确认的编辑和暂缓标记也会自动续存。扫描 PDF 可以在编辑旁对照原页并放大。旧草稿、移动过的文件或压缩包里的 PDF 可重新选择对应的原 PDF，程序核对文件内容后再显示。等待复核期间仍可继续导入其他文件。每份草稿全部确认并保存后才进入检索。

在知识库提问会先检索本地文档，可以展开原文片段。检测到相似主题下的数值或否定说法不一致时，保留两个来源供你确认。明确说「不对，……」会把纠正记为用户提供的信息，并在同类问题中优先采用。成长档案会汇总最近学过的主题、高关注问题、纠正和盲区。你可以选择做测验、暂缓测验或在需要时开启勿扰。

知识库提问和启用本地优先的聊天知识问题，会先在本机筛选相关资料，再由模型参考本轮片段回答，回复可以查看参考来源。远程端点需在知识库中开启「允许当前远程模型参考本地资料片段」，许可按端点保存。没有足够本地依据时，由聊天模型提供通用回答，低相关片段不会随请求发送。附件提问只检索本次成功入库的文件。

知识库查询在后台执行。检索期间可以继续浏览界面，也可以通过取消入口终止查询。已有证据的冲突提示只读取与本次命中片段相关的冲突。

普通聊天回复完成后，桌宠会等到对话空闲约 12 秒，再用当前聊天模型分析最近的对话。聊天框和桌宠气泡会显示正在分析的主题。模型判断有可复用的知识时，会把总结直接保存到「知识库 → 资料」，供后续检索。闲聊和重复内容由模型跳过。分析使用刚完成的问答，原聊天记录仍保存在聊天数据库。继续输入或发起新请求会让后台分析暂停，待空闲后继续。

Windows 64 位构建自带 CPU 语义模型 BGE-small-zh-v1.5。SQLite FTS5 对适用的关键词和代码标识符缩小搜索范围，短词沿用本地文本匹配。知识库提问和聊天附件可用 FlagEmbedding 官方 BGE reranker 的 ONNX 模型重排候选片段，引用仍指向入库原文、文件、页码或行号。若电脑已运行 Ollama，也可在知识库填入已安装的模型，例如 `qwen3-embedding:0.6b`。模型不可用时会回退到本机文本检索。文档片段、关系记忆和事件留在本机。

「互动偏好」可管理称呼、语气、作息、禁忌和提醒偏好。多个不同话题中反复出现同类请求时，桌宠会提出候选；新旧偏好冲突或作息和提醒需要复核时，由你确认。修改记录和置信度调整可在「记忆补丁」查看。测验、盲区提示、成长回顾各自计时，拒绝后会延长同类建议的间隔。主动学习建议只在你打开知识库时显示，也可以关闭。

测验按知识块和答案关键词保存 FSRS-6 的复习状态。匹配记为 Good，未匹配记为 Again，下次日期使用 90% 目标记忆率以整天计算。「依据正确」和「依据需核对」评估来源，提交答案时才记答题结果。到期复习仍遵守勿扰和提醒冷却。

### 学习计划与复习

- 在「知识库 → 学习计划 → 计划」添加带日期的待办、目标或课程。切换「今日与逾期 / 全部计划」，可以编辑、完成或恢复条目。点「开始专注」以条目标题开始当前时长的专注计时，完成任务由你确认。
- 「每日复习」显示已经到期的题目和今日完成进度。「错题本」按最近一次未匹配的答案收集条目，可直接重练。点「练习此资料」可按文档复习。桌宠提醒里也能打开复习队列。提醒遵守勿扰和冷却，手动复习随时可用。
- 在「资料 → 管理已入库资料 → 阅读」的片段下用「笔记 / 收藏」写批注或高亮。到「学习计划 → 笔记收藏」集中查看并定位原片段。
- 「学习报告」可切换最近 7 天和 30 天，查看已完成的专注轮次与时长、计划完成情况、到期复习与答案匹配数、知识主题覆盖。时长和答题统计从当前版本开始记录，已有复习卡和存档可以继续使用。

知识、记忆、学习计划和笔记保存在 `data/knowledge.sqlite3`，与聊天数据库单独保存。独立运行时使用应用本地数据目录。

### 隐私与数据位置

- 本地资料检索和 OCR 默认在本机执行。给远程模型授权后，知识问答可发送本轮命中的片段。使用 AI 复核时，所选页的 OCR 文字或原页图像会按授权发送给所配置的模型。
- 普通模型聊天会发送对话上下文。自动入库分析复用当前聊天端点，传入本轮问答和必要的相邻上下文。计划、批注和报告本身保存在本机知识库。使用计划标题启动专注时，启用的模型复盘可使用该标题。
- 当前分支跟踪 `data/studycompanion.sqlite3` 和 `data/knowledge.sqlite3`。将修改后的数据库提交到公开远端会公开其中记录。`.env`、API 凭据、会话日志目录、备份和本地产物单独管理。

## 本机学习记忆、项目维护和音色训练准备

在聊天中以「记住」或「以后请记得」开头的话会存成本机角色偏好，最多保留 24 条。后续对话会把相关偏好加入模型上下文，密钥、密码和访问令牌不会写入记忆。「工具 → 长期记忆」可以查看、手动添加、逐条删除或清空这些偏好。

说「帮我新增功能」「修复项目」或「自我维护」，或在「工具 → 本机 Agent 工作台」输入任务，会通过随程序附带的 Codex App Server 在桌宠项目目录里检查、修改、构建和测试。工作台通过本机 stdio JSON-RPC 同步任务状态、命令、文件修改、工具调用和 token 用量。只读分析关闭审批请求，工作区可写模式的命令和文件变更审批可以在工作台单次批准或拒绝。任务可以取消、续接，也可以清除会话或日志。

Windows 64 位版在构建时下载并校验官方 Codex 运行包，并将 `codex-runtime` 放在 `StudyCompanion.exe` 旁边。换电脑时复制完整安装目录即可带上 CLI，无需另装 Node.js、npm 或 Codex。工作台要维护源码，请把安装目录放在项目内，例如 `out/install`。它会沿用当前 Windows 用户的 Codex 登录和配置。新电脑第一次登录时，在项目目录运行：

```powershell
& .\out\install\bin\codex-runtime\bin\codex.exe login
```

说「训练音色」，或在「工具 → 音色训练」点击「准备音色训练」，会把当前角色的原声解码为 WAV，在项目的 `data/voice-training` 生成 `dataset.list` 和 GPT-SoVITS 示例配置，独立运行时使用应用本地数据目录。点击「打开 GPT-SoVITS 训练器」会准备官方 Windows 整合包，将角色数据整理到训练器中并启动 WebUI，训练清单会预先填入。WebUI 的 `1-GPT-SoVITS-TTS` 页先运行 `1A` 的训练集格式化，再在 `1B` 依次执行 SoVITS 和 GPT 训练。整合包和训练结果保存在项目的 `data/gpt-sovits`，独立运行时保存在应用本地数据目录。首次启动时会迁移旧版程序旁已有的训练器。训练目录由 Git 忽略。首次准备需要联网下载约 6.8 GB 整合包，目标磁盘需留出约 12 GB 空间。GPT-SoVITS v3 LoRA 官方建议至少 8 GB 显存，因此这台 4 GB 显存的 RTX 3050 Laptop 可准备数据和打开 WebUI，GPU 微调需在显存更大的电脑完成。六条包含铃/哲分支占位符的台词会从训练集排除，避免把未实际说出的文字当成标签。

提问后，角色会歪头思考，头顶提示会显示「正在思考」或「正在整理回答」。模型可在答复中提供一句给用户看的答题要点，桌宠会把它短暂显示在头顶。模型判断解答正确、部分正确、需要纠正或还需确认时，角色会配合不同的表情和动作。普通提问使用自然的回答动作。

## C++ 练习台

主面板选择「C++ 练习 → 打开 C++ 练习台」，在文件树里打开 `main.cpp`。工作台提供文件管理、终端、语法高亮、诊断、补全、代码跳转和断点调试。编译用 Ctrl+Shift+B，运行在命令面板（Ctrl+Shift+P）选择「Tasks: Run Test Task」，调试用 F5。已有的多文件项目也可用工作台的文件菜单打开。

第一次打开会在项目的 `data/cpp-practice` 创建一个 CMake 练习项目，IDE 设置和自己安装的扩展保存在 `data/cpp-ide`。独立运行时使用应用数据目录下的同名文件夹。两处数据都随整机备份导出，Git 默认忽略。编译缓存保存在当前 Windows 用户目录，换盘符时会重新生成。

编辑器服务只绑定本机回环地址，桌宠在内嵌窗口中自动完成本次会话认证。切回其他页面时工作台继续运行，点「关闭编辑器…」或退出桌宠会结束编辑器和它启动的任务。集成终端和运行的程序具有当前 Windows 用户的权限。

Windows x64 版在构建时校验并部署完整的 code-server 和 WinLibs，包含 GCC、clangd、CMake、Ninja 和 GDB，并附带三个扩展。安装后练习可离线运行，无需另外安装 VS Code、编译器或插件。选择不构建该功能时可传入 `-DSTUDY_COMPANION_CPP_IDE=OFF`，有现成的上游压缩包时可通过 `-DSTUDY_COMPANION_IDE_DOWNLOAD_CACHE=目录` 复用。源代码和许可证入口列在运行包内的 `THIRD-PARTY-SOURCES.txt`。 [code-server](https://github.com/coder/code-server/releases/tag/v4.151.0) · [WinLibs](https://github.com/brechtsanders/winlibs_mingw/releases/tag/16.2.0posix-23.1.3-14.0.0-ucrt-r3) · [clangd](https://github.com/clangd/vscode-clangd) · [CMake Tools](https://github.com/microsoft/vscode-cmake-tools) · [Eclipse CDT GDB](https://github.com/eclipse-cdt-cloud/cdt-gdb-vscode)

## 专注和角色素材

- 专注默认为 25 分钟，可设为 1–180 分钟。到点时桌宠会提示，Windows 支持托盘提醒时也会发出通知。
- 已连接模型时，到点后会把学习目标作为上下文生成一个复盘问题。若当时正在等待上一条回复，聊天窗口会保留「复盘」按钮供稍后发送。
- 每位内置角色有各自的站姿、待机小动作、思考、答复和庆祝表现。点击角色会回应并打开主面板，鼠标在发顶稍停也会得到相应的反应。拖动时会微屈手臂，松开时会回稳。在「工具与设置 → 角色」中可单独预览动作。
- 右键角色启用「游戏陪玩模式」后，角色窗会保持置顶且不抢键盘焦点，适合与窗口化或无边框游戏同时显示。独占全屏由游戏直接控制显示层时，Windows 不保证外部窗口能覆盖它。
- 对话动作会按反馈轮次交替使用左右手，答复时会在递出、确认、收回和思考手势之间错开时序，手腕、手指和肩肘保持延迟与回弹，避免每次回复都重复同一套抬手动作。
- 点头、挥手、托腮、鼓掌、比心等预览按名称播放固定动作。单击、双击、长按、拖拽、发顶悬停和待机各有相应反馈。手动导入的模型使用通用动作，缺少特定骨骼或表情时，预览会显示提示。完整组合见 `docs/animation-action-library.md`。
- 待机会在两脚之间缓慢换重心，膝盖微屈，手指和手腕会偶尔放松。点头、思考和对话手势会带动腰、胸和肩。支持腿部骨骼的模型会把两脚的位置固定在原地，由髋、膝和踝配合完成换重心。
- 在「工具与设置 → 角色」里可选择 70% 到 175% 的角色尺寸，重启后继续使用所选尺寸。
- 3D 版用 Qt Quick 3D 实时渲染原皮 PMX。腰和脊柱先带动重心，肩、肘、手腕、手指和头部依次响应并带回弹。鼠标在桌宠窗口外也能引导她的视线，眼睛先跟随，头部随后轻转。拖动桌宠或打开右键菜单时暂停跟随，专注时跟随幅度会减小。口型根据回复文字和标点估算，沿用 PMX 自带的张口、扁口和圆口形状。

[官方代理人档案](https://zzz.mihoyo.com/news/167018) · [剧情正面对话](https://www.bilibili.com/video/BV1iB1kzjE2W/) · [剧情抬手参考](https://www.bilibili.com/video/BV1UgCjzQEoj/) · [小挽昼比耶](https://www.bilibili.com/video/BV1jw1dzEEZr/)

交互参考见 [Desktop Mate](https://store.steampowered.com/app/3301060/Desktop_Mate/)、[Live2D Cubism 示例](https://github.com/Live2D/CubismWebSamples/blob/develop/Samples/TypeScript/Demo/src/lapplive2dmanager.ts) 和 [VPet 的触碰动作](https://github.com/LorisYounger/VPet/blob/main/VPet-Simulator.Core/Display/MainDisplay.cs)。

## 故障排查

| 现象 | 检查步骤 |
| --- | --- |
| 找不到 `Qt6Core.dll` | 从安装目录启动 `bin/StudyCompanion.exe`，保留同一套 `bin`、`qml`、`plugins` 与 `resources`。直接打开测试 exe 时应改用下节的 CTest 命令，由测试配置定位 Qt DLL。 |
| 模型连接失败 | 在「工具与设置 → 模型」运行连接测试。核对完整服务地址、模型名称、API Key，以及本地服务是否正在运行。 |
| 扫描件还搜不到 | 到「知识库 → 待确认」核对草稿，重试失败页或重新选择原 PDF。逐批确认后再检索。 |
| 听写或朗读失败 | 先检查系统麦克风、扬声器和桌宠的输入、输出开关。在语音设置查看本地识别组件的状态。自定义音色需要已启动的 GPT-SoVITS 服务及正确地址。 |
| 恢复校验失败 | 检查迁移目录及清单是否完整，重新复制整份备份。校验通过后按提示退出并重启。已生效的恢复可从 `data.before-migration` 找到旧数据。 |

## 当前限制与更新

当前版本新增学习计划、复习队列、错题本、片段笔记和学习报告。课程按日期记录，重复课表和定时提醒尚未提供。知识库支持单文档替换后自动索引，手动全库重建和细粒度远程资料权限仍待补齐。备份目前由用户手动导出。桌宠和资料库在桌面端运行。

## 回归测试

GitHub Actions 会运行模型流式协议、聊天备份、OCR 复核持久化、知识库检索和关键词提炼测试。测试使用本机模拟服务、临时数据库和合成内容。在项目目录用本机 Qt Kit 运行同一套测试：

```powershell
$qtKit = Get-Content qt-kit.txt -TotalCount 1
$env:Path = "$qtKit/bin;$env:Path"
cmake -S tests -B out/tests -A x64 "-DCMAKE_PREFIX_PATH=$qtKit"
cmake --build out/tests --config Release
ctest --test-dir out/tests -C Release --output-on-failure
```

用例日志位于 `out/tests/model_client.txt`、`out/tests/chat_backup.txt`、`out/tests/knowledge_store.txt` 和 `out/tests/keyword_extractor.txt`。流式完成判定参考 [OpenAI Python SDK](https://github.com/openai/openai-python/blob/main/src/openai/lib/streaming/responses/_responses.py)，恢复失败测试参考 [SQLite 备份回归用例](https://github.com/sqlite/sqlite/blob/master/test/backup.test)。
