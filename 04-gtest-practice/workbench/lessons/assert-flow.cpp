// 学习目标：对比非致命与致命失败后能否继续当前测试。
// 动手实验：按注释制造失败，对照两个用例是否执行末尾观测点。
// 运行前预测：ASSERT 失败会停止整个测试程序还是当前测试函数？
// 验收：默认用例通过；失败实验中 EXPECT 继续、ASSERT 提前返回。

#include "lesson_trace.hpp"

#include <gtest/gtest.h>

TEST(AssertionFlow, ExpectReachesTheNextLine)
{
    const int input = 2; // 尝试改为 0。
    EXPECT_GT(input, 0);
    lesson::step("EXPECT_GT 后仍执行这一行", {{"输入", lesson::number(input)}});
}

TEST(AssertionFlow, AssertProtectsTheNextLine)
{
    const int input = 2; // 同时改为 0，比较有无“后续步骤”。
    ASSERT_GT(input, 0);
    lesson::step("通过前置条件后才继续", {{"输入", lesson::number(input)}});
}
