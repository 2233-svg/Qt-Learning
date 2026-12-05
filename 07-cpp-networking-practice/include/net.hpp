#pragma once

// A deliberately small cross-platform socket layer for the exercises.
// It keeps the examples readable; production code should wrap handles in RAII.
#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <winsock2.h>
#include <ws2tcpip.h>
#else
#include <arpa/inet.h>
#include <netdb.h>
#include <netinet/in.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <unistd.h>
#endif

#include "../../common/console_utf8.hpp"

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <string>

namespace net {
#ifdef _WIN32
using socket_t = SOCKET;
using socket_len_t = int;
inline constexpr socket_t invalid_socket = INVALID_SOCKET;
class Runtime {
public:
    Runtime() {
        console_utf8::configure();
        WSADATA data{};
        ok_ = WSAStartup(MAKEWORD(2, 2), &data) == 0;
    }
    ~Runtime() { if (ok_) WSACleanup(); }
    bool ok() const { return ok_; }
private:
    bool ok_ = false;
};
inline void close_socket(socket_t s) { if (s != invalid_socket) closesocket(s); }
inline int last_error() { return WSAGetLastError(); }
#else
using socket_t = int;
using socket_len_t = socklen_t;
inline constexpr socket_t invalid_socket = -1;
class Runtime {
public:
    Runtime() { console_utf8::configure(); }
    bool ok() const { return true; }
};
inline void close_socket(socket_t s) { if (s != invalid_socket) ::close(s); }
inline int last_error() { return errno; }
#endif

inline bool send_all(socket_t s, const void* data, std::size_t size) {
    const auto* p = static_cast<const char*>(data);
    while (size) {
        const auto chunk = static_cast<int>(std::min<std::size_t>(size, 1u << 20));
#ifdef _WIN32
        const int n = ::send(s, p, chunk, 0);
#else
#ifdef MSG_NOSIGNAL
        const int n = static_cast<int>(::send(s, p, static_cast<std::size_t>(chunk), MSG_NOSIGNAL));
#else
        const int n = static_cast<int>(::send(s, p, static_cast<std::size_t>(chunk), 0));
#endif
#endif
        if (n <= 0) return false;
        p += n;
        size -= static_cast<std::size_t>(n);
    }
    return true;
}

// Read exactly size bytes. false means EOF or an error happened first.
inline bool recv_exact(socket_t s, void* data, std::size_t size) {
    auto* p = static_cast<char*>(data);
    while (size) {
        const auto chunk = static_cast<int>(std::min<std::size_t>(size, 1u << 20));
#ifdef _WIN32
        const int n = ::recv(s, p, chunk, 0);
#else
        const int n = static_cast<int>(::recv(s, p, static_cast<std::size_t>(chunk), 0));
#endif
        if (n <= 0) return false;
        p += n;
        size -= static_cast<std::size_t>(n);
    }
    return true;
}

inline socket_t listen_tcp(const std::string& port) {
    addrinfo hints{};
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;
    hints.ai_flags = AI_PASSIVE;
    addrinfo* list = nullptr;
    if (getaddrinfo(nullptr, port.c_str(), &hints, &list) != 0) return invalid_socket;
    socket_t server = invalid_socket;
    for (auto* p = list; p; p = p->ai_next) {
        server = ::socket(p->ai_family, p->ai_socktype, p->ai_protocol);
        if (server == invalid_socket) continue;
        int yes = 1;
#ifdef _WIN32
        setsockopt(server, SOL_SOCKET, SO_REUSEADDR, reinterpret_cast<const char*>(&yes), sizeof(yes));
#else
        setsockopt(server, SOL_SOCKET, SO_REUSEADDR, &yes, sizeof(yes));
#endif
        // Prefer a dual-stack IPv6 wildcard socket so both ::1 and 127.0.0.1 work.
        if (p->ai_family == AF_INET6) {
            int v6_only = 0;
#ifdef _WIN32
            setsockopt(server, IPPROTO_IPV6, IPV6_V6ONLY, reinterpret_cast<const char*>(&v6_only), sizeof(v6_only));
#else
            setsockopt(server, IPPROTO_IPV6, IPV6_V6ONLY, &v6_only, sizeof(v6_only));
#endif
        }
        if (::bind(server, p->ai_addr, static_cast<socket_len_t>(p->ai_addrlen)) == 0 && ::listen(server, SOMAXCONN) == 0) break;
        close_socket(server);
        server = invalid_socket;
    }
    freeaddrinfo(list);
    return server;
}

inline socket_t connect_tcp(const std::string& host, const std::string& port) {
    addrinfo hints{};
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;
    addrinfo* list = nullptr;
    if (getaddrinfo(host.c_str(), port.c_str(), &hints, &list) != 0) return invalid_socket;
    socket_t result = invalid_socket;
    for (auto* p = list; p; p = p->ai_next) {
        auto s = ::socket(p->ai_family, p->ai_socktype, p->ai_protocol);
        if (s == invalid_socket) continue;
        if (::connect(s, p->ai_addr, static_cast<socket_len_t>(p->ai_addrlen)) == 0) { result = s; break; }
        close_socket(s);
    }
    freeaddrinfo(list);
    return result;
}

inline socket_t accept_one(socket_t server) {
    return ::accept(server, nullptr, nullptr);
}
} // namespace net

