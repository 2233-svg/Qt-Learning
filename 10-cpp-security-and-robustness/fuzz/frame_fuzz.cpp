#include "frame.hpp"
#include <cstddef>
#include <cstdint>
extern "C" int LLVMFuzzerTestOneInput(const std::uint8_t* data,std::size_t size){(void)security::decode(data,size);return 0;}
