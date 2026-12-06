#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

namespace note_demos {

namespace lesson08 {

class Settings {
public:
    static Settings& instance()
    {
        static Settings singleton;
        return singleton;
    }

    void set_theme(std::string theme) { theme_ = std::move(theme); }
    const std::string& theme() const { return theme_; }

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

    auto& first = lesson08::Settings::instance();
    first.set_theme("dark");
    auto& second = lesson08::Settings::instance();
    require(&first == &second && second.theme() == "dark", "局部静态单例行为错误");
    out << "两次获取指向同一对象，主题=" << second.theme() << '\n';
    out << "C++11 起局部静态变量初始化线程安全；单例仍会引入共享状态，测试时要留意。\n";
}

} // namespace note_demos
