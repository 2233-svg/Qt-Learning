#include "lesson_trace.hpp"
#include "workflow.h"

int main()
{
    const auto result = agent::planWorkflow({{"report", "报告", 0, {"missing"}}});
    lesson::step("规划结果", {{"可运行", lesson::yes(bool(result))}, {"原因", result.error}});
}
