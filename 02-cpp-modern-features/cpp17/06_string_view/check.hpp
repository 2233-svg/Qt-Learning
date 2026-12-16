#pragma once
#include "../../common/lab.hpp"
#include <string_view>
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {

            std::string owner = "hello world";
            auto view = f(owner);
            // data() 返回首字符地址。比较地址可确认视图的开头和 owner 的开头指向同一个字符。
            lab::equal(view, "hello", "切片内容"); lab::require(view.data() == owner.data(), "应为原数据视图");
            lab::equal(f("single"), "single", "无空格"); lab::equal(f(""), "", "空字符串");
}
}
