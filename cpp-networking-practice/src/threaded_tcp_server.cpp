#include "net.hpp"
#include <iostream>
#include <thread>

void serve_client(net::socket_t client) {
    char buffer[4096];
    for (;;) {
        int n = ::recv(client, buffer, sizeof(buffer), 0);
        if (n <= 0) break;
        if (!net::send_all(client, buffer, static_cast<std::size_t>(n))) break;
    }
    net::close_socket(client);
}
int main(int argc, char** argv) {
    net::Runtime runtime; if (!runtime.ok()) return 1;
    const std::string port = argc > 1 ? argv[1] : "9003";
    auto server = net::listen_tcp(port);
    if (server == net::invalid_socket) { std::cerr << "listen failed: " << net::last_error() << '\n'; return 1; }
    std::cout << "Thread-per-client echo server on " << port << " (Ctrl+C to stop)\n";
    for (;;) {
        auto client = net::accept_one(server);
        if (client == net::invalid_socket) { std::cerr << "accept failed\n"; continue; }
        // Teaching baseline: simple, but unbounded threads are not production-safe.
        std::thread(serve_client, client).detach();
    }
}
