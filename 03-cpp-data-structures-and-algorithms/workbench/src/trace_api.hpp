#pragma once

#include <algorithm>
#include <charconv>
#include <cstdint>
#include <iostream>
#include <memory>
#include <source_location>
#include <string>
#include <syncstream>
#include <type_traits>
#include <unordered_set>
#include <utility>
#include <vector>

#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#endif

// 这是工作台提供的可视化辅助接口。
// trace::tree、trace::array 等函数把算法当前的数据快照发送到右侧画布。
namespace trace {

inline std::string escapeJson(const std::string& text)
{
    std::string escaped;
    escaped.reserve(text.size());
    for (const unsigned char character : text) {
        switch (character) {
        case '"': escaped += "\\\""; break;
        case '\\': escaped += "\\\\"; break;
        case '\n': escaped += "\\n"; break;
        case '\r': escaped += "\\r"; break;
        case '\t': escaped += "\\t"; break;
        default:
            if (character < 0x20) {
                constexpr char digits[] = "0123456789abcdef";
                escaped += "\\u00";
                escaped += digits[character >> 4];
                escaped += digits[character & 0x0f];
            } else {
                escaped += static_cast<char>(character);
            }
        }
    }
    return escaped;
}

inline void writeFrame(const std::string& json)
{
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
#endif
    std::osyncstream(std::cout) << "TRACE " << json << '\n' << std::flush;
}

inline void emitMessage(const std::string& message,
                        std::source_location source = std::source_location::current())
{
    writeFrame("{\"kind\":\"text\",\"line\":" + std::to_string(source.line())
               + ",\"message\":\"" + escapeJson(message) + "\"}");
}

inline std::string pointerJson(const void* pointer)
{
    if (!pointer)
        return "null";
    // Send addresses as strings so that the JSON reader cannot round them.
    char digits[2 * sizeof(std::uintptr_t)];
    const auto end = std::to_chars(digits, digits + sizeof(digits),
                                  reinterpret_cast<std::uintptr_t>(pointer), 16).ptr;
    return "\"0x" + std::string(digits, end) + "\"";
}

// The caller keeps all reachable nodes alive until the snapshot is written.
template <typename Node>
void linkedList(const Node* head, const std::string& message,
                std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"list\",\"message\":\"" + escapeJson(message)
        + "\",\"line\":" + std::to_string(source.line())
        + ",\"head\":" + pointerJson(head) + ",\"nodes\":[";
    std::unordered_set<const Node*> seen;
    for (const Node* node = head; node && seen.insert(node).second; node = node->next) {
        if (node != head)
            json += ',';
        json += "{\"address\":" + pointerJson(node) + ",\"value\":"
            + std::to_string(node->value) + ",\"next\":" + pointerJson(node->next) + "}";
    }
    writeFrame(json + "]}");
}

struct PointerTreeNode {
    int key;
    PointerTreeNode* left = nullptr;
    PointerTreeNode* right = nullptr;
};

template <typename Node>
const Node* childPointer(const Node* child)
{
    return child;
}

template <typename Node>
const Node* childPointer(const std::unique_ptr<Node>& child)
{
    return child.get();
}

// Read the child pointers directly. Both bare pointers and owning pointers work.
template <typename Node>
void tree(const Node* root, std::type_identity_t<const Node*> active, const std::string& message,
          bool found = false, bool showHeight = false,
          std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"pointerTree\",\"message\":\"" + escapeJson(message)
        + "\",\"line\":" + std::to_string(source.line())
        + ",\"root\":" + pointerJson(root) + ",\"active\":" + pointerJson(active)
        + ",\"found\":" + (found ? "true" : "false")
        + ",\"showHeight\":" + (showHeight ? "true" : "false") + ",\"nodes\":[";
    std::unordered_set<const Node*> seen;
    std::vector<const Node*> pending{root};
    while (!pending.empty()) {
        const Node* node = pending.back();
        pending.pop_back();
        if (!node || !seen.insert(node).second)
            continue;

        const Node* left = childPointer(node->left);
        const Node* right = childPointer(node->right);
        if (node != root)
            json += ',';
        json += "{\"address\":" + pointerJson(node) + ",\"key\":" + std::to_string(node->key)
            + ",\"left\":" + pointerJson(left) + ",\"right\":" + pointerJson(right);
        if constexpr (requires { node->height; })
            json += ",\"height\":" + std::to_string(node->height);
        json += "}";
        pending.push_back(right);
        pending.push_back(left);
    }
    writeFrame(json + "]}");
}

inline void array(const std::vector<int>& values, int first, int second,
                  const std::string& message, int sortedThrough = -1,
                  std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"array\",\"first\":" + std::to_string(first)
        + ",\"second\":" + std::to_string(second)
        + ",\"sortedThrough\":" + std::to_string(sortedThrough)
        + ",\"line\":" + std::to_string(source.line())
        + ",\"message\":\"" + escapeJson(message) + "\",\"values\":[";
    for (std::size_t index = 0; index < values.size(); ++index) {
        if (index != 0)
            json += ',';
        json += std::to_string(values[index]);
    }
    writeFrame(json + "]}");
}

// 为早期草稿保留的数组树接口。新小节使用读取真实指针的重载。
struct TreeNode {
    int key = 0;
    int left = -1;
    int right = -1;
    int height = 1;
};

inline void tree(const std::vector<TreeNode>& nodes, int root, int active,
                 const std::string& message, bool found = false,
                 bool showHeight = false,
                 std::source_location source = std::source_location::current())
{
    std::vector<int> parent(nodes.size(), -1);
    std::vector<char> side(nodes.size(), 'r');
    for (std::size_t index = 0; index < nodes.size(); ++index) {
        const auto& node = nodes[index];
        if (node.left >= 0 && static_cast<std::size_t>(node.left) < nodes.size()) {
            parent[static_cast<std::size_t>(node.left)] = static_cast<int>(index);
            side[static_cast<std::size_t>(node.left)] = 'l';
        }
        if (node.right >= 0 && static_cast<std::size_t>(node.right) < nodes.size()) {
            parent[static_cast<std::size_t>(node.right)] = static_cast<int>(index);
            side[static_cast<std::size_t>(node.right)] = 'r';
        }
    }

    std::string json = "{\"kind\":\"tree\",\"root\":" + std::to_string(root)
        + ",\"active\":" + std::to_string(active)
        + ",\"found\":" + std::string(found ? "true" : "false")
        + ",\"showHeight\":" + std::string(showHeight ? "true" : "false")
        + ",\"line\":" + std::to_string(source.line())
        + ",\"message\":\"" + escapeJson(message)
        + "\",\"nodes\":[";
    for (std::size_t index = 0; index < nodes.size(); ++index) {
        if (index != 0)
            json += ',';
        json += "{\"id\":" + std::to_string(index)
            + ",\"key\":" + std::to_string(nodes[index].key)
            + ",\"parent\":" + std::to_string(parent[index])
            + ",\"side\":\"" + side[index] + "\",\"height\":"
            + std::to_string(nodes[index].height) + "}";
    }
    json += "]}";
    writeFrame(json);
}

struct Edge {
    int to = 0;
    int weight = 1;
};

inline void graph(const std::vector<std::vector<Edge>>& adjacency, int active,
                  const std::vector<bool>& visited, const std::vector<int>& pending,
                  const std::vector<int>& distances, const std::string& message,
                  const std::vector<int>& path = {}, bool directed = false,
                  const std::string& metric = {}, bool weighted = false,
                  const std::string& pendingLabel = "队列",
                  const std::vector<std::string>& labels = {},
                  std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"graph\",\"active\":" + std::to_string(active)
        + ",\"vertexCount\":" + std::to_string(adjacency.size())
        + ",\"directed\":" + std::string(directed ? "true" : "false")
        + ",\"weighted\":" + std::string(weighted ? "true" : "false")
        + ",\"line\":" + std::to_string(source.line())
        + ",\"metric\":\"" + escapeJson(metric) + "\",\"pendingLabel\":\""
        + escapeJson(pendingLabel) + "\""
        + ",\"message\":\"" + escapeJson(message) + "\",\"visited\":[";
    for (std::size_t index = 0; index < visited.size(); ++index) {
        if (index != 0)
            json += ',';
        json += visited[index] ? "true" : "false";
    }
    json += "],\"queue\":[";
    for (std::size_t index = 0; index < pending.size(); ++index) {
        if (index != 0)
            json += ',';
        json += std::to_string(pending[index]);
    }
    json += "],\"labels\":[";
    for (std::size_t index = 0; index < labels.size(); ++index) {
        if (index != 0)
            json += ',';
        json += '"' + escapeJson(labels[index]) + '"';
    }
    json += "],\"distances\":[";
    for (std::size_t index = 0; index < distances.size(); ++index) {
        if (index != 0)
            json += ',';
        json += distances[index] >= 100000000 ? "-1" : std::to_string(distances[index]);
    }
    json += "],\"path\":[";
    for (std::size_t index = 0; index < path.size(); ++index) {
        if (index != 0)
            json += ',';
        json += std::to_string(path[index]);
    }
    json += "],\"edges\":[";
    bool firstEdge = true;
    for (std::size_t from = 0; from < adjacency.size(); ++from) {
        for (const Edge& edge : adjacency[from]) {
            if (!firstEdge)
                json += ',';
            json += '[' + std::to_string(from) + ',' + std::to_string(edge.to)
                + ',' + std::to_string(edge.weight) + ']';
            firstEdge = false;
        }
    }
    writeFrame(json + "]}");
}

inline void matrix(const std::vector<std::vector<int>>& values, int activeRow,
                   int activeColumn, const std::string& message,
                   const std::vector<std::pair<int, int>>& path = {},
                   const std::string& annotation = {},
                   std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"matrix\",\"activeRow\":"
        + std::to_string(activeRow) + ",\"activeColumn\":"
        + std::to_string(activeColumn) + ",\"line\":" + std::to_string(source.line()) + ",\"message\":\""
        + escapeJson(message) + "\",\"annotation\":\""
        + escapeJson(annotation) + "\",\"path\":[";
    for (std::size_t index = 0; index < path.size(); ++index) {
        if (index != 0)
            json += ',';
        json += '[' + std::to_string(path[index].first) + ','
            + std::to_string(path[index].second) + ']';
    }
    json += "],\"values\":[";
    for (std::size_t row = 0; row < values.size(); ++row) {
        if (row != 0)
            json += ',';
        json += '[';
        for (std::size_t column = 0; column < values[row].size(); ++column) {
            if (column != 0)
                json += ',';
            json += std::to_string(values[row][column]);
        }
        json += ']';
    }
    writeFrame(json + "]}");
}

struct Record {
    int key = 0;
    std::string label;
};

inline void records(const std::vector<Record>& values, int first, int second,
                    int comparisons, const std::string& message,
                    std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"records\",\"first\":"
        + std::to_string(first) + ",\"second\":" + std::to_string(second)
        + ",\"comparisons\":" + std::to_string(comparisons)
        + ",\"line\":" + std::to_string(source.line())
        + ",\"message\":\"" + escapeJson(message) + "\",\"items\":[";
    for (std::size_t index = 0; index < values.size(); ++index) {
        if (index != 0)
            json += ',';
        json += "{\"key\":" + std::to_string(values[index].key)
            + ",\"label\":\"" + escapeJson(values[index].label) + "\"}";
    }
    writeFrame(json + "]}");
}

inline void hashTable(const std::vector<std::string>& slots, int active,
                      const std::string& message,
                      std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"hash\",\"active\":" + std::to_string(active)
        + ",\"line\":" + std::to_string(source.line())
        + ",\"message\":\"" + escapeJson(message) + "\",\"slots\":[";
    for (std::size_t index = 0; index < slots.size(); ++index) {
        if (index != 0)
            json += ',';
        json += "\"" + escapeJson(slots[index]) + "\"";
    }
    writeFrame(json + "]}");
}

inline void heap(const std::vector<int>& values, int active, const std::string& message,
                 std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"heap\",\"active\":" + std::to_string(active)
        + ",\"line\":" + std::to_string(source.line())
        + ",\"message\":\"" + escapeJson(message) + "\",\"values\":[";
    for (std::size_t index = 0; index < values.size(); ++index) {
        if (index != 0)
            json += ',';
        json += std::to_string(values[index]);
    }
    writeFrame(json + "]}");
}

inline void stack(const std::vector<int>& values, const std::string& message,
                  std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"stack\",\"message\":\""
        + escapeJson(message) + "\",\"line\":" + std::to_string(source.line()) + ",\"values\":[";
    for (std::size_t index = 0; index < values.size(); ++index) {
        if (index != 0)
            json += ',';
        json += std::to_string(values[index]);
    }
    writeFrame(json + "]}");
}

inline void ringQueue(const std::vector<int>& slots, int head, int size,
                      int active, const std::string& message,
                      std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"ring\",\"head\":" + std::to_string(head)
        + ",\"size\":" + std::to_string(size) + ",\"active\":"
        + std::to_string(active) + ",\"line\":" + std::to_string(source.line())
        + ",\"message\":\"" + escapeJson(message)
        + "\",\"slots\":[";
    for (std::size_t index = 0; index < slots.size(); ++index) {
        if (index != 0)
            json += ',';
        json += std::to_string(slots[index]);
    }
    writeFrame(json + "]}");
}

// Compatibility helpers keep previously saved exercises runnable after updates.
class Tree {
public:
    void insert(int key)
    {
        if (nodes_.empty()) {
            nodes_.push_back({key});
            publish(0, "插入根节点 " + std::to_string(key));
            return;
        }

        int current = 0;
        while (true) {
            const TreeNode node = nodes_[static_cast<std::size_t>(current)];
            publish(current, std::to_string(key) + " 与 " + std::to_string(node.key) + " 比较");
            int& child = key < node.key ? nodes_[static_cast<std::size_t>(current)].left
                                        : nodes_[static_cast<std::size_t>(current)].right;
            if (key == node.key) {
                publish(current, "发现重复值，忽略");
                return;
            }
            if (child >= 0) {
                current = child;
                continue;
            }
            child = static_cast<int>(nodes_.size());
            nodes_.push_back({key});
            publish(child, "插入节点 " + std::to_string(key));
            return;
        }
    }

