# 阅读原文时需要修正的地方

来源：[知离叶：C++ 新特性总结：从 C++11 到 C++23](https://www.cnblogs.com/zhiliye/p/19879062)，阅读日期 2026-11-10。
各题的 article_demo.hpp 按原文的主题和核心例子改写，独立练习的接口仍保存在 exercise.hpp。以下说明列出原文片段中需要留意的标准版本和编译问题。

| 原文章节 | 修正与本项目处理 |
| --- | --- |
| 11.2 智能指针 | `make_unique` 从 C++14 才引入。C++11 用显式 unique_ptr 构造，14.07 再练习 make_unique。 |
| 11.3 移动语义 | 原片段不含成员声明和析构等完整资源管理。练习用 unique_ptr 持有资源，禁止复制并默认 noexcept 移动。`std::move` 本身只是转换，不能普遍假定被移动的 vector 为空。 |
| 11.8 枚举 | `Red` 和 `Apple` 名称不同，本身不冲突；传统枚举在相同作用域使用相同枚举项名称才会冲突。enum class 还避免隐式整数转换。 |
| 14.1 泛型 lambda | 两个字符串字面量不能直接用 `+` 拼接；使用 `std::string` 操作数。 |
| 14.3 constexpr | `constexpr int arr[120];` 未初始化不合法；练习用 static_assert 验证常量表达式。 |
| 17.1 结构化绑定 | C++17 就可以用 `auto& [x,y]` 修改原对象；值绑定则修改副本。无需等 C++26。 |
| 17.3 optional | 未检查的 `.value()` 可能抛异常；先判断或用 value_or。 |
| 17.5 any | 原文连续把 vector 中的值 any_cast 为 int/string 会直接抛异常；练习用指针形式 any_cast，错误类型返回空指针。 |
| 17.6 string_view | 视图不拥有数据；所有者必须活得更久。练习同时验证内容与地址。 |
| 20.2 Ranges | 不存在 `views::sort`；先收集到 vector 再用 `ranges::sort`。`views::repeat` 属于 C++23，C++20 可用 iota/take。 |
| 20.3 协程 | 标准 std::future 没有直接提供该示例所需的 promise_type 支持；生成器还必须管理 coroutine_handle、resume/destroy、异常和终止状态。本项目提供完整最小生成器。 |
| 20.4 模块 | 优势与实际编译性能依赖工具链及工程结构。模块需要真正编译接口与依赖扫描，本项目给出独立目标。 |
| 20.5 三路比较 | 手写 `<=>` 不会自动提供 `==`；默认化 `<=>` 通常可隐式生成 `==`。本项目采用默认化版本。 |
| 20.6 constexpr | constexpr lambda 从 C++17 引入；C++20 的 throw 表达式不能在实际常量求值路径执行，并非通用编译期异常处理。C++20 vector 动态分配必须在该常量求值结束前释放，不能直接保存带动态存储的非空 constexpr vector。练习返回求和结果。 |
| 20.7 format | 调试呈现 `{:?}` 属于 C++23 增强；C++20 练习使用普通格式化说明符。 |
| 20.8 span | vector 没有 subspan 成员；先构造 span 再切片。视图不延长容器生命周期。 |
| 20.10 constexpr 算法 | sort 返回 void，不能 `constexpr auto sorted = std::sort(...)`；在 constexpr 函数中排序局部 array 后返回 array。 |
| 23.1 expected | 没有 `std::errc::division_by_zero` 枚举项；练习用 string 错误类型。同时约定不涉及 INT_MIN/-1 的有符号除法溢出。 |
| 23.2 print | `std::print` 有标准输出和 FILE* 重载，不能把 filebuf 直接传入；练习捕获 FILE* 输出验证。 |
| 23.3 if consteval | 应在可常量求值的 constexpr 函数中对比两条路径；普通 void test 不会因此自动变成编译期函数。 |
| 23.4 显式对象参数 | 合法写法为 `value(this const Box& self)`，没有尾随 const，也不是 `const this Box&`。 |
| 23.5 分支属性 | `[[likely]]` / `[[unlikely]]` 属于 C++20；保留 23.05 编号仅为对齐原文章节。属性是优化提示，不改变结果。 |
| 23.6 mdspan | mdspan 默认数据句柄是元素指针；使用平坦 int[6] 构造 2×3 视图，不直接把 int[2][3] 当作 int*。 |

版本支持不仅取决于 `/std:c++latest` 或 `-std=c++23`，还取决于标准库。可选库特性通过标准特性宏检测，并在运行时明确显示 SKIP。显式对象参数使用 CMake 真实编译探测；根目录手写 VS 工程对已验证的 MSVC 19.44+ 提供后备判定，因为部分 MSVC 接受语法却未定义相应宏。
