// 23.06 mdspan
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>
#include <vector>
#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
#include <mdspan>
#endif

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
std::vector<int> matrix_column() {
#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
    int data[]{1,2,3,4,5,6}; // 使用平坦连续存储，避免跨子数组的指针运算。
    // mdspan 借用连续数据并提供多维下标。extents 的 2、3 指定二维大小，默认按行排列。
    std::mdspan<int,std::extents<std::size_t,2,3>> matrix(data);
    // extent(0) 返回第一个维度的大小。matrix[行,列] 从 0 开始，下方取第 3 列的两个元素。
    lab::equal(matrix.extent(0), std::size_t{2}, "行数");
    return {matrix[0,2], matrix[1,2]};
#else
    throw lab::Unsupported("标准库未实现 std::mdspan。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "23.06", "mdspan", "2x3 矩阵第三列为 {3,6}",
        [] { lesson_check::run(reference23::matrix_column); },
        [] { lesson_check::run(practice23::matrix_column); });
}
