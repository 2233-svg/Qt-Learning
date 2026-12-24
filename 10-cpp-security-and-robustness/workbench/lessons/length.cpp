#include "lesson_trace.hpp"
#include "frame.hpp"

int main()
{
    const std::string message = "hello";
    const auto bytes = security::encode(message);
    lesson::step("编码后", {{"载荷", lesson::number(message.size())}, {"总字节", lesson::number(bytes.size())}});
    const auto decoded = security::decode(bytes.data(), bytes.size());
    lesson::step("解码后", {{"接受", lesson::yes(decoded.has_value())}, {"内容", decoded.value_or("")}});
    return decoded == message ? 0 : 1;
}
