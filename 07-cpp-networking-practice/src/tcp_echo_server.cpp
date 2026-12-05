#include "net.hpp"
#include <iostream>
int main(int argc, char** argv) {
    net::Runtime runtime;
    if (!runtime.ok()) { std::cerr << "Winsock startup failed\n"; return 1; }
    const std::string port = argc > 1 ? argv[1] : "9000";
    auto server = net::listen_tcp(port);
    if (server == net::invalid_socket) { std::cerr << "listen failed: " << net::last_error() << '\n'; return 1; }
    std::cout << "TCP echo server listening on port " << port << " (Ctrl+C to stop)\n";
    for (;;) {
        auto client = net::accept_one(server);
        if (client == net::invalid_socket) { std::cerr << "accept failed: " << net::last_error() << '\n'; continue; }
        char buffer[4096];
        int n;
        while ((n = ::recv(client, buffer, sizeof(buffer), 0)) > 0) {
            if (!net::send_all(client, buffer, static_cast<std::size_t>(n))) break;
        }
        net::close_socket(client);
    }
}
