// 学习目标：计算实际匹配集合，再记录扫描量，为后续索引实验准备基线。
// 动手实验：把 query 改成 cpp，比较命中数与扫描数。
// 运行前预测：命中少是否代表扫描工作也少？
// 验收：默认只命中 qt 一项，但仍检查全部三项。

#include "lesson_trace.hpp"

int main(){
    const std::vector<std::string> paths{"cpp/basics","qt/widgets","cpp/modern"};
    const std::string query="qt";int scanned=0,hits=0;
    for(const auto& path:paths){++scanned;if(path.find(query)!=std::string::npos){++hits;lesson::step("命中",{{"路径",path}});}}
    lesson::step("基线",{{"扫描",lesson::number(scanned)},{"命中",lesson::number(hits)}});
}
