// 学习目标：使用 Qt 的 HTML 转义保留用户输入字面内容。
// 动手实验：将 text 改为带 & 与尖括号的文本，观察编码。
// 运行前预测：用户输入的 b 标签是否应该成为界面样式？
// 验收：尖括号和 & 被转义；文本不会作为标签解释。

#include "lesson_trace.hpp"

#include <QString>
int main(){
    const QString text="<b>A & B</b>";
    lesson::step("富文本边界",{{"原文",text.toStdString()},{"转义后",text.toHtmlEscaped().toStdString()}});
}
