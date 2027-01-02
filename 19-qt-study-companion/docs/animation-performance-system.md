# 桌宠动画表演系统

这份文档记录对现有模型与动画代码的盘点、公开项目的取舍，以及已经落地到 `AvatarMotion.js`、`StudyAvatar.qml`、`PetSprite.qml` 和 `Main.qml` 的分层表演实现。目标是让桌宠持续像角色一样活动，并保持现有交互语义和模型资产。

## 1. 现有动画能力清单

盘点依据为 `OfficialRig.qml` 的骨骼别名与形变属性、`AvatarMotion.js` 的驱动通道、`AvatarArms.js` / `AvatarHands.js` / `AvatarLegs.js` / `AvatarHair.js` 的求解器、`PetSprite.qml` 的触发入口和 `Main.qml` 的状态绑定。仓库内没有独立的 VMD、FBX、glTF、BVH 等动作资源，全部表演由程序化角度目标、接触求解和弹簧动力学产生。

### 1.1 骨骼与次级运动

| 类别 | 实际可用的骨骼 | 当前用途 |
| --- | --- | --- |
| 躯干与头 | `rig_waist`、`rig_lower_spine`、`rig_chest`、`rig_neck`、`rig_head` | 重心、骨盆位移、下脊柱与胸椎转动、头部三段延迟。没有单独的髋骨或下颌骨，腰根承担骨盆作用。 |
| 肩臂 | `rig_clavicle_l/r`、`rig_upper_arm_l/r`、`rig_forearm_l/r`、`rig_wrist_l/r`、`rig_shoulder_helper_l/r`、`rig_elbow_helper_l/r` | 肩肘腕联动、抬手路径、接触目标、辅助骨分担转动和腕部跟随。 |
| 手指 | 双手的拇指、食指、中指、无名指、小指的 base / middle / tip | `AvatarHands.js` 负责握拢、伸展、指向、比耶、小幅逐指波动。 |
| 腿脚 | 两侧 thigh、knee、ankle 以及 FK 副本、knee helper、ankle helper | `AvatarLegs.js` 用解析 IK 固定脚接触点，让换重心和屈膝时脚底不滑动。 |
| 眼睛 | `rig_eye_l`、`rig_eye_r` | 视线作为独立通道转动，眼睛先动，头部随后经弹簧跟上。没有独立眉毛或眼睑骨骼。 |
| 资产声明 | `rigHairChains` | 默认模型和部分预设声明头发弹簧链。可用的可见模型里，`preset-20`、`preset-21`、`preset-25` 没有声明发链，这三种模型跳过头发次级运动。 |

内置绑定共导出 65 个 `rig_*` 别名，其中包含 FK 副本、辅助骨和手指。内置 16 位角色对应 1 个默认模型和 22 个预设，共 23 个可见模型。没有物理碰撞体或布料模拟，头发只有声明的双关节链，手臂接触由目标位置和裙装、头发、脸部间隙约束保证。

### 1.2 表情与口型形变

运行时支持八种 PMX 形变，映射集中在 `tools/prepare_avatar.py` 与 `StudyAvatar.qml`。

| 运行时形变 | PMX 来源 | 用途 |
| --- | --- | --- |
| `morph_blink` | まばたき | 眨眼和部分动作的闭眼保持 |
| `morph_happy_eyes` | 笑い | 开心时眼弯，与眨眼权重互斥 |
| `morph_focus_eyes` | じと目 | 思考、专注和严肃表情的半眯眼 |
| `morph_smile` | 喜 | 嘴角微笑 |
| `morph_laugh` | にこり或等价笑形 | 大笑，并在缺少微笑形变时承担部分嘴角权重 |
| `morph_talk_open` | あ | 张口元音 |
| `morph_talk_wide` | い / え | 扁口元音 |
| `morph_talk_round` | う / お | 圆口元音 |

并非每个模型都导出全部八种。`preset-13` 缺少眨眼、笑眼和专注眼，`preset-08` 缺少微笑，`preset-25` 缺少大笑。`StudyAvatar.qml` 对缺失项静默跳过，并在微笑与大笑、张口与扁口/圆口之间做降级映射。没有眉毛、鼓腮、惊讶嘴等额外形变，这些表情由眼睛、头部和已有嘴形组合表达。

### 1.3 动作资源与驱动通道

`AvatarMotion.js` 是一套角度目标驱动的程序化表演库，不依赖外部时间轴文件。它包含以下资源。

