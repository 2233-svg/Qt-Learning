#pragma once
namespace config17 {
inline int max_connections = 100;
// 定义在另一个翻译单元，验证头文件 inline 变量只有同一个实体。
int* address_from_other_file();
}
