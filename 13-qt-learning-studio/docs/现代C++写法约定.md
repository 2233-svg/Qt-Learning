# 本项目的现代 C++ 写法

这份约定适用于 `src/`、独立实验、测试，以及课程 Markdown 里的 C++ 示例。主程序保持 C++17，C++20/23 的特性在独立 target 中学习。现代写法的目标是明确类型、所有权和错误处理，每个语法选择都要能解释。

## 1. 普通函数用尾置返回

```cpp
[[nodiscard]] auto sizeHint() const -> QSize override;
auto paintEvent(QPaintEvent* event) -> void override;
auto main(int argc, char* argv[]) -> int;
```

从左到右读：`auto` 开始函数声明，随后是函数名和参数，`const` 说明不修改对象，`-> QSize` 明确返回类型，`override` 让编译器检查是否确实重写了基类虚函数。这里 `auto` 不是让编译器猜返回类型，`->` 后面已经写清楚。

构造函数和析构函数没有返回类型，因此不写 `auto` 或 `->`。Qt 的 `signals`、Qt Test 的槽和 `Q_INVOKABLE` 声明保留 Qt 常见语法，减少元对象工具链的兼容负担；普通 C++ 成员和事件重写仍统一用尾置返回。

## 2. const、nodiscard 和 noexcept

```cpp
[[nodiscard]] auto id() const noexcept -> const std::string&;
[[nodiscard]] auto transitionTo(DeliveryState next) noexcept -> bool;
```

`[[nodiscard]]` 提醒调用者不要忽略有意义的结果。例如状态转换返回 false 时，调用者需要处理非法转换。`const` 约束对象修改；`noexcept` 承诺异常不离开函数，只用于确实不抛异常的操作。会分配内存或执行 I/O 的函数不能为了“现代”随手标成 `noexcept`。

`const auto result = function();` 适用于初始化表达式已经清楚表达类型的情况；对于单位、接口和边界，`int visitedCount = 0` 等显式类型更直观。不会把所有变量机械地改成 auto。

## 3. 初始化和所有权

```cpp
QApplication app{argc, argv};
auto* const button = new PaintedButton(QStringLiteral("发送"), PaintedButton::Tone::Accent, this);
```

`{}` 初始化用于表达对象构造并阻止隐式窄化。`auto* const` 表示指针本身不再指向别的对象，按钮对象依然可以修改。这个 `new` 由 QObject 父子树托管：`this` 销毁时删除子按钮，不再同时放入 `unique_ptr` 造成双重所有权。

普通业务对象优先用值语义。需要唯一拥有堆对象时使用 `std::unique_ptr`；确实要跨异步边界共同维持寿命时才用 `std::shared_ptr`。回调里保存裸指针不延长对象寿命，必须先明确谁负责让对象活到回调结束。

## 4. 类型和错误

状态用 `enum class`，不让裸整数随意代表业务状态。缺少一个可选值使用 `std::optional`，成功和失败是不同类型时使用 `std::variant`；C++23 实验再对照 `std::expected`。数字解析采用 `std::from_chars` 和结构化绑定，并检查是否消费了全部输入，避免 `42abc` 被当成合法数字。

非拥有的字符参数可使用 `std::string_view`；保存到对象里仍复制为 `std::string`。视图不拥有数据，也不延长临时字符串的寿命。

## 5. 统一格式与学习笔记

项目 `.clang-format` 统一四空格、指针/引用靠类型、花括号和换行。它负责排版，尾置返回类型由代码规范约定，clang-format 不会自动完成这种语义改写。`ReflowComments: Never` 避免自动折叠注释段落。

学习者已经写下的注释和笔记保留；更新示例时，先说明新旧写法的等价关系，再调整代码，不能用格式化覆盖学习过程。课程实现留在 Markdown，实际文件的 TODO 仍由你按阶段补全。
