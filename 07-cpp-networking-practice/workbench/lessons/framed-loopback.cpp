#include "net.hpp"
#include "lesson_trace.hpp"

#include <array>
#include <cstdint>
#include <cstring>
#include <string>
#include <thread>
#include <vector>

int main()
{
    net::Runtime runtime;
    if (!runtime.ok()) return 1;

    const net::socket_t listener = ::socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (listener == net::invalid_socket) return 2;
    sockaddr_in local{};
    local.sin_family = AF_INET;
    local.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    local.sin_port = 0;
    if (::bind(listener, reinterpret_cast<const sockaddr*>(&local),
               static_cast<net::socket_len_t>(sizeof(local))) != 0
        || ::listen(listener, 1) != 0) {
        net::close_socket(listener);
        return 3;
    }
    net::socket_len_t addressSize = static_cast<net::socket_len_t>(sizeof(local));
    if (::getsockname(listener, reinterpret_cast<sockaddr*>(&local), &addressSize) != 0) {
        net::close_socket(listener);
        return 4;
    }

    std::string received;
    bool serverOk = false;
    std::thread server([&] {
        const net::socket_t peer = net::accept_one(listener);
        if (peer == net::invalid_socket) return;
        std::array<char, 4> header{};
        if (!net::recv_exact(peer, header.data(), header.size())) {
            net::close_socket(peer);
            return;
        }
        std::uint32_t networkLength = 0;
        std::memcpy(&networkLength, header.data(), header.size());
        const std::uint32_t length = ntohl(networkLength);
        lesson::step("服务端收到 4 字节长度", {{"载荷长度", lesson::number(length)}});
        if (length > 128) {
            net::close_socket(peer);
            return;
        }

        received.resize(length);
        if (!net::recv_exact(peer, received.data(), received.size())) {
            net::close_socket(peer);
            return;
        }
        serverOk = net::send_all(peer, header.data(), header.size())
            && net::send_all(peer, received.data(), received.size());
        net::close_socket(peer);
    });

    const auto port = std::to_string(ntohs(local.sin_port));
    const net::socket_t client = net::connect_tcp("127.0.0.1", port);
    if (client == net::invalid_socket) {
        net::close_socket(listener);
        server.join();
        return 5;
    }

    const std::string payload = "hello over TCP";
    const auto networkLength = htonl(static_cast<std::uint32_t>(payload.size()));
    const bool headerSent = net::send_all(client, &networkLength, sizeof(networkLength));
    lesson::step("客户端发送固定长度头", {{"头部字节数", lesson::number(sizeof(networkLength))},
        {"载荷长度", lesson::number(payload.size())}, {"发送成功", lesson::yes(headerSent)}});
    const bool bodySent = headerSent && net::send_all(client, payload.data(), payload.size());
    lesson::step("客户端发送载荷", {{"载荷", payload}, {"发送成功", lesson::yes(bodySent)}});

    std::array<char, 4> responseHeader{};
    bool receivedReply = bodySent
        && net::recv_exact(client, responseHeader.data(), responseHeader.size());
    std::string response;
    if (receivedReply) {
        std::uint32_t replyLength = 0;
        std::memcpy(&replyLength, responseHeader.data(), responseHeader.size());
        response.resize(ntohl(replyLength));
        receivedReply = response.size() <= 128
            && net::recv_exact(client, response.data(), response.size());
    }
    lesson::step("客户端按长度恢复一条响应", {{"响应", response},
        {"与原始消息相同", lesson::yes(response == payload)}});

    net::close_socket(client);
    server.join();
    net::close_socket(listener);
    return serverOk && receivedReply && response == payload ? 0 : 6;
}
