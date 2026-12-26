#pragma once

#include <array>
#include <string_view>

struct Scenario {
    std::string_view id;
    std::string_view name;
    std::string_view situation;
    std::string_view expected;
    std::string_view referenceCode;
    std::string_view starterCode;
    bool module = false;
    std::string_view fileName = "solution.cpp";
};

inline constexpr std::array scenarios{
    Scenario{
        "11.01", "auto / decltype",
        "计划员要统计尚未完成的学习分钟数。",
        "55 planned minutes",
        R"code(#include "scenario_context.hpp"
#include <type_traits>

std::string run(Planner& planner)
{
    auto total = 0;
    using Total = decltype(total);
    static_assert(std::is_same<Total, int>::value, "total is int");
    for (const auto& task : planner.tasks)
        if (!task.completed) total += task.minutes;
    return std::to_string(total) + " planned minutes";
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    // TODO: 用 auto 声明累计值，用 decltype 确认它的类型。
    // 返回未完成任务的总分钟数，预期："55 planned minutes"
    return "TODO";
}
)code"},
    Scenario{
        "11.02", "智能指针",
        "计时器独占一个专注时长，学习小组共享同一个计数。",
        "focus=25; owners=2; observed=1",
        R"code(#include "scenario_context.hpp"
#include <memory>

std::string run(Planner&)
{
    auto focus = std::unique_ptr<int>(new int(25));
    auto group = std::make_shared<int>(1);
    std::weak_ptr<int> observer = group;
    auto teammate = group;
    return "focus=" + std::to_string(*focus)
        + "; owners=" + std::to_string(group.use_count())
        + "; observed=" + std::to_string(!observer.expired());
}
)code",
        R"code(#include "scenario_context.hpp"
#include <memory>

std::string run(Planner&)
{
    // TODO: unique_ptr 管理 25 分钟计时器。
    // TODO: 两个 shared_ptr 共享一个学习小组计数，weak_ptr 只观察。
    return "TODO";
}
)code"},
    Scenario{
        "11.03", "移动语义",
        "把新学习任务移入计划表，避免再复制任务标题。",
        "added=Read concepts; plan-size=4",
        R"code(#include "scenario_context.hpp"
#include <utility>

std::string run(Planner& planner)
{
    std::string title = "Read concepts";
    planner.tasks.push_back({4, std::move(title), "C++20", 20, 2, false});
    return "added=" + planner.tasks.back().title
        + "; plan-size=" + std::to_string(planner.tasks.size());
}
)code",
        R"code(#include "scenario_context.hpp"
#include <utility>

std::string run(Planner& planner)
{
    std::string title = "Read concepts";
    // TODO: 把 title 移入计划表，再观察移后字符串。
    return "TODO";
}
)code"},
    Scenario{
        "11.04", "范围 for",
        "每天复盘时，给所有未完成任务增加 5 分钟估时。",
        "unfinished estimates increased by 5",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    for (auto& task : planner.tasks)
        if (!task.completed) task.minutes += 5;
    return "unfinished estimates increased by 5";
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    // TODO: 用范围 for 和引用，修改每个未完成任务的 minutes。
    return "TODO";
}
)code"},
    Scenario{
        "11.05", "Lambda",
        "从计划表中找出未完成且优先级最高的任务。",
        "top priority: Finish Lambda kata",
        R"code(#include "scenario_context.hpp"
#include <algorithm>

std::string run(Planner& planner)
{
    const auto found = std::min_element(
        planner.tasks.begin(), planner.tasks.end(),
        [](const StudyTask& a, const StudyTask& b) {
            if (a.completed != b.completed) return !a.completed;
            return a.priority < b.priority;
        });
    return "top priority: " + found->title;
}
)code",
        R"code(#include "scenario_context.hpp"
#include <algorithm>

