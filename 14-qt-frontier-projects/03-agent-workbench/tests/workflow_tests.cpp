#include "workflow.h"
#include <cstdlib>
#include <iostream>
namespace {
void check(bool condition, const char* message) {
    if (!condition) { std::cerr << "FAIL: " << message << '\n'; std::exit(1); }
}
}
int main()
{
    using namespace agent;
    const PlanResult demo = planWorkflow(demoWorkflow());
    check(bool(demo) && demo.ordered.size() == 3, "demo workflow is planned");
    check(demo.ordered.back().id == "summary", "dependencies precede summary");
    const PlanResult priority = planWorkflow({
        {"low", "low", 1, {}}, {"high", "high", 9, {}}, {"next", "next", 0, {"high"}}
    });
    check(bool(priority) && priority.ordered.at(0).id == "high", "ready nodes use priority order");
    check(priority.ordered.at(1).id == "low" && priority.ordered.at(2).id == "next",
          "dependency becomes ready after parent");
    check(!planWorkflow({{"x", "x", 0, {}}, {"x", "duplicate", 0, {}}}),
          "duplicate IDs are rejected");
    check(!planWorkflow({{"x", "x", 0, {"missing"}}}), "unknown dependency is rejected");
    check(!planWorkflow({{"a", "a", 0, {"b"}}, {"b", "b", 0, {"a"}}}), "cycle is rejected");
    check(!planWorkflow({{"a", "a", 0, {"a"}}}), "self cycle is rejected");
    check(bool(planWorkflow({})), "empty workflow is valid");
    std::cout << "All workflow checks passed\n";
}
