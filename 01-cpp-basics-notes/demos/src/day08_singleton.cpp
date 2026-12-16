#include <iostream>

namespace {
class Settings {
public:
    static Settings& instance()
    {
        static Settings only; // 第一次调用时创建，以后返回同一个对象。
        return only;
    }

    int volume = 0;
    Settings(const Settings&) = delete;
    Settings& operator=(const Settings&) = delete;

private:
    Settings() = default; // 外部不能直接构造。
};
}

void day08()
{
    Settings& a = Settings::instance();
    Settings& b = Settings::instance();
    a.volume = 8;
    std::cout << b.volume << '\n';     // 8，共享状态。
    std::cout << (&a == &b) << '\n';   // 1，同一个地址。

    // Settings other;    // 编译错误：构造函数私有。
    // Settings copy = a; // 编译错误：禁止拷贝。
    // C++11 起局部 static 的初始化是线程安全的；volume 的读写不会自动线程安全。
    // TODO：通过 b 修改 volume，再打印 a.volume。
    // TODO：取消上面任一错误示例的注释，观察报错后恢复。
}

#ifndef CPP_NOTES_COMBINED
int main() { day08(); }
#endif
