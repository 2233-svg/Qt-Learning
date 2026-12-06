#include "demos.hpp"
#include "../../common/console_utf8.hpp"

#include <iostream>
#include <string_view>

namespace dsa {
void demo_array(std::ostream&); void demo_sort(std::ostream&); void demo_linear(std::ostream&);
void demo_tree(std::ostream&); void demo_graph(std::ostream&); void demo_dp(std::ostream&);
void demo_hash(std::ostream&); void demo_heap_avl(std::ostream&); void demo_graph_advanced(std::ostream&);
const Entry* entries(std::size_t& count) {
    static const Entry demos[] = {
        {"array", "数组、线性查找与二分查找", demo_array},
        {"sort", "稳定归并排序", demo_sort},
        {"linear", "栈与环形队列", demo_linear},
        {"tree", "二叉搜索树与 unique_ptr", demo_tree},
        {"graph", "邻接表、BFS 与无权最短路", demo_graph},
        {"dp", "最长公共子序列与 0/1 背包", demo_dp},
        {"hash", "开放寻址哈希表", demo_hash},
        {"heap_avl", "二叉堆与 AVL 平衡树", demo_heap_avl},
        {"graph_advanced", "拓扑排序与 Dijkstra 最短路", demo_graph_advanced},
    };
    count = sizeof(demos) / sizeof(demos[0]); return demos;
}
void run_all(std::ostream& out) {
    std::size_t count = 0; const auto* list = entries(count);
    for (std::size_t i = 0; i < count; ++i) { out << "[" << list[i].name << "] "; list[i].run(out); }
    out << "全部内置自测通过。\n";
}
}

int main(int argc, char** argv) {
    console_utf8::configure();
    std::size_t count = 0;
    const auto* demos = dsa::entries(count);
    if (argc < 2 || std::string_view(argv[1]) == "list") {
        std::cout << "C++ 数据结构与算法练习（运行一个主题或 all）\n";
        for (std::size_t i = 0; i < count; ++i)
            std::cout << "  " << demos[i].name << "  " << demos[i].topic << '\n';
        std::cout << "  all     运行全部自测\n";
        return argc < 2 ? 0 : 0;
    }
    if (std::string_view(argv[1]) == "all") {
        dsa::run_all(std::cout);
        return 0;
    }
    for (std::size_t i = 0; i < count; ++i) {
        if (std::string_view(argv[1]) == demos[i].name) {
            demos[i].run(std::cout);
            return 0;
        }
    }
    std::cerr << "未知主题。运行 dsa_practice list 查看可用主题。\n";
    return 2;
}
