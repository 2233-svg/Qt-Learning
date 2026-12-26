#pragma once

#include <array>
#include <string_view>

// 每个特性先做可对照的小实验，再用于 scenario_catalog 中的独立场景题。
struct FeatureGuidance {
    std::string_view id;
    std::string_view prediction;
    std::string_view experiment;
};

inline constexpr std::array featureGuidance{
    FeatureGuidance{"11.01", "auto 会保留初始化表达式的引用吗？", "在示例中对同一变量分别声明 auto 副本和 auto& 引用，修改后比较原值。"},
    FeatureGuidance{"11.02", "weak_ptr 会增加共享所有者计数吗？", "分别增加 shared_ptr 副本和 weak_ptr 观察者，比较 use_count，再释放所有者。"},
    FeatureGuidance{"11.03", "移动后的对象是否仍然存在？", "输出移动前后的目标值；对移后对象重新赋值，验证它仍可正常使用。不要假定移后字符串必为空。"},
    FeatureGuidance{"11.04", "范围循环的变量是副本还是元素本身？", "将按值循环变量改为引用，给元素加一，对照容器内容。"},
    FeatureGuidance{"11.05", "捕获时刻的值与调用时刻的值相同吗？", "先创建值捕获和引用捕获的两个 lambda，再修改外部变量并分别调用。"},
    FeatureGuidance{"11.06", "大括号初始化和括号初始化会选择相同的 vector 构造吗？", "比较 vector<int>(3, 7) 和 vector<int>{3, 7} 的 size 与元素。"},
    FeatureGuidance{"11.07", "nullptr 与整数 0 参与重载时有何区别？", "给示例增加 int 和指针两个重载，分别传 0 与 nullptr，比较调用目标。"},
    FeatureGuidance{"11.08", "两个 enum class 中同名枚举项能混用吗？", "先显式转换输出枚举底层值，再尝试跨枚举赋值并阅读编译错误，最后恢复。"},
    FeatureGuidance{"11.09", "constexpr 函数每次调用都必须在编译期计算吗？", "分别传常量和运行时变量调用同一函数，核对两个结果。"},
    FeatureGuidance{"11.10", "委托构造后还会再构造一次完整对象吗？", "在目标构造和委托构造函数体各加输出，比较调用次序。"},
    FeatureGuidance{"11.11", "delete 的复制构造会在运行时失败还是编译时拒绝？", "尝试复制被禁止复制的对象，确认诊断位置，然后恢复可编译版本。"},
    FeatureGuidance{"11.12", "没有参数时递归模板靠什么停止？", "分别调用零个、一个、三个参数的版本，观察基例与递归。"},
    FeatureGuidance{"11.13", "线程顺序不固定，最终总数仍能固定吗？", "保留锁并改变循环次数，检查 join 后总数。不要删除锁制造未定义行为。"},
    FeatureGuidance{"14.01", "泛型 lambda 是运行时猜类型还是编译时实例化？", "用整数和浮点输入调用同一 lambda，比较结果类型与数值。"},
    FeatureGuidance{"14.02", "变量模板会为不同类型提供独立实例吗？", "读取同一变量模板的两种类型实例，比较 sizeof 与值。"},
    FeatureGuidance{"14.03", "constexpr 循环可以处理零次迭代吗？", "增加输入 0 和 1 的编译期检查，再与运行时调用对照。"},
    FeatureGuidance{"14.04", "数字分隔符会改变数值吗？", "用二进制、带分隔符十进制和普通十进制表示同一数，验证相等。"},
    FeatureGuidance{"14.05", "decltype(auto) 会保留返回表达式的引用吗？", "比较按值返回与括号包裹变量的 decltype(auto) 返回；修改引用后检查原值。"},
    FeatureGuidance{"14.06", "deprecated 会阻止编译还是提供迁移提示？", "调用被弃用接口并阅读构建日志，再换成推荐接口比较结果。"},
    FeatureGuidance{"14.07", "unique_ptr 被移入 lambda 后，原变量还能拥有资源吗？", "使用初始化捕获移动资源，调用前检查原指针，调用内检查被捕获资源。"},
    FeatureGuidance{"17.01", "结构化绑定默认会修改源对象吗？", "比较 auto [a,b] 与 auto& [a,b] 修改成员后的源对象。"},
    FeatureGuidance{"17.02", "if constexpr 没选中的分支也会实例化吗？", "分别用数字类型和字符串类型调用模板，核对所选分支。"},
    FeatureGuidance{"17.03", "optional<int>{0} 与 nullopt 相同吗？", "分别处理空结果和有值 0，先检查 has_value 再读取。"},
    FeatureGuidance{"17.04", "visit 根据保存的实际类型选择哪个操作？", "依次给 variant 放入每个候选类型，再用同一访问器输出。"},
    FeatureGuidance{"17.05", "any_cast 类型不一致会自动转换吗？", "保存整数后先按正确类型读取，再使用指针形式尝试读取字符串并检查空指针。"},
    FeatureGuidance{"17.06", "string_view 拥有字符存储吗？", "在原字符串仍存活且不重分配的前提下修改一个字符，比较视图内容。"},
    FeatureGuidance{"17.07", "路径拼接会自动创建目录或文件吗？", "构造带空格的路径并读取 filename、extension；将路径构造与真实 exists 检查区分。"},
    FeatureGuidance{"17.08", "两个翻译单元看到的 inline 变量地址相同吗？", "把两处读取改成输出地址，对照本文件和 config.cpp 返回的地址。"},
    FeatureGuidance{"17.09", "类模板参数推导是否改变元素类型？", "比较显式类型与推导出的 pair 或 vector，用 static_assert 验证类型。"},
    FeatureGuidance{"17.10", "apply 会把 tuple 当作一个参数传入吗？", "让函数接收多个参数，再将 tuple 的对应元素展开调用；换一个元素核对结果。"},
    FeatureGuidance{"20.01", "不满足 concept 的调用在哪里被拒绝？", "给约束函数传合法类型，再尝试不满足约束的类型，阅读诊断后恢复。"},
    FeatureGuidance{"20.02", "view 会立即复制并计算全部元素吗？", "创建过滤 view 后、遍历前修改源容器中的值，观察遍历结果。"},
    FeatureGuidance{"20.03", "创建协程后会一次性产生所有值吗？", "记录每次恢复与产出，先只取两个值，再观察协程资源何时释放。"},
    FeatureGuidance{"20.04", "模块消费者能调用不带 export 的 add 吗？", "删掉 add 前的 export，查看调用方的编译诊断后恢复。再改 multiply，观察 square 的输出。"},
    FeatureGuidance{"20.05", "三路比较遇到相等对象会返回什么？", "对相等、小于、大于三组值比较，再检查由比较派生出的关系运算。"},
    FeatureGuidance{"20.06", "constexpr 求值里分配的内存可以泄漏到求值结束后吗？", "对空输入和非空输入执行示例的 constexpr 算法，核对编译期结果。"},
    FeatureGuidance{"20.07", "格式化宽度会截断数值还是补齐显示？", "改变宽度、精度和对齐，比较结果字符串长度与原数值。"},
    FeatureGuidance{"20.08", "span 修改的是独立副本还是原数组？", "取一个子 span 修改首项，比较原数组；访问前检查 span 长度。"},
    FeatureGuidance{"20.09", "request_stop 是强制终止线程吗？", "在循环中检查 stop_token，记录请求前后完成的工作，并等待线程收尾。"},
    FeatureGuidance{"20.10", "constexpr 标准算法能同时用于运行时输入吗？", "对同一小数组分别做编译期检查和运行时输出。"},
    FeatureGuidance{"23.01", "expected 中的值 0 和错误相同吗？", "覆盖正常结果、结果为 0、除数为 0 三条路径，先判断再读取。"},
    FeatureGuidance{"23.02", "print 与 println 对结尾换行的处理相同吗？", "交替调用两者输出短文本，对照完整标准输出。"},
    FeatureGuidance{"23.03", "if consteval 判断的是参数是否常量吗？", "给 constexpr 初始化和普通运行时调用传同样的字面量，对照两条路径。"},
    FeatureGuidance{"23.04", "显式对象参数怎样表达对象的 const 与引用属性？", "分别用可变对象和 const 对象调用访问接口，验证允许的修改。"},
    FeatureGuidance{"23.05", "likely 会改变条件的真假或结果吗？", "保持输入相同，对照有无分支提示的结果。性能必须另做 Release 测量。"},
    FeatureGuidance{"23.06", "mdspan 的行列下标怎样映射到底层一维存储？", "修改一个二维位置，再核对底层数组哪个元素改变；视图本身不拥有存储。"},
    FeatureGuidance{"20.11", "通过视图得到的引用能直接修改计划中的待办吗？", "把加时从 5 改为 10，比较右侧任务清单。完成过的任务不应被调整。"},
};