    bool find(int key) const
    {
        int current = nodes_.empty() ? -1 : 0;
        while (current >= 0) {
            const TreeNode& node = nodes_[static_cast<std::size_t>(current)];
            publish(current, "查找 " + std::to_string(key) + "，比较节点 " + std::to_string(node.key));
            if (key == node.key) {
                publish(current, "找到目标节点 " + std::to_string(key), true);
                return true;
            }
            current = key < node.key ? node.left : node.right;
        }
        publish(-1, "目标不存在，搜索结束");
        return false;
    }

private:
    void publish(int active, const std::string& message, bool found = false) const
    {
        std::vector<int> parents(nodes_.size(), -1);
        std::vector<char> sides(nodes_.size(), 'r');
        for (std::size_t index = 0; index < nodes_.size(); ++index) {
            if (nodes_[index].left >= 0) {
                parents[static_cast<std::size_t>(nodes_[index].left)] = static_cast<int>(index);
                sides[static_cast<std::size_t>(nodes_[index].left)] = 'l';
            }
            if (nodes_[index].right >= 0) {
                parents[static_cast<std::size_t>(nodes_[index].right)] = static_cast<int>(index);
                sides[static_cast<std::size_t>(nodes_[index].right)] = 'r';
            }
        }
        std::string json = "{\"kind\":\"tree\",\"root\":0,\"active\":" + std::to_string(active)
            + ",\"found\":" + std::string(found ? "true" : "false")
            + ",\"message\":\"" + escapeJson(message) + "\",\"nodes\":[";
        for (std::size_t index = 0; index < nodes_.size(); ++index) {
            if (index != 0)
                json += ',';
            json += "{\"id\":" + std::to_string(index)
                + ",\"key\":" + std::to_string(nodes_[index].key)
                + ",\"parent\":" + std::to_string(parents[index])
                + ",\"side\":\"" + sides[index] + "\"}";
        }
        writeFrame(json + "]}");
    }

