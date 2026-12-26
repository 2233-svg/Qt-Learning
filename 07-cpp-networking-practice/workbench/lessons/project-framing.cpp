#include "framed_loopback.hpp"

int main()
{
    const std::string payload{"id=42;name=Qt\0note", 18};
    const int response = framed_loopback::exchange(payload, [](net::socket_t socket, const std::string& message) {
        const auto header = htonl(static_cast<std::uint32_t>(message.size()));
        const auto* bytes = reinterpret_cast<const char*>(&header);
        const std::size_t bodySplit = 6;
        if (!net::send_all(socket, bytes, 2) || !net::send_all(socket, bytes + 2, 2))
            return false;
        lesson::wireEvent("TCP · 实际请求", "客户端", "服务端", "分两段发送长度头",
            "长度来自实际正文", {bytes, sizeof(header)}, {{"字节数", lesson::number(message.size())}});
        if (!net::send_all(socket, message.data(), bodySplit)
            || !net::send_all(socket, message.data() + bodySplit, message.size() - bodySplit))
            return false;
        lesson::wireEvent("TCP · 实际请求", "客户端", "服务端", "分两段发送正文",
            "含 NUL 的正文按字节发送", message, {{"正文长度", lesson::number(message.size())}});
        return true;
    });
    lesson::projectCheck("echo", response == 0, "按长度重建实际二进制请求，回送字节与原样本相同",
        {{"回环运行退出码", lesson::number(response)}});
    return response;
}
