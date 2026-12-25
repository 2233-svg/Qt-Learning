#include <gtest/gtest.h>

int fahrenheit(int celsius)
{
    return celsius * 9 / 5 + 32;
}

TEST(TemperatureTest, ConvertsBoilingPoint)
{
    EXPECT_EQ(212, fahrenheit(100));
}

// 在这里添加一个独立用例，覆盖水的冰点或负温度。
