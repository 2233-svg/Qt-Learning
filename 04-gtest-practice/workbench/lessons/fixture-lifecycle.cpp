#include <gtest/gtest.h>
#include "lesson_trace.hpp"

class SessionTest : public testing::Test {
protected:
    bool active = false;

    void SetUp() override
    {
        active = true;
        lesson::step("SetUp 打开会话", {{"已打开", lesson::yes(active)}});
    }

    void TearDown() override
    {
        active = false;
        lesson::step("TearDown 关闭会话", {{"已打开", lesson::yes(active)}});
    }
};

TEST_F(SessionTest, UsesAnOpenSession)
{
    lesson::step("进入测试体", {{"已打开", lesson::yes(active)}});
    ASSERT_TRUE(active);
}
