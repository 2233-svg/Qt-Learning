#include "framed_loopback.hpp"

int main()
{
    const std::string payload = "hello over TCP";
    return framed_loopback::exchange(payload, [](net::socket_t client, const std::string& message) {
        const auto networkLength = htonl(static_cast<std::uint32_t>(message.size()));
        const bool headerSent = net::send_all(client, &networkLength, sizeof(networkLength));
        lesson::wireEvent("TCP · 长度前缀", "客户端", "本机服务端", "发送头", "客户端发送固定长度头",
            {reinterpret_cast<const char*>(&networkLength), sizeof(networkLength)},
            {{"载荷长度", lesson::number(message.size())}, {"发送成功", lesson::yes(headerSent)}});
        const bool bodySent = headerSent && net::send_all(client, message.data(), message.size());
        lesson::wireEvent("TCP · 长度前缀", "客户端", "本机服务端", "发送正文", "客户端发送载荷", message,
                          {{"载荷", message}, {"发送成功", lesson::yes(bodySent)}});
        return bodySent;
    });
}
