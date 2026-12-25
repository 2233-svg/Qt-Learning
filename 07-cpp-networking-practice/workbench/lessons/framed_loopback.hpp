#pragma once

#include "net.hpp"
#include "network_trace.hpp"

#include <array>
#include <cstdint>
#include <cstring>
#include <string>
#include <thread>

namespace framed_loopback {

template <typename Send>
int exchange(const std::string& payload, Send send,
             std::source_location source = std::source_location::current())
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
        lesson::wireEvent("TCP · 长度前缀", "客户端", "本机服务端", "服务端解析头", "服务端收到 4 字节长度",
                          {header.data(), header.size()}, {{"载荷长度", lesson::number(length)}}, false, source);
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

    const bool bodySent = send(client, payload);
    if (!bodySent) {
        net::close_socket(client);
        server.join();
        net::close_socket(listener);
        return 6;
    }

    std::array<char, 4> responseHeader{};
    bool receivedReply = net::recv_exact(client, responseHeader.data(), responseHeader.size());
    std::string response;
    if (receivedReply) {
        std::uint32_t replyLength = 0;
        std::memcpy(&replyLength, responseHeader.data(), responseHeader.size());
        const auto size = ntohl(replyLength);
        receivedReply = size <= 128;
        if (receivedReply) {
            response.resize(size);
            receivedReply = net::recv_exact(client, response.data(), response.size());
        }
    }
    lesson::wireEvent("TCP · 长度前缀", "客户端", "本机服务端", "回送正文", "客户端按长度恢复一条响应", response,
                      {{"响应", response}, {"与原始消息相同", lesson::yes(response == payload)}}, true, source);

    net::close_socket(client);
    server.join();
    net::close_socket(listener);
    return serverOk && receivedReply && response == payload ? 0 : 6;
}

} // namespace framed_loopback
