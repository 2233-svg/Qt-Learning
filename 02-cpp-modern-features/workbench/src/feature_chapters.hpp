#pragma once

#include "scenario_catalog.hpp"

#include <array>
#include <string_view>

struct FeatureChapter {
    std::string_view title;
    std::string_view featureIds;
};

inline constexpr std::array featureChapters{
    FeatureChapter{"1 · 类型、初始化与绑定", "11.01 11.06 11.07 11.08 14.04 14.05 17.01 17.09"},
    FeatureChapter{"2 · 对象构造与资源所有权", "11.10 11.11 11.02 11.03 14.07"},
    FeatureChapter{"3 · Lambda、模板和约束", "11.05 14.01 11.12 14.02 17.02 17.10 20.01"},
    FeatureChapter{"4 · 可选值、变体和错误", "17.03 17.04 17.05 23.01"},
    FeatureChapter{"5 · 遍历、视图与比较", "11.04 17.06 20.08 20.02 20.05 23.06"},
    FeatureChapter{"6 · 编译期计算", "11.09 14.03 20.06 20.10 23.03"},
    FeatureChapter{"7 · 线程、停止和协程", "11.13 20.09 20.03"},
    FeatureChapter{"8 · 接口、路径和输出", "14.06 17.07 17.08 20.04 20.07 23.02 23.04 23.05"},
    FeatureChapter{"9 · 学习计划项目实作", "20.11"},
};

static_assert([] {
    for (const auto& scenario : scenarios) {
        int count = 0;
        for (const auto& chapter : featureChapters) {
            for (std::size_t offset = 0; offset < chapter.featureIds.size(); offset += 6) {
                if (chapter.featureIds.substr(offset, 5) == scenario.id)
                    ++count;
            }
        }
        if (count != 1)
            return false;
    }
    return true;
}(), "Each feature must occur in exactly one chapter");
