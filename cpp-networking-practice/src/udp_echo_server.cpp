#include "net.hpp"
#include <iostream>
int main(int argc, char** argv) {
    net::Runtime runtime;
    if (!runtime.ok()) return 1;
    const std::string port = argc > 1 ? argv[1] : "9001";
    addrinfo hints{}; hints.ai_family = AF_UNSPEC; hints.ai_socktype = SOCK_DGRAM; hints.ai_flags = AI_PASSIVE;
    addrinfo* list = nullptr;
    if (getaddrinfo(nullptr, port.c_str(), &hints, &list) != 0) { std::cerr << "getaddrinfo failed\n"; return 1; }
    net::socket_t s = net::invalid_socket;
    for (auto* p = list; p; p = p->ai_next) {
        s = ::socket(p->ai_family, p->ai_socktype, p->ai_protocol);
        if (s != net::invalid_socket && p->ai_family == AF_INET6) {
            int v6_only = 0;
#ifdef _WIN32
            setsockopt(s, IPPROTO_IPV6, IPV6_V6ONLY, reinterpret_cast<const char*>(&v6_only), sizeof(v6_only));
#else
            setsockopt(s, IPPROTO_IPV6, IPV6_V6ONLY, &v6_only, sizeof(v6_only));
#endif
        }
        if (s != net::invalid_socket && ::bind(s, p->ai_addr, static_cast<net::socket_len_t>(p->ai_addrlen)) == 0) break;
        net::close_socket(s); s = net::invalid_socket;
    }
    freeaddrinfo(list);
    if (s == net::invalid_socket) { std::cerr << "UDP bind failed\n"; return 1; }
    std::cout << "UDP echo server listening on port " << port << " (Ctrl+C to stop)\n";
    char buf[4096];
    for (;;) {
        sockaddr_storage peer{}; net::socket_len_t peer_len = sizeof(peer);
#ifdef _WIN32
        int n = recvfrom(s, buf, sizeof(buf), 0, reinterpret_cast<sockaddr*>(&peer), &peer_len);
#else
        int n = static_cast<int>(recvfrom(s, buf, sizeof(buf), 0, reinterpret_cast<sockaddr*>(&peer), &peer_len));
#endif
        if (n >= 0) sendto(s, buf, n, 0, reinterpret_cast<sockaddr*>(&peer), peer_len);
    }
}

