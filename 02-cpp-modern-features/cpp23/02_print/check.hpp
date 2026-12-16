#pragma once
#include "../../common/lab.hpp"
#include <version>
#include <cstdio>
#include <memory>
#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
#include <print>
#endif

namespace lesson_check {
template<class Function>
void run(Function f) {
#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
            std::FILE* temporary = nullptr;
#ifdef _MSC_VER
            (void)tmpfile_s(&temporary);
#else
            temporary = std::tmpfile();
#endif
            // decltype(&std::fclose) 得到关闭函数的指针类型。unique_ptr 析构时用它关闭流。
            std::unique_ptr<std::FILE,decltype(&std::fclose)> file(temporary, &std::fclose);
            lab::require(static_cast<bool>(file), "无法创建临时流");
            f(file.get());
            // get() 借出 FILE*。fflush 写完缓冲区，rewind 将位置移回开头，方便下面读回输出。
            lab::require(std::fflush(file.get()) == 0, "flush 失败");
            std::rewind(file.get());
            char buffer[128]{};
            const auto count = std::fread(buffer,1,sizeof(buffer),file.get());
            lab::equal(std::string(buffer,count), "Hello, C++23! 0042\n", "print 输出不匹配");
#else
            (void)f; throw lab::Unsupported("标准库未实现 std::print。");
#endif
}
}