std::string run(Planner& planner)
{
    // TODO: 用 Lambda 比较任务，先选择未完成任务，再比较 priority。
    return "TODO";
}
)code"},
    Scenario{
        "11.06", "初始化列表",
        "新建一套默认的早晨学习计划。",
        "morning plan: 3 tasks",
        R"code(#include "scenario_context.hpp"
#include <initializer_list>

std::string run(Planner& planner)
{
    const std::initializer_list<StudyTask> morning{
        {4, "Review yesterday", "Review", 10, 2, false},
        {5, "Read one page", "Reading", 20, 1, false},
        {6, "Write a summary", "Writing", 15, 3, false}
    };
    planner.tasks.insert(planner.tasks.end(), morning);
    return "morning plan: " + std::to_string(morning.size()) + " tasks";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <initializer_list>

std::string run(Planner& planner)
{
    // TODO: 用 initializer_list 建立三项早晨任务并加入 planner.tasks。
    return "TODO";
}
)code"},
    Scenario{
        "11.07", "nullptr",
        "根据编号选择任务，找不到时明确返回空指针。",
        "selected: Finish Lambda kata",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    StudyTask* selected = nullptr;
    for (auto& task : planner.tasks)
        if (task.id == 2) selected = &task;
    return selected ? "selected: " + selected->title : "task not found";
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    StudyTask* selected = nullptr;
    // TODO: 找到 id=2 的任务后让 selected 指向它。
    return selected ? "selected: " + selected->title : "task not found";
}
)code"},
    Scenario{
        "11.08", "enum class",
        "把任务进度记录成待办、进行中或已完成。",
        "Review smart pointers: done",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    enum class Status { todo, doing, done };
    const Status status = planner.tasks[2].completed ? Status::done : Status::todo;
    return planner.tasks[2].title
        + (status == Status::done ? ": done" : ": todo");
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    enum class Status { todo, doing, done };
    // TODO: 根据 completed 选择状态，并返回对应文本。
    return "TODO";
}
)code"},
    Scenario{
        "11.09", "constexpr",
        "专注计时器的默认时长固定为 25 分钟。",
        "focus session: 1500 seconds",
        R"code(#include "scenario_context.hpp"

std::string run(Planner&)
{
    constexpr int focusMinutes = 25;
    constexpr int secondsPerMinute = 60;
    return "focus session: "
        + std::to_string(focusMinutes * secondsPerMinute) + " seconds";
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner&)
{
    // TODO: 用 constexpr 表示 25 分钟和每分钟秒数。
    return "TODO";
}
)code"},
    Scenario{
        "11.10", "委托构造",
        "创建新任务时，没指定分类就默认归入 C++。",
        "Read templates / C++ / 20 min",
        R"code(#include "scenario_context.hpp"
#include <utility>

std::string run(Planner&)
{
    struct Draft {
        std::string title;
        std::string topic;
        int minutes;
        Draft(std::string name, std::string category, int time)
            : title(std::move(name)), topic(std::move(category)), minutes(time) {}
        Draft(std::string name, int time)
            : Draft(std::move(name), "C++", time) {}
    };
    const Draft draft("Read templates", 20);
    return draft.title + " / " + draft.topic
        + " / " + std::to_string(draft.minutes) + " min";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <utility>

std::string run(Planner&)
{
    // TODO: 写一个双参数构造函数，委托给完整的三参数构造函数。
    return "TODO";
}
)code"},
    Scenario{
        "11.11", "default / delete",
        "计时会话不能被复制，避免两份对象误以为自己拥有同一会话。",
        "session is non-copyable",
        R"code(#include "scenario_context.hpp"
#include <type_traits>

std::string run(Planner&)
{
    struct Session {
        Session() = default;
        Session(const Session&) = delete;
        Session& operator=(const Session&) = delete;
    };
    static_assert(!std::is_copy_constructible<Session>::value, "session cannot copy");
    return "session is non-copyable";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <type_traits>

std::string run(Planner&)
{
    struct Session {
        // TODO: 保留默认构造，删除拷贝构造和拷贝赋值。
    };
    return "TODO";
}
)code"},
    Scenario{
        "11.12", "变参模板",
        "把学习计划卡片的多个标签拼成一行。",
        "tags: C++20 / ranges / practice",
        R"code(#include "scenario_context.hpp"
#include <sstream>

template<class T>
void append(std::ostringstream& out, const T& value)
{
    out << value;
}

template<class T, class... Rest>
void append(std::ostringstream& out, const T& first, const Rest&... rest)
{
    out << first << " / ";
    append(out, rest...);
}

std::string run(Planner&)
{
    std::ostringstream out;
    append(out, "C++20", "ranges", "practice");
    return "tags: " + out.str();
}
)code",
        R"code(#include "scenario_context.hpp"
#include <sstream>

template<class T>
void append(std::ostringstream& out, const T& value)
{
    out << value;
}

template<class T, class... Rest>
void append(std::ostringstream& out, const T& first, const Rest&... rest)
{
    // TODO: 输出 first，再递归处理 rest...
}

std::string run(Planner&)
{
    std::ostringstream out;
    append(out, "C++20", "ranges", "practice");
    return "tags: " + out.str();
}
)code"},
    Scenario{
        "11.13", "线程与互斥锁",
        "两个学习统计任务同时增加已完成计数。",
        "completed updates: 2000",
        R"code(#include "scenario_context.hpp"
#include <mutex>
#include <thread>
#include <vector>

std::string run(Planner&)
{
    int completed = 0;
    std::mutex lock;
    auto count = [&] {
        for (int i = 0; i < 1000; ++i) {
            std::lock_guard<std::mutex> guard(lock);
            ++completed;
        }
    };
    std::thread first(count), second(count);
    first.join();
    second.join();
    return "completed updates: " + std::to_string(completed);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <mutex>
#include <thread>

std::string run(Planner&)
{
    int completed = 0;
    std::mutex lock;
    // TODO: 启动两个线程，各自在线程安全地加 1000 次。
    return "TODO";
}
)code"},
    Scenario{
        "14.01", "泛型 Lambda",
        "同一个学习看板排序器既能比较任务编号，也能比较标题。",
        "id-order: 1,2,3",
        R"code(#include "scenario_context.hpp"
#include <algorithm>

std::string run(Planner& planner)
{
    auto less = [](const auto& left, const auto& right) {
        return left.id < right.id;
    };
    std::sort(planner.tasks.begin(), planner.tasks.end(), less);
    return "id-order: " + std::to_string(planner.tasks[0].id) + ","
        + std::to_string(planner.tasks[1].id) + ","
        + std::to_string(planner.tasks[2].id);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <algorithm>

std::string run(Planner& planner)
{
    // TODO: 用泛型 Lambda 按 id 排序，返回排序后的三个 id。
    return "TODO";
}
)code"},
    Scenario{
        "14.02", "变量模板",
        "估算专注任务的缓冲时间，比例常量可用于不同数值类型。",
        "buffer: 6 minutes",
        R"code(#include "scenario_context.hpp"

template<class T>
constexpr T buffer_ratio = static_cast<T>(0.2L);

std::string run(Planner&)
{
    const double minutes = 30.0 * buffer_ratio<double>;
    return "buffer: " + std::to_string(static_cast<int>(minutes)) + " minutes";
}
)code",
        R"code(#include "scenario_context.hpp"

template<class T>
constexpr T buffer_ratio = static_cast<T>(0.0); // TODO: 将比例改为 0.2。

std::string run(Planner&)
{
    // TODO: 计算 30 分钟计划的 20% 缓冲。
    return "TODO";
}
)code"},
    Scenario{
        "14.03", "constexpr 循环",
        "编译期计算一周计划中的专注时段总分钟数。",
        "weekly focus: 150 minutes",
        R"code(#include "scenario_context.hpp"

constexpr int weeklyMinutes()
{
    int total = 0;
    for (int day = 0; day < 5; ++day)
        total += 30;
    return total;
}

std::string run(Planner&)
{
    static_assert(weeklyMinutes() == 150, "five study days");
    return "weekly focus: " + std::to_string(weeklyMinutes()) + " minutes";
}
)code",
        R"code(#include "scenario_context.hpp"

constexpr int weeklyMinutes()
{
    // TODO: 用循环计算五天、每天 30 分钟。
    return 0;
}

std::string run(Planner&)
{
    return "weekly focus: " + std::to_string(weeklyMinutes()) + " minutes";
}
)code"},
    Scenario{
        "14.04", "二进制与数字分隔符",
        "用位标记表示任务提醒的三种设置。",
        "reminder flags: 7",
        R"code(#include "scenario_context.hpp"

std::string run(Planner&)
{
    constexpr unsigned daily = 0b001;
    constexpr unsigned weekly = 0b010;
    constexpr unsigned notify = 0b100;
    constexpr unsigned flags = daily | weekly | notify;
    return "reminder flags: " + std::to_string(flags);
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner&)
{
    // TODO: 用二进制字面量表示 daily、weekly、notify 三个位标记。
    return "TODO";
}
)code"},
    Scenario{
        "14.05", "decltype(auto)",
        "任务详情页返回标题引用，编辑时直接更新计划表。",
        "title: Read STL notes carefully; copy: Read STL notes",
        R"code(#include "scenario_context.hpp"

decltype(auto) titleOf(StudyTask& task)
{
    return (task.title);
}

std::string run(Planner& planner)
{
    auto copy = titleOf(planner.tasks[0]);
    decltype(auto) title = titleOf(planner.tasks[0]);
    title += " carefully";
    return "title: " + planner.tasks[0].title
        + "; copy: " + copy;
}
)code",
        R"code(#include "scenario_context.hpp"

decltype(auto) titleOf(StudyTask& task)
{
    return task.title; // TODO: 加括号后会改为返回引用。
}

std::string run(Planner& planner)
{
    auto copy = titleOf(planner.tasks[0]);
    decltype(auto) title = titleOf(planner.tasks[0]);
    title += " carefully";
    return "title: " + planner.tasks[0].title + "; copy: " + copy;
}
)code"},
    Scenario{
        "14.06", "deprecated",
        "计划导出接口升级，旧的导出函数保留兼容并提示迁移。",
        "export: Read STL notes",
        R"code(#include "scenario_context.hpp"

[[deprecated("use exportTask")]]
std::string oldExport(const StudyTask& task)
{
    return task.title;
}

std::string exportTask(const StudyTask& task)
{
    return "export: " + task.title;
}

std::string run(Planner& planner)
{
    return exportTask(planner.tasks[0]);
}
)code",
        R"code(#include "scenario_context.hpp"

