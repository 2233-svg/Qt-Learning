#include <practice/math.hpp>
#include <iostream>
int main(){std::int64_t sum=0;if(!practice::checked_add(20,22,sum)){return 1;}std::cout<<"checked sum="<<sum<<'\n';int score=0;if(practice::parse_score("98",score))std::cout<<"score="<<score<<'\n';return 0;}
