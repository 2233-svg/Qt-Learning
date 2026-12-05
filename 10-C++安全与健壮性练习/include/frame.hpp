#pragma once
#include <cstddef>
#include <cstdint>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace security {
inline constexpr std::size_t max_payload = 1024 * 1024;
std::vector<std::uint8_t> encode(std::string_view payload);
// Requires exactly one complete frame; distinguishes malformed/truncated input by rejecting it.
std::optional<std::string> decode(const std::uint8_t* bytes, std::size_t size);
}
