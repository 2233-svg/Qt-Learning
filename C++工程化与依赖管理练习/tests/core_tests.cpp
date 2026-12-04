#include <practice/math.hpp>
#include <cstdint>
#include <limits>
#include <stdexcept>
void check(bool ok){if(!ok)throw std::runtime_error("core test failed");}
int main(){std::int64_t value=0;check(practice::checked_add(20,22,value)&&value==42);check(!practice::checked_add(std::numeric_limits<std::int64_t>::max(),1,value));int score=-1;check(practice::parse_score("100",score)&&score==100);check(!practice::parse_score("1000",score));check(!practice::parse_score("8x",score));}
