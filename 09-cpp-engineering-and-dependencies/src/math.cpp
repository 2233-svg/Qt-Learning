#include "practice/math.hpp"
#include <charconv>
#include <limits>

namespace practice {
bool checked_add(std::int64_t a, std::int64_t b, std::int64_t& result) noexcept {
    if ((b > 0 && a > std::numeric_limits<std::int64_t>::max() - b) ||
        (b < 0 && a < std::numeric_limits<std::int64_t>::min() - b)) return false;
    result = a + b; return true;
}
bool parse_score(std::string_view text, int& result) noexcept {
    if (text.empty() || text.size() > 3) return false;
    int value = 0; const auto parsed = std::from_chars(text.data(), text.data()+text.size(), value);
    if (parsed.ec != std::errc{} || parsed.ptr != text.data()+text.size() || value < 0 || value > 100) return false;
    result=value; return true;
}
}
