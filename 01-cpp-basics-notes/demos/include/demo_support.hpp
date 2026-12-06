#pragma once

#include <ostream>
#include <stdexcept>
#include <string>

namespace note_demos {

inline void require(bool condition, const std::string& message)
{
    if (!condition)
        throw std::runtime_error(message);
}

inline void heading(std::ostream& out, const char* title)
{
    out << "\n--- " << title << " ---\n";
}

} // namespace note_demos
