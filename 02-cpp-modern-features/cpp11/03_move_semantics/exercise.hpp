#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <type_traits>
#include <utility>

namespace practice11 {
// 11.03：定义不可拷贝、可 noexcept 移动的资源类；移动保留 42，源对象失去所有权。
class TestNoCopy
{
	std::unique_ptr<int>testPtr;
public:
	explicit TestNoCopy(int value) :testPtr(new int(value)){}
	TestNoCopy(const TestNoCopy&) = delete;
	TestNoCopy& operator=(const TestNoCopy&) = delete;
	TestNoCopy(TestNoCopy&&) noexcept = default;
	TestNoCopy& operator=(TestNoCopy&&) noexcept = default;
	bool Own() const { return static_cast<bool>(testPtr); }
	int Values() const { return *testPtr; }
};
inline bool move_resource() { 
	TestNoCopy test(42);
	TestNoCopy ttest(std::move(test));
	return test.Own() && test.Values() == 42;
}
}
