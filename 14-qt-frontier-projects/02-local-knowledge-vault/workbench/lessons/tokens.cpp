#include "lesson_trace.hpp"
#include "ranker.h"

int main()
{
    const QString text = "Qt signal and slots";
    const auto tokens = vault::tokenize(text);
    QStringList observed;
    for (const auto& token : tokens) {
        observed.append(token);
        lesson::step("读取词项", {{"原文", text.toStdString()},
            {"当前词项", token.toStdString()}, {"已显示的词项", observed.join(" | ").toStdString()}});
    }
    if (tokens.isEmpty())
        lesson::step("没有可搜索的词项", {{"原文", text.toStdString()}});
}
