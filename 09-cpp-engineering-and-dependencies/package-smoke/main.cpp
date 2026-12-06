#include <practice/math.hpp>
#include <cstdint>
int main(){std::int64_t value=0;return practice::checked_add(40,2,value)&&value==42?0:1;}
