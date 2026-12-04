#include <practice/math.hpp>
#include <gtest/gtest.h>
#include <cstdint>
#include <limits>

TEST(CheckedAdd, ReportsOverflowWithoutChangingResult){
    std::int64_t result=77;
    EXPECT_FALSE(practice::checked_add(std::numeric_limits<std::int64_t>::max(),1,result));
    EXPECT_EQ(result,77);
}
TEST(ParseScore, AcceptsOnlyCompleteBoundedDecimal){
    int score=-1;
    EXPECT_TRUE(practice::parse_score("100",score));EXPECT_EQ(score,100);
    EXPECT_FALSE(practice::parse_score("100x",score));
    EXPECT_FALSE(practice::parse_score("101",score));
}
