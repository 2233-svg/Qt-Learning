#pragma once
#include <cstdint>
#include <string_view>

namespace practice {
// Returns false rather than overflowing the signed result.
bool checked_add(std::int64_t a, std::int64_t b, std::int64_t& result) noexcept;
// Parses a bounded decimal integer; rejects empty, malformed and overlong input.
bool parse_score(std::string_view text, int& result) noexcept;
}
