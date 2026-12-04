#include "net.hpp"
#include <iostream>
int main(int argc, char** argv) {
    net::Runtime runtime; if (!runtime.ok()) return 1;
    const std::string host = argc > 1 ? argv[1] : "example.com";
    addrinfo hints{}; hints.ai_family = AF_UNSPEC; hints.ai_socktype = SOCK_STREAM;
    addrinfo* list = nullptr;
    const int rc = getaddrinfo(host.c_str(), nullptr, &hints, &list);
    if (rc != 0) { std::cerr << "DNS lookup failed for " << host << " (code " << rc << ")\n"; return 1; }
    std::cout << "Addresses for " << host << ":\n";
    for (auto* p = list; p; p = p->ai_next) {
        char text[INET6_ADDRSTRLEN]{};
        const void* address = nullptr;
        if (p->ai_family == AF_INET) address = &reinterpret_cast<sockaddr_in*>(p->ai_addr)->sin_addr;
        else if (p->ai_family == AF_INET6) address = &reinterpret_cast<sockaddr_in6*>(p->ai_addr)->sin6_addr;
        if (address && inet_ntop(p->ai_family, address, text, sizeof(text))) std::cout << "  " << text << '\n';
    }
    freeaddrinfo(list);
}
