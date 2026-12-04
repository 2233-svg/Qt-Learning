// ============================================================
// 练习一：基础测试与断言（请你从空文件开始编写全部代码）
// ============================================================
//
// 学习目标：
// 1. 自己添加需要的头文件，并定义一个简单的被测函数 Add(int, int)。
// 2. 使用 TEST(测试套件名, 测试名) 编写至少两个测试。
// 3. 使用 EXPECT_EQ、EXPECT_NE、EXPECT_GT、EXPECT_LE 等断言。
// 4. 实现摄氏温度转华氏温度：F = C * 9 / 5 + 32。
// 5. 实现根据 bool 返回“成功”或“失败”的状态文本函数，并练习字符串断言。
// 6. 使用 EXPECT_NEAR 检查浮点结果；第三个参数是允许的绝对误差。
// 7. 自己设计一个指针前置条件场景，先用 ASSERT_NE 检查非空，再安全解引用。
//
// 建议测试数据：
// - 加法：2+3、-2+-3、0+7。
// - 温度：0 摄氏度应为 32 华氏度；100 摄氏度应为 212 华氏度；
//   37 摄氏度约为 98.6 华氏度（允许很小误差）。
// - 状态文本：true 对应“成功”，false 对应“失败”。
//
// 思考并通过实验回答：
// - EXPECT_* 失败后，当前测试函数还会继续吗？
// - ASSERT_* 失败后，当前测试函数还会继续吗？其他测试还会运行吗？
// - 比较 C 风格字符串内容时，为什么应该使用 GTest 的字符串断言？
//
// 完成标准：本文件至少有 3 个 TEST；所有预期正确的断言通过；
// 另可临时制造一次错误断言，观察报告后再恢复。
#include <gtest/gtest.h>
#include <cstdio>
auto Add(int a, int b) -> int
{
	return a + b;
}

TEST(test1, testAdd)
{
	EXPECT_TRUE(Add(1,2) == 3);
	EXPECT_FALSE(Add(1,2) == 4);
	EXPECT_EQ(Add(1, 2), 3);
	EXPECT_NE(Add(1, 2), 4);
	EXPECT_LT(Add(1, 2), 4);
	EXPECT_LE(Add(1,2), 3);
	EXPECT_GT(Add(1, 2), 2);
	EXPECT_GE(Add(1, 2), 3);
	EXPECT_FLOAT_EQ(1.01f, 1.01f);
	EXPECT_DOUBLE_EQ(1.01,1.01);
	EXPECT_NEAR(1.01, 1.0, 0.02);
	EXPECT_STREQ("ABC", "ABC");
	EXPECT_STRNE("ABC", "ACB");
}

int main(int argc, char **argv)
{
	::testing::InitGoogleTest(&argc, argv);
	return RUN_ALL_TESTS();
}