[[deprecated("use exportTask")]]
std::string oldExport(const StudyTask& task)
{
    // TODO: 旧接口保留原行为。
}

std::string exportTask(const StudyTask& task)
{
    // TODO: 新接口返回带 export 前缀的任务名。
}

std::string run(Planner& planner)
{
    return exportTask(planner.tasks[0]);
}
)code"},
    Scenario{
        "14.07", "make_unique 与初始化捕获",
        "把提醒任务移动到 Lambda，稍后生成提醒文本。",
        "reminder: Read STL notes",
        R"code(#include "scenario_context.hpp"
#include <memory>
#include <utility>

std::string run(Planner& planner)
{
    auto task = std::make_unique<std::string>(planner.tasks[0].title);
    auto reminder = [owned = std::move(task)] {
        return "reminder: " + *owned;
    };
    return reminder();
}
)code",
        R"code(#include "scenario_context.hpp"
#include <memory>
#include <utility>

std::string run(Planner& planner)
{
    auto task = std::make_unique<std::string>(planner.tasks[0].title);
    // TODO: 用初始化捕获将 task 移入 Lambda 并返回提醒文本。
    return "TODO";
}
)code"},
    Scenario{
        "17.01", "结构化绑定",
        "按主题汇总学习分钟数，并用绑定名字读取主题和时长。",
        "C++11: 40; C++20: 30",
        R"code(#include "scenario_context.hpp"
#include <map>
#include <iterator>

std::string run(Planner& planner)
{
    std::map<std::string, int> minutes;
    for (const auto& task : planner.tasks)
        minutes[task.topic] += task.minutes;
    auto [first, firstMinutes] = *minutes.begin();
    auto second = std::next(minutes.begin());
    auto& [secondTopic, secondMinutes] = *second;
    return first + ": " + std::to_string(firstMinutes)
        + "; " + secondTopic + ": " + std::to_string(secondMinutes);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <map>

std::string run(Planner& planner)
{
    std::map<std::string, int> minutes;
    // TODO: 按主题累加分钟数，再用结构化绑定读取 map 的键和值。
    return "TODO";
}
)code"},
    Scenario{
        "17.02", "if constexpr",
        "根据任务分钟值生成适合列表显示的短标签。",
        "30 min",
        R"code(#include "scenario_context.hpp"
#include <type_traits>

template<class T>
std::string minutesLabel(T value)
{
    if constexpr (std::is_integral_v<T>)
        return std::to_string(value) + " min";
    else
        return std::to_string(static_cast<int>(value)) + " min approx";
}

std::string run(Planner& planner)
{
    return minutesLabel(planner.tasks[0].minutes);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <type_traits>

template<class T>
std::string minutesLabel(T value)
{
    // TODO: 用 if constexpr 区分整数和浮点分钟值。
}

std::string run(Planner& planner)
{
    return minutesLabel(planner.tasks[0].minutes);
}
)code"},
    Scenario{
        "17.03", "optional",
        "从计划表按编号查任务，查不到时表示“无结果”。",
        "found: Finish Lambda kata",
        R"code(#include "scenario_context.hpp"
#include <optional>

std::optional<std::string> findTask(const Planner& planner, int id)
{
    for (const auto& task : planner.tasks)
        if (task.id == id) return task.title;
    return std::nullopt;
}

std::string run(Planner& planner)
{
    const auto title = findTask(planner, 2);
    return title ? "found: " + *title : "not found";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <optional>

std::optional<std::string> findTask(const Planner& planner, int id)
{
    // TODO: 找到时返回标题，没找到时返回 std::nullopt。
}

std::string run(Planner& planner)
{
    const auto title = findTask(planner, 2);
    return title ? "found: " + *title : "not found";
}
)code"},
    Scenario{
        "17.04", "variant / visit",
        "计划提醒可能是任务编号或自定义文字，统一转换为显示内容。",
        "reminder: task 2",
        R"code(#include "scenario_context.hpp"
#include <variant>
#include <type_traits>

std::string describeReminder(const std::variant<int, std::string>& reminder)
{
    return std::visit([](const auto& value) -> std::string {
        using T = std::decay_t<decltype(value)>;
        if constexpr (std::is_same_v<T, int>)
            return "reminder: task " + std::to_string(value);
        else
            return "reminder: " + value;
    }, reminder);
}

std::string run(Planner&)
{
    return describeReminder(std::variant<int, std::string>{2});
}
)code",
        R"code(#include "scenario_context.hpp"
#include <variant>
#include <type_traits>

std::string describeReminder(const std::variant<int, std::string>& reminder)
{
    // TODO: 用 visit 处理整数编号和字符串提醒。
}

std::string run(Planner&)
{
    return describeReminder(std::variant<int, std::string>{2});
}
)code"},
    Scenario{
        "17.05", "any",
        "每个学习任务可以附带不同类型的临时备注。",
        "room: 204",
        R"code(#include "scenario_context.hpp"
#include <any>

std::string run(Planner&)
{
    std::any note = 204;
    const int* room = std::any_cast<int>(&note);
    return room ? "room: " + std::to_string(*room) : "room not set";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <any>

std::string run(Planner&)
{
    std::any note = 204;
    // TODO: 用指针形式 any_cast 安全读取 int，类型不匹配时显示 room not set。
    return "TODO";
}
)code"},
    Scenario{
        "17.06", "string_view",
        "在任务标题中搜索关键词，不复制整段标题。",
        "matches: Read STL notes",
        R"code(#include "scenario_context.hpp"
#include <string_view>

std::string run(Planner& planner)
{
    const std::string_view title = planner.tasks[0].title;
    const std::string_view query = "STL";
    return title.find(query) != std::string_view::npos
        ? "matches: " + std::string(title)
        : "no match";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <string_view>

std::string run(Planner& planner)
{
    const std::string_view title = planner.tasks[0].title;
    // TODO: 用 string_view 搜索 STL，找到时返回任务标题。
    return "TODO";
}
)code"},
    Scenario{
        "17.07", "filesystem",
        "生成学习计划的导出文件路径，只构造路径，不操作磁盘。",
        "export path: plans/today.txt",
        R"code(#include "scenario_context.hpp"
#include <filesystem>

std::string run(Planner&)
{
    const std::filesystem::path path =
        std::filesystem::path("plans") / "today.txt";
    return "export path: " + path.generic_string();
}
)code",
        R"code(#include "scenario_context.hpp"
#include <filesystem>

std::string run(Planner&)
{
    // TODO: 用 filesystem::path 和 / 组合 plans/today.txt。
    return "TODO";
}
)code"},
    Scenario{
        "17.08", "inline 变量",
        "多个计划模块共用一个相同的每日任务上限。",
        "daily task limit: 8",
        R"code(#include "scenario_context.hpp"

inline int dailyTaskLimit = 8;

std::string run(Planner&)
{
    return "daily task limit: " + std::to_string(dailyTaskLimit);
}
)code",
        R"code(#include "scenario_context.hpp"

inline int dailyTaskLimit = 8;

std::string run(Planner&)
{
    // TODO: 返回共享的每日任务上限。
    return "TODO";
}
)code"},
    Scenario{
        "17.09", "类模板参数推导",
        "把任务编号和标题组成一对，编译器自动推导 pair 类型。",
        "selected: Finish Lambda kata",
        R"code(#include "scenario_context.hpp"
#include <utility>

std::string run(Planner& planner)
{
    std::pair selected{planner.tasks[1].id, planner.tasks[1].title};
    return "selected: " + selected.second;
}
)code",
        R"code(#include "scenario_context.hpp"
#include <utility>

std::string run(Planner& planner)
{
    // TODO: 用 CTAD 建立 pair，不手写尖括号里的类型。
    return "TODO";
}
)code"},
    Scenario{
        "17.10", "apply",
        "把计划摘要 tuple 展开给函数，生成分钟统计。",
        "plan total: 70 min",
        R"code(#include "scenario_context.hpp"
#include <tuple>

std::string run(Planner& planner)
{
    const auto stats = std::tuple{planner.tasks.size(), 70};
    const auto total = std::apply([](auto count, auto minutes) {
        return count > 0 ? minutes : 0;
    }, stats);
    return "plan total: " + std::to_string(total) + " min";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <tuple>

std::string run(Planner& planner)
{
    const auto stats = std::tuple{planner.tasks.size(), 70};
    // TODO: 用 apply 展开 tuple，取出计划总分钟数。
    return "TODO";
}
)code"},
    Scenario{
        "20.01", "Concepts / requires",
        "分钟估算函数只接受整数或浮点数，不接受任务标题。",
        "estimate: 30 min",
        R"code(#include "scenario_context.hpp"
#include <concepts>

template<class T>
concept Minutes = std::integral<T> || std::floating_point<T>;

template<Minutes T>
std::string estimate(T minutes)
{
    return "estimate: " + std::to_string(static_cast<int>(minutes)) + " min";
}

std::string run(Planner& planner)
{
    return estimate(planner.tasks[0].minutes);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <concepts>

template<class T>
concept Minutes = std::integral<T> || std::floating_point<T>; // TODO: 再尝试加一条条件。

template<Minutes T>
std::string estimate(T minutes)
{
    return "estimate: " + std::to_string(static_cast<int>(minutes)) + " min";
}

std::string run(Planner& planner)
{
    (void)planner;
    // TODO: 加入对标题类型的约束练习。
    return "TODO";
}
)code"},
    Scenario{
        "20.02", "Ranges",
        "筛选出计划表中所有尚未完成的任务。",
        "open tasks: 2",
        R"code(#include "scenario_context.hpp"
#include <ranges>

std::string run(Planner& planner)
{
    auto open = planner.tasks
        | std::views::filter([](const StudyTask& task) { return !task.completed; });
    int count = 0;
    for (const auto& task : open) {
        (void)task;
        ++count;
    }
    return "open tasks: " + std::to_string(count);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <ranges>

std::string run(Planner& planner)
{
    // TODO: 用 views::filter 选出未完成的任务并统计数量。
    return "TODO";
}
)code"},
    Scenario{
        "20.03", "Coroutines",
        "逐项生成计划中的任务编号，模拟提醒队列。",
        "reminder ids: 1,2,3",
        R"code(#include "scenario_context.hpp"
#include <coroutine>
#include <exception>
#include <optional>

struct IdGenerator {
    struct promise_type {
        int current;
        IdGenerator get_return_object() {
            return IdGenerator{std::coroutine_handle<promise_type>::from_promise(*this)};
        }
        std::suspend_always initial_suspend() noexcept { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        std::suspend_always yield_value(int id) noexcept { current = id; return {}; }
        void return_void() noexcept {}
        void unhandled_exception() { std::terminate(); }
    };
    std::coroutine_handle<promise_type> handle;
    ~IdGenerator() { if (handle) handle.destroy(); }
    bool next() { if (handle.done()) return false; handle.resume(); return !handle.done(); }
    int value() const { return handle.promise().current; }
};

IdGenerator ids()
{
    co_yield 1;
    co_yield 2;
    co_yield 3;
}

std::string run(Planner&)
{
    auto generator = ids();
    std::string result;
    while (generator.next()) {
        if (!result.empty()) result += ',';
        result += std::to_string(generator.value());
    }
    return "reminder ids: " + result;
}
)code",
        R"code(#include "scenario_context.hpp"
#include "generator.hpp"

reference20::Generator ids()
{
    // TODO: 依次 co_yield 1、2、3。
    co_return;
}

std::string run(Planner&)
{
    auto generator = ids();
    std::string result;
    while (generator.next()) {
        if (!result.empty()) result += ',';
        result += std::to_string(generator.value());
    }
    return "reminder ids: " + result;
}
)code"},
    Scenario{
        "20.04", "Modules",
        "把计划汇总函数放进模块接口，只导出需要的功能。",
        "available minutes: 40",
        R"code(export module study.plan;

export int available_minutes(int planned, int completed)
{
    return planned - completed;
}
)code",
        R"code(export module study.plan;

// TODO: 导出 available_minutes，返回 planned - completed。
export int available_minutes(int planned, int completed)
{
    return 0;
}
)code", true, "study.plan.ixx"},
    Scenario{
        "20.05", "三路比较",
        "按优先级和编号给计划任务稳定排序。",
        "higher priority first: 1",
        R"code(#include "scenario_context.hpp"
#include <compare>

std::string run(Planner&)
{
    struct Key {
        int priority;
        int id;
        auto operator<=>(const Key&) const = default;
    };
    return Key{1, 2} < Key{2, 1}
        ? "higher priority first: 1"
        : "priority order error";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <compare>

std::string run(Planner&)
{
    // TODO: 定义 Key 并默认实现 <=>，让优先级和编号可比较。
    return "TODO";
}
)code"},
    Scenario{
        "20.06", "constexpr 动态分配",
        "编译期建立每周默认学习分钟表并计算合计。",
        "weekly minutes: 150",
        R"code(#include "scenario_context.hpp"
#include <numeric>
#include <vector>

constexpr int weeklyMinutes()
{
    std::vector<int> days{30, 30, 30, 30, 30};
    return std::accumulate(days.begin(), days.end(), 0);
}

std::string run(Planner&)
{
    static_assert(weeklyMinutes() == 150);
    return "weekly minutes: " + std::to_string(weeklyMinutes());
}
)code",
        R"code(#include "scenario_context.hpp"
#include <numeric>
#include <vector>

constexpr int weeklyMinutes()
{
    // TODO: 在 constexpr 函数中创建 vector 并计算五天总时长。
    return 0;
}

std::string run(Planner&)
{
    return "weekly minutes: " + std::to_string(weeklyMinutes());
}
)code"},
    Scenario{
        "20.07", "format",
        "生成任务卡片上统一的分钟数和编号格式。",
        "task #02: 025 min",
        R"code(#include "scenario_context.hpp"
#include <format>

std::string run(Planner& planner)
{
    return std::format("task #{:02}: {:03} min",
        planner.tasks[1].id, planner.tasks[1].minutes);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <format>

std::string run(Planner& planner)
{
    // TODO: 用 format 将编号补成两位，分钟补成三位。
    return "TODO";
}
)code"},
    Scenario{
        "20.08", "span",
        "每日计划视图只修改一段连续的任务分钟数据。",
        "today block: 15,20,25",
        R"code(#include "scenario_context.hpp"
#include <array>
#include <span>

std::string run(Planner&)
{
    std::array<int, 5> week{10, 15, 20, 25, 30};
    const std::span<int> today(week.data() + 1, 3);
    today[0] = 15;
    today[1] = 20;
    today[2] = 25;
    return "today block: " + std::to_string(today[0]) + ","
        + std::to_string(today[1]) + "," + std::to_string(today[2]);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <array>
#include <span>

std::string run(Planner&)
{
    std::array<int, 5> week{10, 0, 0, 0, 30};
    // TODO: 用 span 建立中间三个元素的视图并写入 15、20、25。
    return "TODO";
}
)code"},
    Scenario{
        "20.09", "jthread / stop_token",
        "刷新计划时允许用户请求后台任务安全停止。",
        "refresh stopped: 1",
        R"code(#include "scenario_context.hpp"
#include <atomic>
#include <thread>

std::string run(Planner&)
{
    std::atomic<bool> stopped{false};
    std::jthread refresh([&](std::stop_token token) {
        while (!token.stop_requested()) std::this_thread::yield();
        stopped = true;
    });
    refresh.request_stop();
    refresh.join();
    return "refresh stopped: " + std::to_string(stopped.load());
}
)code",
        R"code(#include "scenario_context.hpp"
#include <atomic>
#include <thread>

std::string run(Planner&)
{
    std::atomic<bool> stopped{false};
    // TODO: 用 jthread 和 stop_token 等待并响应停止请求。
    return "TODO";
}
)code"},
    Scenario{
        "20.10", "constexpr 算法",
        "在编译期整理一周的任务优先级顺序。",
        "priority order: 1,2,3",
        R"code(#include "scenario_context.hpp"
#include <algorithm>
#include <array>

constexpr auto ordered()
{
    std::array<int, 3> priorities{3, 1, 2};
    std::sort(priorities.begin(), priorities.end());
    return priorities;
}

std::string run(Planner&)
{
    constexpr auto priorities = ordered();
    static_assert(priorities[0] == 1 && priorities[2] == 3);
    return "priority order: " + std::to_string(priorities[0]) + ","
        + std::to_string(priorities[1]) + "," + std::to_string(priorities[2]);
}
)code",
        R"code(#include "scenario_context.hpp"
#include <algorithm>
#include <array>

constexpr auto ordered()
{
    std::array<int, 3> priorities{3, 1, 2};
    // TODO: 在编译期排序。
    return priorities;
}

std::string run(Planner&)
{
    constexpr auto priorities = ordered();
    return "priority order: " + std::to_string(priorities[0]) + ","
        + std::to_string(priorities[1]) + "," + std::to_string(priorities[2]);
}
)code"},
    Scenario{
        "23.01", "expected",
        "新增学习计划前先校验分钟数，错误时返回清楚的信息。",
        "invalid minutes",
        R"code(#include "scenario_context.hpp"
#include <expected>

std::expected<StudyTask, std::string> makeTask(int minutes)
{
    if (minutes <= 0)
        return std::unexpected(std::string("invalid minutes"));
    return StudyTask{4, "Study concepts", "C++23", minutes, 2, false};
}

std::string run(Planner&)
{
    const auto task = makeTask(0);
    return task ? "task accepted" : task.error();
}
)code",
        R"code(#include "scenario_context.hpp"
#include <expected>

std::expected<StudyTask, std::string> makeTask(int minutes)
{
    // TODO: 非正分钟返回 unexpected，其余情况返回新任务。
}

std::string run(Planner&)
{
    const auto task = makeTask(0);
    return task ? "task accepted" : task.error();
}
)code"},
    Scenario{
        "23.02", "print",
        "把今日计划摘要直接写到标准输出。",
        "report printed",
        R"code(#include "scenario_context.hpp"
#include <print>

std::string run(Planner& planner)
{
    std::print("Today has {} study tasks\n", planner.tasks.size());
    return "report printed";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <print>

std::string run(Planner& planner)
{
    // TODO: 用 std::print 输出今日任务数。
    return "TODO";
}
)code"},
    Scenario{
        "23.03", "if consteval",
        "编译期生成默认时段，运行时计算用户选定的时段。",
        "compile=50; runtime=10",
        R"code(#include "scenario_context.hpp"

constexpr int focusValue(int minutes)
{
    if consteval {
        return minutes * 2;
    } else {
        return minutes + 5;
    }
}

std::string run(Planner&)
{
    constexpr int compiled = focusValue(25);
    const int runtime = focusValue(5);
    return "compile=" + std::to_string(compiled)
        + "; runtime=" + std::to_string(runtime);
}
)code",
        R"code(#include "scenario_context.hpp"

constexpr int focusValue(int minutes)
{
    // TODO: if consteval 编译期乘 2，运行时加 5。
    return minutes;
}

std::string run(Planner&)
{
    constexpr int compiled = focusValue(25);
    const int runtime = focusValue(5);
    return "compile=" + std::to_string(compiled)
        + "; runtime=" + std::to_string(runtime);
}
)code"},
    Scenario{
        "23.04", "显式对象参数",
        "任务卡片显式接收自身对象，计算预计完成时刻。",
        "finish after: 45 min",
        R"code(#include "scenario_context.hpp"
#include <string>

struct StudyCard {
    int minutes;
    int finish(this const StudyCard& self)
    {
        return self.minutes + 15;
    }
};

std::string run(Planner&)
{
    const StudyCard card{30};
    return "finish after: " + std::to_string(card.finish()) + " min";
}
)code",
        R"code(#include "scenario_context.hpp"

struct StudyCard {
    int minutes;
    int finish(this const StudyCard& self)
    {
        // TODO: 返回预计总时长。
        return self.minutes;
    }
};

std::string run(Planner&)
{
    const StudyCard card{30};
    return "finish after: " + std::to_string(card.finish()) + " min";
}
)code"},
    Scenario{
        "23.05", "likely / unlikely",
        "计划表容量充足是常见情况，满载时拒绝新增任务。",
        "task accepted",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    if (planner.tasks.size() < 8) [[likely]]
        return "task accepted";
    else [[unlikely]]
        return "planner is full";
}
)code",
        R"code(#include "scenario_context.hpp"

