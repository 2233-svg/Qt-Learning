#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>

namespace {
std::uint64_t count_naive(const std::vector<int>& v){std::uint64_t n=0;for(std::size_t i=0;i<v.size();++i)for(std::size_t j=i+1;j<v.size();++j)if(v[i]==v[j])++n;return n;}
std::uint64_t count_sorted(std::vector<int> v){std::sort(v.begin(),v.end());std::uint64_t result=0;for(std::size_t i=0;i<v.size();){std::size_t j=i+1;while(j<v.size()&&v[j]==v[i])++j;const std::uint64_t k=j-i;result+=k*(k-1)/2;i=j;}return result;}
template<class F> auto measure(F&& f){const auto start=std::chrono::steady_clock::now();auto value=f();const auto ms=std::chrono::duration<double,std::milli>(std::chrono::steady_clock::now()-start).count();return std::make_pair(value,ms);}
}
int main(){std::vector<int> input;input.reserve(30000);std::uint32_t state=0x12345678;for(int i=0;i<30000;++i){state^=state<<13;state^=state>>17;state^=state<<5;input.push_back(static_cast<int>(state%1000));}
    auto slow=measure([&]{return count_naive(input);});auto fast=measure([&]{return count_sorted(input);});
    if(slow.first!=fast.first){std::cerr<<"results differ\n";return 1;}
    std::cout<<"same answer="<<slow.first<<"\nO(n^2)="<<slow.second<<" ms; sort-and-count O(n log n)="<<fast.second<<" ms\n";
}
