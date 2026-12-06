#include "frame.hpp"
#include "../../common/console_utf8.hpp"
#include <iostream>
#include <stdexcept>
void check(bool ok){if(!ok)throw std::runtime_error("security test failed");}
int main(){
    console_utf8::configure();
    const auto frame=security::encode("hello");auto text=security::decode(frame.data(),frame.size());check(text&&*text=="hello");
    check(!security::decode(nullptr,0));check(!security::decode(frame.data(),3));
    auto trailing=frame;trailing.push_back(0);check(!security::decode(trailing.data(),trailing.size()));
    std::uint8_t oversize[]{0,0x10,0,1};check(!security::decode(oversize,sizeof oversize));
    const auto empty=security::encode("");check(security::decode(empty.data(),empty.size()).has_value());
    bool rejected=false;try{(void)security::encode(std::string(security::max_payload+1,'x'));}catch(const std::length_error&){rejected=true;}check(rejected);
    std::cout<<"有界帧协议通过：空帧、截断、尾随数据、超限和 round-trip。\n";
}
