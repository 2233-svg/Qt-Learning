#include <gtest/gtest.h>
#include <queue>

class EmptyQueueTest : public testing::Test {
protected:
    std::queue<int> queue;
};

TEST_F(EmptyQueueTest, PushAddsAnItem)
{
    ASSERT_TRUE(queue.empty());
    queue.push(10);
    ASSERT_FALSE(queue.empty());
    EXPECT_EQ(10, queue.front());
}

// 添加一个 TEST_F，检查 pop 后重新 push 的队头。
