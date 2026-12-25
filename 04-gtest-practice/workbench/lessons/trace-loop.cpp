// 学习目标：用 SCOPED_TRACE 为循环内相同断言添加上下文。
// 动手实验：把 samples 中的 100 改成 101，查看失败记录里的 index 与 sample。
// 运行前预测：多组数据在同一行断言，怎样区分失败来源？
// 验收：原版全部通过；改成 101 后，上界断言失败，报告包含 index=2、sample=101。

#include "lesson_trace.hpp"

#include <gtest/gtest.h>

TEST(Percentage, ChecksEachSample)
{
    const int samples[] = {0, 50, 100};
    for (std::size_t index = 0; index < std::size(samples); ++index) {
        SCOPED_TRACE(testing::Message() << "index=" << index << ", sample=" << samples[index]);
        EXPECT_GE(samples[index], 0);
        EXPECT_LE(samples[index], 100);
    }
    lesson::step("同一个测试检查了整组样本", {{"输入数", lesson::number(std::size(samples))}});
}
