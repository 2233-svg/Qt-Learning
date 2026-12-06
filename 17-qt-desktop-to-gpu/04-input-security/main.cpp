#include "course.hpp"
#include "frame.hpp"
#include <functional>
#include <string>

void rejected(const char* code, const std::function<void()>& action)
{
    try { action(); }
    catch (const std::exception& error) {
        course::expect(std::string(error.what()), std::string(code), "拒绝原因");
        return;
    }
    throw std::runtime_error("恶意输入未被拒绝");
}
int main()
{
    return course::run("[04] 先限定资源，再解释协议", [] {
        course::expect(frames::decode(frames::encode("task:你好")), std::string("task:你好"), "UTF-8 字节往返");
        course::expect(frames::decode(frames::encode("")), std::string(), "允许空载荷");
        course::expect(frames::decode(frames::encode(std::string(4096, 'x'))).size(), std::size_t{4096}, "上限边界");
        rejected("E_LIMIT", [] { frames::encode(std::string(4097, 'x')); });
        for (std::size_t n = 0; n != 8; ++n)
            rejected("E_TRUNCATED_HEADER", [n] { frames::decode(std::vector<std::uint8_t>(n)); });
        auto frame = frames::encode("abc");
        auto bad = frame; bad[0] = 0; rejected("E_MAGIC", [&] { frames::decode(bad); });
        bad = frame; bad[2] = 2; rejected("E_VERSION_OR_FLAGS", [&] { frames::decode(bad); });
        bad = frame; bad[3] = 1; rejected("E_VERSION_OR_FLAGS", [&] { frames::decode(bad); });
        bad = frame; bad[4] = 255; rejected("E_LIMIT", [&] { frames::decode(bad); });
        bad = frame; bad.pop_back(); rejected("E_LENGTH", [&] { frames::decode(bad); });
        bad = frame; bad.push_back(0); rejected("E_LENGTH", [&] { frames::decode(bad); });
        std::cout << "格式=TK、版本、标志、32 位网络序长度、载荷；先查长度再构造字符串。\n";
    });
}