std::string run(Planner& planner)
{
    // TODO: 用 likely/unlikely 标注常见的容量判断分支。
    return "TODO";
}
)code"},
    Scenario{
        "23.06", "mdspan",
        "用二维视图读取一周计划中周三下午的学习分钟数。",
        "Wednesday afternoon: 30 min",
        R"code(#include "scenario_context.hpp"
#include <array>
#include <mdspan>

std::string run(Planner&)
{
    std::array<int, 14> values{
        10, 20, 15, 35, 20, 30, 0,
        15, 25, 20, 30, 10, 35, 0
    };
    std::mdspan<int, std::extents<std::size_t, 2, 7>> week(values.data());
    return "Wednesday afternoon: "
        + std::to_string(week[1, 3]) + " min";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <array>
#include <mdspan>

std::string run(Planner&)
{
    std::array<int, 14> values{};
    // TODO: 创建 2x7 的 mdspan 周计划视图，填入数据并读取周三下午。
    return "TODO";
}
)code"},
    Scenario{
        "20.11", "组合实作 · 更新真实学习计划",
        "合并 ranges 过滤、引用和状态更新，延长实际计划中的所有未完成任务。",
        "2 tasks updated; 65 planned minutes",
        R"code(#include "scenario_context.hpp"
#include <ranges>

std::string run(Planner& planner)
{
    auto upcoming = std::views::filter(planner.tasks, [](const StudyTask& task) {
        return !task.completed;
    });
    int count = 0;
    int total = 0;
    for (auto& task : upcoming) {
        task.minutes += 5;
        total += task.minutes;
        ++count;
    }
    return std::to_string(count) + " tasks updated; " + std::to_string(total) + " planned minutes";
}
)code",
        R"code(#include "scenario_context.hpp"
#include <ranges>

std::string run(Planner& planner)
{
    // TODO: 用 view 选择未完成任务，通过引用延长 5 分钟。
    // 右侧对照两条未完成任务和已完成任务的实际时长。
    return "TODO";
}
)code"},
};