    std::vector<TreeNode> nodes_;
};

class Array {
public:
    explicit Array(std::vector<int> values) : values_(std::move(values))
    {
        trace::array(values_, -1, -1, "初始数组");
    }

    void insertionSort()
    {
        for (int index = 1; index < static_cast<int>(values_.size()); ++index) {
            int cursor = index;
            while (cursor > 0) {
                trace::array(values_, cursor - 1, cursor, "比较相邻位置");
                if (values_[static_cast<std::size_t>(cursor - 1)]
                    <= values_[static_cast<std::size_t>(cursor)])
                    break;
                std::swap(values_[static_cast<std::size_t>(cursor - 1)],
                          values_[static_cast<std::size_t>(cursor)]);
                trace::array(values_, cursor - 1, cursor, "逆序，交换两个元素");
                --cursor;
            }
            trace::array(values_, index, index, "本轮结束", index);
        }
        trace::array(values_, -1, -1, "排序完成", static_cast<int>(values_.size()) - 1);
    }

private:
    std::vector<int> values_;
};

class Graph {
public:
    explicit Graph(std::vector<std::vector<int>> edges) : edges_(std::move(edges)) {}

    void breadthFirstSearch(int start)
    {
        std::vector<std::vector<Edge>> adjacency(edges_.size());
        for (std::size_t from = 0; from < edges_.size(); ++from)
            for (int to : edges_[from])
                adjacency[from].push_back({to, 1});
        std::vector<bool> visited(edges_.size(), false);
        std::vector<int> distances(edges_.size(), -1);
        std::vector<int> pending{start};
        visited[static_cast<std::size_t>(start)] = true;
        distances[static_cast<std::size_t>(start)] = 0;
        graph(adjacency, start, visited, pending, distances, "起点入队");
        while (!pending.empty()) {
            const int current = pending.front();
            pending.erase(pending.begin());
            graph(adjacency, current, visited, pending, distances, "节点出队并访问");
            for (const Edge& edge : adjacency[static_cast<std::size_t>(current)]) {
                if (visited[static_cast<std::size_t>(edge.to)]) {
                    graph(adjacency, current, visited, pending, distances, "邻居已访问，跳过");
                    continue;
                }
                visited[static_cast<std::size_t>(edge.to)] = true;
                distances[static_cast<std::size_t>(edge.to)] = distances[static_cast<std::size_t>(current)] + 1;
                pending.push_back(edge.to);
                graph(adjacency, edge.to, visited, pending, distances, "发现邻居并入队");
            }
        }
        graph(adjacency, -1, visited, pending, distances, "BFS 完成");
    }

private:
    std::vector<std::vector<int>> edges_;
};

// Older standalone exercises can still call trace::emit. Qt defines emit as a macro.
#ifndef emit
inline void emit(const std::string& json)
{
    writeFrame(json);
}
#endif

} // namespace trace
