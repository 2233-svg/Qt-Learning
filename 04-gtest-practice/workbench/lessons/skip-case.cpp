#include <gtest/gtest.h>

TEST(ConditionalTest, UsesAvailableInput)
{
    const bool inputAvailable = false;
    if (!inputAvailable)
        GTEST_SKIP() << "This example has no input yet.";

    const int input = 7;
    EXPECT_GT(input, 0);
}
