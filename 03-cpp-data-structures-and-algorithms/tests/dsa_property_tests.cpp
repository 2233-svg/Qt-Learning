#include "algorithms.hpp"

#include <gtest/gtest.h>

#include <algorithm>
#include <climits>
#include <random>
#include <vector>

TEST(LinearSearch, HandlesEmptyAndExtremeValues)
{
    EXPECT_EQ(dsa::linear_search({}, INT_MIN), 0U);
    const std::vector<int> values{INT_MIN, -1, 0, INT_MAX};
    EXPECT_EQ(dsa::linear_search(values, INT_MIN), 0U);
    EXPECT_EQ(dsa::linear_search(values, INT_MAX), 3U);
    EXPECT_EQ(dsa::linear_search(values, 1), values.size());
}

TEST(BinarySearch, ReturnsTheFirstDuplicate)
{
    const std::vector<int> values{INT_MIN, 2, 5, 5, 5, INT_MAX};
    EXPECT_EQ(dsa::binary_search_index(values, 5), 2U);
    EXPECT_EQ(dsa::binary_search_index(values, INT_MIN), 0U);
    EXPECT_EQ(dsa::binary_search_index(values, INT_MAX), 5U);
    EXPECT_EQ(dsa::binary_search_index({}, 5), 0U);
}

TEST(BinarySearch, MatchesLinearReferenceOnRandomSortedInputs)
{
    std::mt19937 random(20261223);
    std::uniform_int_distribution<int> sizeDistribution(0, 32);
    std::uniform_int_distribution<int> valueDistribution(-20, 20);
    for (int test = 0; test < 250; ++test) {
        std::vector<int> values(static_cast<std::size_t>(sizeDistribution(random)));
        for (int& value : values)
            value = valueDistribution(random);
        std::sort(values.begin(), values.end());
        const int target = valueDistribution(random);
        EXPECT_EQ(dsa::binary_search_index(values, target), dsa::linear_search(values, target))
            << "fixed seed case " << test;
    }
}

TEST(StableMergeSort, MatchesStandardSortOnRandomInputs)
{
    std::mt19937 random(20261224);
    std::uniform_int_distribution<int> sizeDistribution(0, 64);
    std::uniform_int_distribution<int> valueDistribution(-100, 100);
    for (int test = 0; test < 250; ++test) {
        std::vector<int> actual(static_cast<std::size_t>(sizeDistribution(random)));
        for (int& value : actual)
            value = valueDistribution(random);
        auto expected = actual;
        std::sort(expected.begin(), expected.end());
        dsa::stable_merge_sort(actual);
        EXPECT_EQ(actual, expected) << "fixed seed case " << test;
    }
}

TEST(StableMergeSort, PreservesTheOrderOfEquivalentRecords)
{
    struct Record { int key; int originalIndex; };
    std::vector<Record> records{{2, 0}, {1, 1}, {2, 2}, {1, 3}, {2, 4}};
    dsa::stable_merge_sort(records, [](const Record& left, const Record& right) {
        return left.key < right.key;
    });
    ASSERT_EQ(records.size(), 5U);
    EXPECT_EQ(records[0].originalIndex, 1);
    EXPECT_EQ(records[1].originalIndex, 3);
    EXPECT_EQ(records[2].originalIndex, 0);
    EXPECT_EQ(records[3].originalIndex, 2);
    EXPECT_EQ(records[4].originalIndex, 4);
}
