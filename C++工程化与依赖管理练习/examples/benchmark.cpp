#include <practice/math.hpp>
#include <chrono>
#include <cstdint>
#include <iostream>
int main(){constexpr std::int64_t rounds=5000000;volatile std::int64_t sink=0;const auto begin=std::chrono::steady_clock::now();for(std::int64_t i=0;i<rounds;++i){std::int64_t out=0;practice::checked_add(i,1,out);sink=sink+out;}const auto elapsed=std::chrono::duration<double,std::milli>(std::chrono::steady_clock::now()-begin).count();std::cout<<"checked_add "<<rounds<<" rounds: "<<elapsed<<" ms; sink="<<sink<<"\n";}
