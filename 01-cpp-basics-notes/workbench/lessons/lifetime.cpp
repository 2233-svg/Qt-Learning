#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Session {
    const char* name;
    explicit Session(const char* label) : name(label)
    {
        lesson::step("构造资源对象", {{"对象", name}});
    }
    ~Session() { lesson::step("析构资源对象", {{"对象", name}}); }
};

int main()
{
    Session outer("外层");
    {
        Session inner("内层");
        Session last("最后创建");
    }
    lesson::step("已经退出内层作用域", {{"仍在作用域内", outer.name}});
}
