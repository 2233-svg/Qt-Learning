#pragma once
#include "../../common/console_utf8.hpp"
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

namespace lab {
struct Pending : std::logic_error {
    Pending() : std::logic_error("请完成同目录 exercise.hpp 中的 TODO。") {}
};
struct Unsupported : std::runtime_error {
    explicit Unsupported(const char* reason) : std::runtime_error(reason) {}
};
inline void require(bool condition, const char* message) {
    if (!condition) throw std::runtime_error(message);
}
template<class T> void show(const T& value) { std::cout << value; }
template<class T> void show(const std::vector<T>& values) {
    std::cout << '{';
    bool first = true;
    for (const auto& value : values) {
        if (!first) std::cout << ',';
        show(value);
        first = false;
    }
    std::cout << '}';
}
template<class A, class B> void equal(const A& actual, const B& expected, const char* message) {
    std::cout << "  实际="; show(actual);
    std::cout << "，期望="; show(expected);
    std::cout << '\n';
    if (!(actual == expected)) throw std::runtime_error(message);
}

// 每个程序只包含当前题目，无需注册题目列表或输入编号。
template<class Demo, class Exercise>
int run(int argc, char** argv, const char* id, const char* title,
        const char* goal, Demo demo, Exercise exercise) {
    console_utf8::configure();
    const std::string action = argc > 1 ? argv[1] : "--demo";
    if (argc == 2 && action == "--help") {
        std::cout << id << ' ' << title << "\n直接运行：演示\n--exercise：检查自己的实现\n";
        return 0;
    }
    if (argc > 2 || (action != "--demo" && action != "--exercise" && action != "--check")) {
        std::cerr << "用法：本程序 [--demo | --exercise | --check | --help]\n";
        return 1;
    }
    std::cout << '[' << id << "] " << title << "\n目标：" << goal << '\n';
    try {
        if (action == "--exercise") exercise();
        else demo();
        std::cout << "PASS\n";
        return 0;
    } catch (const Pending& e) {
        std::cout << "PENDING: " << e.what() << '\n';
        return 2;
    } catch (const Unsupported& e) {
        std::cout << "SKIP: " << e.what() << '\n';
        return 77;
    } catch (const std::exception& e) {
        std::cerr << "FAIL: " << e.what() << '\n';
        return 1;
    } catch (...) {
        std::cerr << "FAIL: 未知异常\n";
        return 1;
    }
}
}
