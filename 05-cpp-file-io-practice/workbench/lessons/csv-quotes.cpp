#include "file_trace.hpp"

int main()
{
    // 只观察一条已知格式的记录。这里追踪引号内外，完整解析还要校验引号和跨行字段。
    const std::string record = "10,\"北京,海淀\",编辑";
    bool quoted = false;
    std::string field;
    int index = 0;
    for (const char value : record) {
        if (value == '"') {
            quoted = !quoted;
        } else if (value == ',' && !quoted) {
            lesson::fileEvent("read", "CSV 记录", "遇到字段分隔逗号", {{"列号", lesson::number(++index)}, {"字段", field}});
            field.clear();
        } else {
            field += value;
            if (value == ',')
                lesson::fileEvent("read", "CSV 记录", "将引号内的逗号保留在字段里", {{"字段目前是", field}});
        }
    }
    if (quoted) {
        lesson::check(false, "引号未关闭", {{"未完成字段", field}});
        return 1;
    }
    lesson::fileEvent("read", "CSV 记录", "记录末尾提交最后一个字段", {{"列号", lesson::number(++index)}, {"字段", field}});
}
