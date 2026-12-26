#include "frame.hpp"
#include "lesson_trace.hpp"

#include <array>
#include <string>

int main()
{
    const std::string original{"x\0y", 3};
    const auto frame = security::encode(original);
    const auto decoded = security::decode(frame.data(), frame.size());
    if (frame.empty())
        return 1;
    const auto partial = security::decode(frame.data(), frame.size() - 1);
    const auto bytes = [](const auto& value) {
        return lesson::detail::hexBytes({reinterpret_cast<const char*>(value.data()), value.size()});
    };
    lesson::step("实际写入的编码帧", {{"帧字节", bytes(frame)}});
    lesson::projectCheck("roundtrip", decoded == original && !partial,
        "只交付完整消息，保留正文中的 NUL",
        {{"实际解出正文", decoded ? bytes(*decoded) : "无"}, {"截断可用", lesson::yes(partial.has_value())}});
}
