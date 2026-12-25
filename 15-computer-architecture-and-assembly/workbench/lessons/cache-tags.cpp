// 学习目标：模拟直接映射缓存，比较索引与 tag。
// 动手实验：将地址序列改为 0、1、2、3，比较命中数。
// 运行前预测：地址 0 与 8 映射到同一槽，是否代表缓存命中？
// 验收：默认 0、1、8、0：一次命中、三次失效。

#include "lesson_trace.hpp"

#include <array>
int main(){
    std::array<int,2> tags{-1,-1};int hits=0;
    for(int address:{0,1,8,0}){
        const int block=address/4,index=block%2,tag=block/2;
        const int oldTag = tags[index];
        const bool hit=oldTag==tag;if(hit)++hits;tags[index]=tag;
        lesson::step("直接映射访问",{{"地址",lesson::number(address)},{"槽位",lesson::number(index)},
            {"tag",lesson::number(tag)},{"命中",lesson::yes(hit)},{"累计命中",lesson::number(hits)},
            {"旧 tag",lesson::number(oldTag)}, {"槽 0",lesson::number(tags[0])}, {"槽 1",lesson::number(tags[1])}});
    }
}
