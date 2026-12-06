#include "kernels.hpp"

extern "C" unsigned long long arch_cpp_scale(unsigned long long value)
{
    return value * 5 + 3;
}

extern "C" unsigned long long arch_cpp_sum(const unsigned long long* values, unsigned long long count)
{
    unsigned long long result = 0;
    for (unsigned long long i = 0; i != count; ++i) result += values[i];
    return result;
}
