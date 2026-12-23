#pragma once

// mdspan 用多维下标访问已有存储。数组必须在视图使用期间保持有效。
#include <cstddef>
#include <iostream>
#include <version>

#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
#include <mdspan>
#endif

namespace article {
inline int run()
{
#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
    int data[]{1, 2, 3, 4, 5, 6};
    std::mdspan<int, std::extents<std::size_t, 2, 3>> matrix(data);
    // 默认 layout_right 按行排列，第二行第三列对应 data[5]。
    std::cout << "First cell: " << matrix[0, 0] << '\n';
    std::cout << "Last cell: " << matrix[1, 2] << '\n';
    return 0;
#else
    std::cout << "SKIP: std::mdspan is unavailable in this standard library.\n";
    return 77;
#endif
}
}