| 资源 | 数量与名称 |
| --- | --- |
| 命名预览 | 20 个。点头、摸头、捂嘴惊讶、歪头疑惑、叉腰得意、抱臂生气、害羞捂脸、托腮思考、挥手、欢呼、害怕后退、打哈欠伸懒腰、无奈摊手、偷看探头、挠头尴尬、鼓掌、比心、指人、双手合十、专注完成。 |
| 反馈事件 | 9 个。`listen`、`inspect`、`taskStart`、`taskDone`、`missed`、`cancel`、`focusStart`、`focusDone` 和主动提醒 `reminder`，另有点击别名 `click → nod`、发顶点击别名 `head → headPat`。 |
| 状态姿势 | 8 个。`idle`、`greet`、`thinking`、`talking`、`focusing`、`celebrate`、`concern`、`preparing`。`clips` 给出无角色风格时的基础偏移，`AvatarPerformances.js` 为 16 位角色提供不同的站姿、小动作、答复与节奏。 |
| 回答语气 | 5 种。普通解释、答对、部分正确、需要纠正、需要追问，各有独立手位、头部节拍和表情。 |
| 接触手势 | 叉腰、抱臂、托腮、挠头、捂脸、心口落手、鼓掌、比心、合十、挥手、指人、提问、称量、点赞、阻止、工作手位等，由 `AvatarArms.js` 按骨骼帧求解。 |
| 弹簧与延迟 | 根、脊柱、肩、肘、腕、手指、头七组参数，肩到手指的滞后量从 0.08 秒递增到 0.22 秒，颈部再对头部目标做 0.045 秒延迟采样。 |

### 1.4 触发与状态绑定

| 输入或状态 | 现有绑定与动画 |
| --- | --- |
| 左键单击 | 普通区域发送 `click`，映射为点头反馈并打开主面板。发顶区域发送 `head`，映射为摸头回应。 |
| 双击 | `react("cheer", true)`，播放欢呼。 |
| 长按 650ms | 长按计时器发送 `ponder`，播放托腮思考。 |
| 拖拽 | 按下超过 8 像素后 `paused` 变为真，发送 `lift`。运动层降低重心、收拢双臂，松开后发送 `settle` 并由弹簧回稳。 |
| 发顶悬停 | 待机且光标在发顶停留 620ms 后发送 `head`，同一悬停只触发一次。 |
| 右键菜单 | 打开桌宠菜单，不触发夸张动作。 |
| 回复状态 | `replyStage` 为 `Thinking` 时进入 `thinking`，为 `Writing` 时进入 `preparing`。收到回复后由可打断判断调用 `speak(text, tone, duration)` 进入 `talking`。 |
| 回复结果 | `replyFailed` 发送 `missed`，取消发送 `cancel`，本地任务结果映射到 `taskDone` 或 `missed`。 |
| 专注 | `focusing` 为真时 REST 状态使用 `focusing`，开始时发送 `focusStart`，结束时发送 `focusDone`。 |
| 知识检索与 Agent | `knowledgeQueryPending` 变为真时发送 `inspect`，`agentBusy` 变为真时发送 `taskStart`。 |
| 勿扰与中断许可 | `mayInterrupt()` 统一检查勿扰、专注、游戏陪玩模式和前台全屏。被允许的反馈才进入桌宠。 |
| 主动提醒 | `dailyReminderChanged` 带来非空提醒且允许打断时发送轻量 `reminder`。此前主动提醒只有气泡，没有反馈动作。 |
| 面板与确认 | 本次新增。主面板可见时传入 `panelOpen` 形成倾听姿态，Agent 等待审批时传入 `waitingConfirmation` 形成安静等待层。 |

### 1.5 盘点时发现的问题与本次处理

| 问题 | 本次处理 |
| --- | --- |
| 反馈到达就覆盖当前动作，没有显式优先级。 | 增加动作策略表、单槽等待队列、冷却和恢复时间。高优先级立即打断，低优先级排队，过期或被更强事件替代时丢弃。 |
| 待机和眨眼使用 `Math.random()`，时序无法复现。 | `AvatarMotion.js` 改用会话种子的 xorshift 随机数，真实会话由 `PetSprite.qml` 生成一次种子，测试使用固定种子。 |
| 重心转移固定 14 秒周期。 | 每个会话在 12.4 到 15.8 秒间取周期，并给相位加入受控偏移。 |
| 空闲视线只跟随连续正弦漂移。 | 增加有停留的扫视目标和回正段，眼睛快速靠近目标，头部再由弹簧慢跟。 |
| 勿扰时仍保持完整待机幅度和 60Hz 程序更新。 | 增加 `quiet` 环境配置，基础层振幅降到 42%，节奏降到 55%，暂停自动大动作，并把程序更新限制到约 30Hz。呼吸、眨眼和微小重心仍持续。 |
| 打开主面板、等待确认、主动提醒没有独立表演层。 | 增加可平滑叠加的姿态权重和 `reminder` 轻反馈。 |
| 缺少微笑或大笑形变时没有跨形变补偿。 | 在 `StudyAvatar.qml` 中为 `smile` 与 `laugh` 增加互补降级。 |

