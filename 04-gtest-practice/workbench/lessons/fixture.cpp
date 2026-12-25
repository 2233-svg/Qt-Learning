#include "lesson_trace.hpp"

#include <gtest/gtest.h>
#include <queue>

// 每次运行 TEST_F 时，GoogleTest 都会创建新的夹具对象，再调用 SetUp。
class QueueTest : public testing::Test {
protected:
    std::queue<int> queue;

    void SetUp() override
    {
        queue.push(10);
        queue.push(20);
    }
};

TEST_F(QueueTest, PopMovesToTheNextItem)
{
    ASSERT_FALSE(queue.empty());
    const int before = queue.front();
    queue.pop();
    ASSERT_FALSE(queue.empty());
    lesson::step("弹出一次后的队列", {
        {"原队头", lesson::number(before)}, {"现队头", lesson::number(queue.front())},
        {"剩余元素", lesson::number(queue.size())},
    });
    EXPECT_EQ(20, queue.front());
}

TEST_F(QueueTest, StartsWithItsOwnQueue)
{
    lesson::step("本用例的初始状态由 SetUp 提供", {{"初始元素数", lesson::number(queue.size())}});
    ASSERT_EQ(2u, queue.size());
    EXPECT_EQ(10, queue.front());
}
