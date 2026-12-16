#pragma once
namespace config17 {
// C++17 的 inline 变量可以定义在头文件里。多个 .cpp 包含这个头时共享同一个变量。
inline int max_connections = 100;
// 定义在另一个翻译单元，验证头文件 inline 变量只有同一个实体。
int* address_from_other_file();
}
