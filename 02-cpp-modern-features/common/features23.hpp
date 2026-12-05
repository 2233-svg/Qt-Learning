#pragma once
// CMake 用真实编译探测覆盖此值。部分 MSVC 版本接受语法但未定义标准特性宏。
// 根目录手写 VS 工程使用已验证的 MSVC 19.44+ 后备判定。
#ifndef LAB_HAS_EXPLICIT_OBJECT
#if (defined(__cpp_explicit_this_parameter) && __cpp_explicit_this_parameter >= 202110L) || (defined(_MSC_VER) && _MSC_VER >= 1944)
#define LAB_HAS_EXPLICIT_OBJECT 1
#else
#define LAB_HAS_EXPLICIT_OBJECT 0
#endif
#endif
