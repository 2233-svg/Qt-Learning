#pragma once
// Fundamental types keep the standalone listing compilation free of SDK include paths.
extern "C" unsigned long long arch_cpp_scale(unsigned long long value);
extern "C" unsigned long long arch_cpp_sum(const unsigned long long* values, unsigned long long count);
