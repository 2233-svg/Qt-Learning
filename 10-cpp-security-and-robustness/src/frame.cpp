#include "frame.hpp"
#include <limits>
#include <stdexcept>

namespace security {
std::vector<std::uint8_t> encode(std::string_view payload) {
    if(payload.size()>max_payload||payload.size()>std::numeric_limits<std::uint32_t>::max())throw std::length_error("frame exceeds configured limit");
    const auto n=static_cast<std::uint32_t>(payload.size());
    std::vector<std::uint8_t> out(4+payload.size());
    out[0]=static_cast<std::uint8_t>(n>>24);out[1]=static_cast<std::uint8_t>(n>>16);out[2]=static_cast<std::uint8_t>(n>>8);out[3]=static_cast<std::uint8_t>(n);
    for(std::size_t i=0;i<payload.size();++i)out[4+i]=static_cast<std::uint8_t>(payload[i]);
    return out;
}
std::optional<std::string> decode(const std::uint8_t* bytes,std::size_t size) {
    if(bytes==nullptr||size<4)return std::nullopt;
    const std::uint32_t n=(std::uint32_t(bytes[0])<<24)|(std::uint32_t(bytes[1])<<16)|(std::uint32_t(bytes[2])<<8)|std::uint32_t(bytes[3]);
    if(n>max_payload||static_cast<std::size_t>(n)!=size-4)return std::nullopt;
    return std::string(reinterpret_cast<const char*>(bytes+4),n);
}
}
