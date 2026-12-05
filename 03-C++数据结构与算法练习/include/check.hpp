#pragma once
#include <stdexcept>
// Unlike assert, CHECK remains active in Release builds.
#define CHECK(...) do { if (!(__VA_ARGS__)) throw std::runtime_error("check failed: " #__VA_ARGS__); } while (false)
