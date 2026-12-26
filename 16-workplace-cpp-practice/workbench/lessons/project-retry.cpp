#include "lesson_trace.hpp"
#include "retry.hpp"

int main()
{
    workplace::Service service(workplace::Plan::timeout_after_apply);
    const auto accepted = workplace::call_with_budget(service, "project-12", 3, 20, [](unsigned) { return false; });
    lesson::projectCheck("retry", accepted.success && accepted.attempts == 2 && service.writes == 1,
        "丢失首次响应，重试后只留下一个真实写入",
        {{"尝试次数", lesson::number(accepted.attempts)}, {"服务写入次数", lesson::number(service.writes)},
         {"模拟耗时 ms", lesson::number(accepted.elapsed)}});
    workplace::Service tight(workplace::Plan::unavailable);
    const auto expired = workplace::call_with_budget(tight, "project-13", 3, 3, [](unsigned) { return false; });
    lesson::projectCheck("deadline", expired.reason == "deadline" && expired.attempts == 1 && tight.writes == 0,
        "预算耗尽前结束，服务没有写入记录",
        {{"实际结束原因", expired.reason}, {"尝试次数", lesson::number(expired.attempts)}});
}
