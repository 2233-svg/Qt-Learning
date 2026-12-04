#include "net.hpp"
#include <iostream>
int main(int argc, char** argv) {
    net::Runtime runtime;
    if (!runtime.ok()) return 1;
    const std::string host = argc > 1 ? argv[1] : "127.0.0.1";
    const std::string port = argc > 2 ? argv[2] : "9001";
    addrinfo hints{}; hints.ai_family = AF_UNSPEC; hints.ai_socktype = SOCK_DGRAM;
    addrinfo* list = nullptr;
    if (getaddrinfo(host.c_str(), port.c_str(), &hints, &list) != 0) { std::cerr << "DNS lookup failed\n"; return 1; }
    net::socket_t s = net::invalid_socket;
    for (auto* p = list; p; p = p->ai_next) {
        s = ::socket(p->ai_family, p->ai_socktype, p->ai_protocol);
        if (s != net::invalid_socket) {
            const char msg[] = "hello over UDP";
            if (sendto(s, msg, sizeof(msg) - 1, 0, p->ai_addr, static_cast<net::socket_len_t>(p->ai_addrlen)) >= 0) {
                char reply[4096]; sockaddr_storage peer{}; net::socket_len_t len = sizeof(peer);
#ifdef _WIN32
                int n = recvfrom(s, reply, sizeof(reply), 0, reinterpret_cast<sockaddr*>(&peer), &len);
#else
                int n = static_cast<int>(recvfrom(s, reply, sizeof(reply), 0, reinterpret_cast<sockaddr*>(&peer), &len));
#endif
                if (n >= 0) { std::cout << "reply: "; std::cout.write(reply, n); std::cout << '\n'; freeaddrinfo(list); net::close_socket(s); return 0; }
            }
            net::close_socket(s); s = net::invalid_socket;
        }
    }
    freeaddrinfo(list); std::cerr << "UDP request failed (server running?)\n"; return 1;
}
