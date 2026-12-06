#pragma once
#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

namespace frames {
constexpr std::uint32_t max_payload = 4096;
inline std::vector<std::uint8_t> encode(const std::string& payload)
{
    if (payload.size() > max_payload) throw std::length_error("E_LIMIT");
    const auto size = static_cast<std::uint32_t>(payload.size());
    std::vector<std::uint8_t> result{'T', 'K', 1, 0,
        static_cast<std::uint8_t>(size >> 24), static_cast<std::uint8_t>(size >> 16),
        static_cast<std::uint8_t>(size >> 8), static_cast<std::uint8_t>(size)};
    result.insert(result.end(), payload.begin(), payload.end());
    return result;
}
inline std::string decode(const std::vector<std::uint8_t>& bytes)
{
    if (bytes.size() < 8) throw std::runtime_error("E_TRUNCATED_HEADER");
    if (bytes[0] != 'T' || bytes[1] != 'K') throw std::runtime_error("E_MAGIC");
    if (bytes[2] != 1 || bytes[3] != 0) throw std::runtime_error("E_VERSION_OR_FLAGS");
    const std::uint32_t size = (std::uint32_t{bytes[4]} << 24) | (std::uint32_t{bytes[5]} << 16)
                             | (std::uint32_t{bytes[6]} << 8) | bytes[7];
    if (size > max_payload) throw std::length_error("E_LIMIT");
    if (bytes.size() - 8 != size) throw std::runtime_error("E_LENGTH");
    return std::string(bytes.begin() + 8, bytes.end());
}
}