仍未解决的边界是自动知识分析没有独立的 QML 忙碌属性，因此不能伪造一个持久“入库中”状态。进度类轻反馈目前使用已有的 `localTaskFeedback` / `taskStart` / `taskDone`。如果后续 C++ 暴露自动提炼的活动状态，可直接发送轻反馈事件进入同一控制器。

## 2. 参考检索

以下项目与文档在 2027-01-02 通过 GitHub API 或公开文档核对。它们用于验证设计取舍，本项目没有引入其运行时代码或资产。

| 参考 | 解决的动画问题 | 可借鉴点 | 不适合照搬的部分 |
| --- | --- | --- | --- |
| [Mate-Engine](https://github.com/shinyflvre/Mate-Engine) | 面向桌面的 VRM 角色与轻量交互。仓库说明它是 Desktop Mate 的免费替代实现，支持自定义 VRM。 | 桌宠应把交互入口保持轻量，模型表演与桌面窗口解耦。 | 项目使用 Unity / ShaderLab 与自身 Mod 许可，不能把其运行时代码或模型直接并入 Qt 项目。 |
| [小可 AI / xiaokeai](https://github.com/liupig/xiaokeai) | 实时 3D 陪伴角色，把语音、口型、表情、动作和舞台组合成连续表演。 | 把口型、表情、身体动作拆成独立通道，再由同一状态输入协调。 | 其语音、视频共看、Live2D 和大规模舞台功能超出当前桌宠的轻量定位，也依赖不同技术栈。 |
| [pixiv/three-vrm](https://github.com/pixiv/three-vrm) | 在 three.js 中加载 VRM，管理表情与 SpringBone 次级运动。 | 表情权重混合、按骨骼链做惯性弹簧、缺少能力时安全跳过。 | 本项目是 Qt Quick 3D 与 PMX 绑定，不能直接使用 three.js 运行时，也不能假设 PMX 有 VRM 的元数据或碰撞体。 |
| [VRM 规范](https://github.com/vrm-c/vrm-specification) | 统一角色骨骼、表情、视线和弹簧骨的数据语义。 | 用能力清单驱动降级，次级运动按链分配频率、阻尼和角度限制。 | 当前资源是 PMX，不应为了概念完整而假设或补造规范中的缺失骨骼、碰撞体和表情。 |
| [Rhubarb Lip Sync](https://github.com/DanielSWolf/rhubarb-lip-sync) | 从语音生成嘴形时间序列，支持多种口型集合。 | 口型应按时间槽推进，开口有起落，标点形成闭嘴停顿，口型结束后归零。 | 它分析音频并偏向 Preston Blair 口型集。本项目只有回复文字和 PMX 元音形变，不能伪装成音素级语音分析。 |
| [Godot AnimationTree](https://docs.godotengine.org/en/stable/tutorials/animation/animation_tree.html) | 用状态机、混合树和过渡参数组合动画。 | 用状态、过渡时间和权重混合表达打断，而不是直接替换整个姿态。 | 不引入 Godot 或额外动画框架。Qt Quick 3D 已有节点与属性动画能力，现有弹簧控制器也保留了接触求解优势。 |

## 3. 分层动画架构

```mermaid
flowchart TB
    A[Main / PetSprite 输入适配] --> B[AvatarMotion 控制器]
    B --> C[基础生命层]
    B --> D[待机表演层]
    B --> E[状态层]
    B --> F[交互事件层]
    B --> G[表情与口型层]
    B --> H[主动反馈层]
    C --> I[目标通道与延迟历史]
    D --> I
    E --> I
    F --> I
    I --> J[指数趋近与七组弹簧]
    J --> K[StudyAvatar 烘焙]
    G --> L[MorphTarget 权重]
    K --> M[AvatarLegs 脚部 IK]
    K --> N[AvatarArms 接触求解]
    K --> O[AvatarHands 逐指运动]
    K --> P[AvatarHair 发链弹簧]
    M --> Q[Qt Quick 3D 角色]
    N --> Q
    O --> Q
    P --> Q
    L --> Q
```

各层的驱动源、混合方式、优先级和降级如下。

| 层 | 驱动源 | 混合与优先级 | 降级 |
| --- | --- | --- | --- |
| 基础生命层 | 会话种子、时间、角色 `tempo` / `vitality`、环境能量 | 常驻最低层，低频呼吸、重心、微屈、手指与肩肘摆动。`quiet` 只降低速度和振幅。每次积分间隔上限 0.05 秒，120Hz 子步积分弹簧。 | 没有腿骨时只做腰胸和手臂摆动。没有发链时跳过头发。 |
| 待机表演层 | 角色 `fidget` 风格、随机种子、空闲计时、鼠标扫视 | 小幅小动作与大号待机动作分层。大动作有最短间隔和恢复保护，幅度在 0.54 到 0.68 间变化，不连续重复同一类。 | 通用导入模型使用 `applyIdleDetail` 的左右手小幅放松，不依赖角色专属风格。 |
| 状态层 | `replyStage`、`focusing`、回答语气、面板和确认标志 | 每个状态先在 `goal` 中产生基础姿势和目标表情，再与待机基础层相加。持续上下文权重用时间常数 4.8 到 5.2 秒平滑进入或退出。 | 导入模型使用 `performImportedAvatar`，只使用通用角度通道。缺手指时由 `StudyAvatar` 的简化手指旋转处理。 |
| 交互事件层 | `feedbackSerial`、`feedback`、`leftArm/rightArm` 能力、拖拽和按压 | 事件按优先级策略选择立即开始、排队或冷却丢弃。动作自身包含预备、主动作、跟随和回落包络，结束后预留恢复段。 | 缺一侧手臂时部分动作镜像或只用可用手，完全缺臂模型保持身体和表情反馈。 |
| 表情层 | 状态语气、交互、眨眼调度、专注和开心通道 | 各形变按权重计算，不由身体是否抬手直接开关。眨眼与笑眼互斥，说话时降低嘴角权重。 | 缺形变时安全跳过，微笑与大笑、宽圆口与张口之间使用后备映射。 |
| 口型层 | `speechText`、`speechDuration`、角色 `voice`、语气动作口型 | 文字切成音节时间槽，张口、扁口、圆口分别平滑到权重，口型通道独立于躯干和手势。语气动作的惊讶张口、哈欠等通过 `max` 与语音口型叠加。 | 缺扁口或圆口时并入张口，缺全部口型时只保留表情和身体。 |
| 次级运动层 | 关节目标历史、头部转动速度、发链配置 | 肩肘腕指按递增滞后采样历史目标。头颈错峰。头发由头部位移速度驱动两级欠阻尼弹簧，设定阻尼和最大摆角。 | 没有发链不改模型，其他关节弹簧仍工作。减少动态效果时停止发丝更新并只保留一次基础姿势。 |
| 主动反馈层 | 提醒、检索、任务、失败、取消、专注事件 | 短时事件，高优先级反馈可以打断，低优先级排队或受冷却限制。失败和取消使用更小的头部、胸口与重心幅度。 | 没有对应状态信号时不播放，不把普通聊天误标为学习入库。 |

## 4. 状态表

下表中的优先级用于事件层。0 到 30 表示持续状态基线，36 到 100 表示短反馈。所有状态切换都经过 `transitionFrom` 的 170ms 五次曲线混合，再进入通道趋近与弹簧，不存在直接给旋转赋终值的硬切。

| 状态或层 | 进入与退出条件 | 优先级 | 可打断事件 | 基础动作 | 叠加动作 | 表情权重 | 视线策略 | 过渡与恢复 | 降级 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 待机 `idle` | `replyStage` 非思考或写作，未专注，无更高反应时进入。被状态或直接交互替代时退出。 | 0 | 任意反馈、拖拽、状态变化 | 呼吸、缓慢重心、膝盖微屈、手指放松 | 扫视、回正、受控小动作、大号待机动作 | 角色微笑基线、随机眨眼、专注眼为 0 | 鼠标可引导，否则扫视和回正交替 | 170ms 目标混合，动作后至少 0.16 到 0.46 秒恢复 | 无发链跳过头发，无腿骨退化为躯干摆动 |
| 专注 `focusing` | `companion.focusing` 为真进入，结束时退出并发送 `focusDone`。 | 30 | `focusDone`、直接拖拽、失败、取消 | 低声量呼吸和重心，双手低位工作姿势，低头半眯眼 | 手指工作保持、结束时吸气后单手放心口 | 专注眼增强、微笑降低、完成时笑眼提升 | 跟随幅度降为 45%，精度提高 | 焦点进出 170ms，完成动作有独立释放段 | 无工作手所需骨骼时保持头部和眼睛表现 |
| 思考 `thinking` | `replyStage == Thinking`。进入写作、收到回复、取消或失败时退出。 | 28 | `cancel`、`missed`、`listen`、拖拽 | 托腮、辅助臂折回、躯干侧移 | 手指呼吸式颤动、歪头与上望 | 半眯眼、嘴角略收、眼睛上移 | 光标注意力 42%，偏向思考方向 | 进入约 0.42 秒包络，反馈打断后弹簧回稳 | 缺手骨只保留头胸表情 |
| 整理回答 `preparing` | `replyStage == Writing`，收到回复后退出。 | 24 | 回复到达、取消、失败、拖拽 | 头部微压、眼睛下移、轻预备手势 | 小幅介绍手势与呼吸 | 轻微微笑与期待 | 注意力 42% | 状态切换 170ms | 通用模型只有头部和胸部轻压 |
| 回答 `talking` | `speak()` 设置 `Talking` 到回复时长结束。新回复会更新反应序号并重置阶段。 | 交互事件高于状态 | 用户拖拽、更高优先级反馈、新回复 | 角色基础站姿 | 五种语气各自手位与头部节拍 | 对应语气微笑、笑眼、眯眼，说话时减弱嘴角 | 注意力随说话逐渐增加，仍可扫视回正 | 每帧口型平滑，动作结束用弹簧回稳 | 口型缺失并入已有元音形变 |
| 被纠正 | `tone == incorrect`，也可由 `concern` 状态表达。 | 回答语气置于状态层 | 任意更高优先级反馈、新回复 | 一手立掌、眯眼、嘴角降低、头部小幅否定 | 否定节拍与胸前手位 | 专注眼提高，微笑与开心降低 | 注意力 32% 到 80% 渐增 | 手势保持后有释放，之后回稳 | 缺形变时靠头部与身体仍可辨识 |
| 困惑或疑惑 | 动作反馈 `confused` 或思考中的不对称头部与眼睛组合。 | 预览反馈按默认 50 | 拖拽、更高优先级反馈 | 单手疑问指向、头歪、目光偏移 | 眉眼间隔和身体侧倾 | 半眯眼，嘴角略压 | 目光看向提问方向 | 单次动作结束后回到当前状态 | 无手指骨只做头胸 |
| 庆祝 | `cheer` 反馈或 `celebrate` 状态。 | 84 | 拖拽、`settle`、更高优先级直接事件 | 单手高举、另一手放心口、轻微弹跳 | 多个小拍点和手掌开合 | 大笑、笑眼、微笑共同提高 | 注意力降为 45% | 约 2.6 秒包络，之后恢复 0.34 秒 | 双手不可用时用单手和表情 |
| 等待确认 | `agentApproval` 非空传入 `waitingConfirmation`。清空或执行反馈时退出。 | 0 作为姿态权重，反馈仍可叠加 | 任意反馈、审批结果后的状态变化 | 在原站姿上略抬头、轻歪身 | 眼眉轻微期待移动和小幅重心 | 微笑小幅增加 | 保留跟随和待机扫视 | 权重时间常数 4.8 秒进入和退出 | 无额外骨骼需求 |
| 勿扰 `quiet` | `doNotDisturb` 为真传入环境 `quiet`。关闭后恢复。 | 环境层，不是阻断事件层 | 环境切换或用户直接交互 | 呼吸降速降幅，持续存在 | 更慢更小的重心、腕指跟随 | 表情保持低权重 | 暂停跟随光标，只保留低频扫视 | 模式切换重置头发并清空低频累加器 | 不依赖任何可选骨骼 |
| 拖拽中 | 左键移动超过阈值后 `paused` 为真并收到 `lift`。释放收到 `settle`。 | `lift` 100，`settle` 92 | 拖拽高优先级只被后续直接事件替代，释放优先回稳 | 垂臂收回、肘微屈、重心压低 | 头部随夹持轻抬，重心水平分量减弱 | 微笑略收，保持警觉 | 暂停光标跟随 | `lift` 0.55 秒，释放有 0.4 秒恢复余量 | 没有手臂时只压低重心 |
| 打开主面板 | `chat.visible` 传入 `panelOpen`。关闭面板后退出。 | 0 姿态层 | 任意反馈可暂时压下姿态权重 | 轻向主面板侧转胸和头 | 微笑小幅增加，保持倾听 | 微笑增加约 0.035 | 继续鼠标跟随和待机扫视 | 时间常数 5.2 秒，离开同样平滑 | 只使用躯干头部通道 |
| 学习入库或任务进度 | 当前由 `localTaskFeedback` 的 `taskStart` / `taskDone` 承担进度提示。自动知识提炼的独立活动信号尚需后端确认。 | `taskStart` 46，`taskDone` 58 | 直接拖拽、更高优先级反馈 | 单手轻指向任务方向，头微低 | 完成时点头和小笑 | 开始专注眼略增，完成微笑增加 | 保持当前视线策略 | 0.2 秒左右恢复余量，冷却抑制重复提示 | 无独立后端属性时不伪造该状态 |
| 检索中 | `knowledgeQueryPending` 为真发送 `inspect`。 | 44 | 直接拖拽、失败、取消、更高优先级反馈 | 头左右观察后停顿 | 单侧视线先走，头后跟 | 半眯眼增加 | 先看一侧再回看另一侧 | 1.55 秒动作，结束后回稳 | 只做眼睛和头也能表达 |
| 失败 | `replyFailed` 或本地任务 `error` 发送 `missed`。 | 66 | 直接拖拽或更高优先级反馈 | 小幅摇头、头微垂、嘴角降低 | 眯眼与轻微胸肩下沉 | 微笑下降、专注眼增加 | 保持当前状态视线 | 1.26 秒短反馈，恢复 0.24 秒 | 不需要可选骨骼 |
| 主动提醒 | `dailyReminder` 非空并允许打断时发送 `reminder`。 | 60 | 用户直接交互、拖拽、更高优先级反馈 | 安静点头并歪头倾听 | 小幅胸口和重心侧移 | 微笑与轻微笑眼 | 不减慢当前跟随 | 1.75 秒轻动作，冷却 0.8 秒 | 仅头部、胸部和表情 |

## 5. 混合、打断与回稳规则

1. 事件先进入 `selectAction`。`actionPolicies` 给出每类反馈的优先级、冷却和恢复时长。未列出的预览动作使用默认优先级 50，预览模式跳过优先级和冷却，以便在角色页连续查看。
2. 新事件优先级高于当前动作时立即抢占。低优先级事件不会截断高优先级动作，而是进入唯一等待槽。等待槽只保留优先级更高或同优先级更新的事件。
3. 当前动作经过自己的持续时长后释放叠加目标。若等待槽尚有不超过 4 秒的事件，`activatePending` 在原动作结束后启动它。被更高优先级直接事件打断时清空旧等待项。
4. 同类事件在策略冷却时间内被静默忽略，防止系统状态抖动反复点头。触摸还有 `PetSprite.qml` 的 920ms 同类冷却。
5. 每次动作开始都写入 `recoveryUntil = 开始时间 + 动作时长 / 角色语速 + 策略恢复时长`。恢复期间关闭自动待机大动作，让弹簧自然把肩、肘、腕、手指和头带回基础层。
6. 状态变化或反馈到达时，先把上一帧目标历史最后一项保存为 `transitionFrom`，随后用 170ms 五次曲线把新旧目标混合。`applyLimbDynamics` 再对目标做历史延迟采样、指数趋近和欠阻尼弹簧积分。
7. 根部、脊柱、肩、肘、腕、手指的滞后分别为 0、0.035、0.08、0.125、0.17、0.22 秒。头部目标再延迟 0.045 秒交给颈部弹簧，因此没有所有骨骼同时启动和停止的机械感。
8. 持续上下文权重 `presence` 和 `waiting` 独立于短反馈，以不同时间常数进入和退出。它们只改动少量头胸与表情通道，不覆盖当前手势。
9. 同时运行的短反馈动作最多 1 个，等待槽最多 1 个。基础生命、状态姿势、面板或等待权重、表情和口型都写入同一帧目标，不另外启动并行动画对象，也不存在多层固定动作同时播放后互相覆盖的情况。

## 6. 待机非重复策略

`AvatarMotion.js` 已不再直接调用 `Math.random()`。`create(performance, feedbackSerial, seed)` 从种子建立 xorshift 状态，测试可固定种子复现，真实桌宠每次加载生成一次会话种子。

| 项目 | 节奏与范围 | 变化方式 |
| --- | --- | --- |
| 呼吸 | `sin(pulse * 1.64)` 与 `sin(pulse * 0.74)` 按 0.72 / 0.28 混合 | 两个不可公度周期叠加，角色 `tempo` 改变整体速度。 |
| 重心 | 每个会话取 12.4 到 15.8 秒周期 | 相位加随机偏移。左右停留与往返过渡按周期比例缩放。 |
| 主摆动 | 0.58 与 0.91 频率叠加 | 与呼吸频率错开，由角色活力和环境能量缩放。 |
| 手腕与手指 | 1.63 与 1.41 两个接近但不同的频率 | 左右相位和滞后不同，幅度随基础层能量降低。 |
| 小动作 | 每次间隔约 3.9 到 7 秒并受角色语速和环境节奏缩放 | 左右交替，先松肘，再动腕和手指。 |
| 大号待机动作 | 每 8 到 15 秒最多一次 | 从打哈欠、伸懒腰、偷看、挠头、摊手、托腮六种中前进 1 到 5 个位置，保证不连续重复。幅度取 0.54 到 0.68。恢复段、按压、拖拽、预览和勿扰时禁止。 |
| 眨眼 | 每 2.65 到 4.95 秒，按角色语速和环境节奏缩放 | 14% 概率在下一次眨眼后追加一个间隔 0.235 秒的短眨眼。动作闭眼通道可与眨眼取最大值。 |
| 扫视 | 首次 1.4 到 3.6 秒，之后每 0.85 到 1.75 秒换目标，再停留 1.3 到 3.4 秒回正 | 水平目标约正负 0.07 到 0.25，垂直约负 0.09 到 0.11。眼睛以 19 和 18 的趋近速度先到，头由弹簧慢跟。 |
| 勿扰 | 节奏乘 0.55，能量乘 0.42 | 呼吸和微小重心继续存在，大号待机动作关闭，程序步进经验累加后约 30Hz 更新。 |

## 7. 表情与口型驱动

### 7.1 形变权重

`StudyAvatar.qml` 每帧把角度与口型通道转换为以下权重，`applyMorph` 会把结果限制在 0 到 1 并跳过模型未导出的形变。

| 形变 | 权重来源 |
| --- | --- |
| `morph_blink` | `max(眨眼包络, actionBlink)`。 |
| `morph_happy_eyes` | `(1 - blink) * happy`，避免眨眼和笑眼同时叠加。 |
| `morph_focus_eyes` | `(1 - blink) * squint * (1 - 0.78 * happy)`。 |
| `morph_smile` | `smile * (1 - 0.83 * speaking)`，若模型缺大笑形变则吸收 42% 的大笑权重。 |
| `morph_laugh` | `laugh * (1 - speaking)`，若模型缺微笑形变则吸收 58% 的嘴角权重。 |
| `morph_talk_open` | `open + 缺扁口时的 wide * 0.35 + 缺圆口时的 round * 0.7`。 |
| `morph_talk_wide` | `wide`，每个元音通道乘角色 `voice` 和 0.24。 |
| `morph_talk_round` | `round`，每个元音通道乘角色 `voice` 和 0.30。 |

`smile`、`happy`、`squint`、`laugh`、`eyeX`、`eyeY` 是表情角度通道，`blink`、`open`、`wide`、`round` 是独立时间通道。说话时 `speaking` 为三类口型权重之和的上限 1，用来压低微笑，避免嘴角与大口型互相挤压。

### 7.2 文字到口型

`speechCues(text)` 截取前 180 个字符，切成英文单词、标点和单个非 ASCII 字符，最多取前 40 组。英文取元音组，中文等字符取字符编码模 5 的形状倾向。`o/u` 或第四种变体走圆口，`i/e` 或第三种变体走扁口，其余走张口。标点产生 0.28 秒闭嘴时间槽，其他槽长 0.13 到 0.222 秒。这是基于文字与标点的估算，不是拼音或音素级分析。

`speechAt(track, elapsed, duration)` 在开始留 0.15 秒、结束留 0.36 秒渐入渐出，把文字时间槽压缩或拉伸到回复时长，最多压缩到原时长的 1/1.55。每个音节先升后降，最后经过 23 的指数趋近更新 `open / wide / round`。表情动作自带的张圆嘴、闭眼呼气等口型在 `max(state.open, actionOpen)` 中等叠，不驱动躯干。

### 7.3 眨眼和视线独立层

眨眼只写 `blink` 与 `actionBlink`，不改变头部目标。视线由 `gazeX / gazeY`、状态的 `eyeX / eyeY`、角色 `gaze` 和注意力系数组成。眼睛骨骼直接按 `eyeAngles` 的上下左右限幅转动，头部的目标得到同一视线信号后再通过 12.1 到 11.6 的弹簧组延迟跟随。没有眼睛骨骼的导入模型会把少量视线加到头部偏转上。

## 8. 接口与伪代码

实际接口保持原有 `Motion.create` 和 `Motion.step` 兼容，只增加可选种子和环境字段。

```text
create(performance, feedbackSerial, seed)
    -> state { time, phase, pose, action, pendingAction, randomState,
               recoveryUntil, presence, waiting, values, targetHistory, springs }

step(state, pose, reaction, dt, input, style) -> frame
input = { x, y, trackingCursor, pressed, dragging,
          feedback, feedbackSerial, previewing,
          leftArm, rightArm, speechText, speechDuration, speechTone,
          ambient, panelOpen, waitingConfirmation }
frame = { angles, neck, breath, blink, gazeX, gazeY, open, wide, round }
```

```text
selectAction:
    if no new feedback: return
    normalize click -> nod, head -> headPat
    if feedback empty: clear action and pending: return
    if current action active and incoming priority < current priority:
        replace pending only when incoming priority >= pending priority
        return
    clear pending
    if incoming repeated within cooldown: return
    begin action, write recovery deadline

activatePending:
    if current action still active: return
    take pending within 4 seconds
    begin pending action with its original capabilities

step:
    advance seeded clock and detect pose or reaction change
    snapshot last target for transition blending
    selectAction -> activatePending
    build ambient target from idle, state, feedback and context layers
    if quiet: energy 0.42, cadence 0.55, no large idle actions
    update saccade target with dwell and recenter alternating intervals
    sample lagged targets and integrate damped springs at up to 120Hz substeps
    compute speech visemes independently and smooth them toward targets
    return channels for StudyAvatar baking
```

实际事件策略表位于 `AvatarMotion.js` 的 `actionPolicies`，环境策略位于 `ambientProfiles`。`PetSprite.qml` 只负责交互事件、回复和计时器，`Main.qml` 把勿扰、面板、等待审批和主动提醒映射为输入。动作结束后自动恢复基础层由同一状态对象的弹簧完成，无需外部重启动画。

## 9. 迭代优先级与落地状态

| 阶段 | 内容 | 状态 |
| --- | --- | --- |
| 1 | 会话种子、受控小动作和扫视、周期错开、静音环境、30Hz 轻量更新。 | 已实现并加入无界面回归。 |
| 2 | 反馈策略、优先抢占、单槽队列、冷却、恢复保护、面板与等待确认姿态、主动提醒。 | 已实现，未改变现有手势与状态名称。 |
| 3 | 五语气表情与手势、三路口型、独立眨眼与视线、缺失形变后备。 | 在原实现上补强，保持原 20 动作与 5 语气回归。 |
| 4 | 肩肘腕指延迟、头颈错峰、头发弹簧、拖拽收臂与主动轻反馈。 | 复用原有求解器，并补充提醒反馈和缺失形变降级。 |

未引入新动画框架、模型、动作文件或后端状态。自动知识提炼若需要独立持久动画，需要先在 C++ 暴露活动属性，再由 `Main.qml` 传入。

## 10. 验收标准与自动化

| 验收项 | 自动化证据 |
| --- | --- |
| 连续待机不连续重复同一大动作，间隔不小于 8 秒，幅度有变化。 | `tools/check_avatar_motion.mjs` 使用固定种子模拟 50 秒，记录 `idleActionStarted / idleActionKind / idleStrength`。 |
| 相同种子可复现，不同会话的节奏和扫视计划不同。 | 同脚本比较两个会话的周期、首次待机计划和首次扫视时间。 |
| 动画代码不使用不可控 `Math.random()`。 | 脚本检查 `AvatarMotion.js` 无该调用，真实会话种子只由 `PetSprite.qml` 生成一次。 |
| 勿扰降低幅度和频率但不静止。 | 脚本比较普通与 `quiet` 八秒的头部、重心、腕部活动范围，并断言不启动大号待机动作。 |
| 状态切换与抢占不硬切。 | 原状态回稳检查、语气最大帧差检查、优先级交接帧差检查、姿态层帧差检查，上限均为单帧 1.5 角度或通道单位。 |
| 高优先级立即抢占，低优先级排队并在释放后播放，同类事件受冷却约束。 | 脚本验证 `inspect → lift` 抢占、`focusDone → listen` 延迟播放、重复 `inspect` 被冷却丢弃后恢复。 |
| 思考和回答各自叠加表情，五种回答语气手位不同。 | 原脚本逐通道检查，并确认五个最终姿势字符串互不相同。 |
| 口型混合张口、扁口、圆口，并在时长结束后闭嘴。 | 脚本模拟带中英文与标点的回复，检查三种最大权重和结束后的残余小于 0.03。 |
| 缺失骨骼或表情不报错。 | `StudyAvatar.qml` 的能力判断与 `applyMorph` 跳过缺失属性，真实模型渲染审计覆盖 23 个可见模型。 |
| 只有得意双手叉腰，伸懒腰辅助臂自然垂放。 | 原真实模型手臂测试与源码语义检查继续通过。 |
| 同时运行的动画数量有上限。 | 短反馈最多 1 个活动动作加 1 个等待事件，其余层共用一个目标通道集合。仅在可见且未减少动态时运行 `FrameAnimation`，单步 `dt` 上限 0.05 秒，弹簧子步上限 120Hz，勿扰约 30Hz 更新，发链只处理模型声明的关节。 |

