#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

// 本节只讨论单例：限制对象数量为一个，以及全局共享状态带来的测试/耦合代价。
namespace note_demos {

namespace lesson08 {

class Settings {
public:
    // 函数局部 static 在第一次执行到这里时初始化，后续调用复用同一个对象。
    // C++11 起这种初始化具备线程安全保证；static 对象通常在程序结束时销毁。
    static Settings& instance()
    {
        static Settings singleton;
        return singleton;
    }

    void set_theme(std::string theme) { theme_ = std::move(theme); }
    const std::string& theme() const { return theme_; }

    // 删除拷贝构造和拷贝赋值，防止复制出第二份 Settings，破坏“唯一实例”约束。
    Settings(const Settings&) = delete;
    Settings& operator=(const Settings&) = delete;

private:
    Settings() = default;
    std::string theme_ = "light";
};

} // namespace lesson08

void day08(std::ostream& out)
{
    heading(out, "单例模式：唯一实例和取舍");

    // 两次调用拿到同一地址；first 设置的状态能由 second 读取，验证共享同一个对象。
    // auto 从返回类型推导出 Settings&；& 保留引用，不会复制单例对象。
    auto& first = lesson08::Settings::instance();
    first.set_theme("dark");
    auto& second = lesson08::Settings::instance();
    require(&first == &second && second.theme() == "dark", "局部静态单例行为错误");
    out << "两次获取指向同一对象，主题=" << second.theme() << '\n';
    out << "C++11 起局部静态变量初始化线程安全；单例仍会引入共享状态，测试时要留意。\n";

    // TODO：给 Settings 增加语言字段并验证两次 instance() 调用共享该字段。
    // TODO：尝试在外部写 Settings local;，理解私有构造函数如何阻止创建普通实例。
    // TODO：思考如何在单元测试中重置单例状态；再说出一种不用单例的依赖传递方案。
}

} // namespace note_demos
