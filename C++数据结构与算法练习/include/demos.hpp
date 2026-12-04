#pragma once

#include <iosfwd>
#include <cstddef>
#include <cstddef>
#include <string_view>

namespace dsa {
using Demo = void (*)(std::ostream&);
struct Entry { std::string_view name; std::string_view topic; Demo run; };
const Entry* entries(std::size_t& count);
void run_all(std::ostream& out);
}
