#include "net.hpp"
#include <iostream>
#include <string>
namespace {
bool receive_frame(net::socket_t s, std::string& out) {
    std::uint32_t wire_size = 0;
    if (!net::recv_exact(s, &wire_size, sizeof(wire_size))) return false;
    const std::uint32_t size = ntohl(wire_size);
    if (size > 1024 * 1024) { std::cerr << "frame exceeds 1 MiB limit\n"; return false; }
    out.resize(size);
    return size == 0 || net::recv_exact(s, out.data(), size);
}
bool send_frame(net::socket_t s, const std::string& data) {
    const auto wire_size = htonl(static_cast<std::uint32_t>(data.size()));
    return net::send_all(s, &wire_size, sizeof(wire_size)) && net::send_all(s, data.data(), data.size());
}
}
int main(int argc, char** argv) {
    net::Runtime runtime; if (!runtime.ok()) return 1;
    const std::string port = argc > 1 ? argv[1] : "9002";
    auto server = net::listen_tcp(port);
    if (server == net::invalid_socket) { std::cerr << "listen failed: " << net::last_error() << '\n'; return 1; }
    std::cout << "Framed TCP server on " << port << " (Ctrl+C to stop)\n";
    for (;;) {
        auto client = net::accept_one(server);
        if (client == net::invalid_socket) continue;
        std::string message;
        while (receive_frame(client, message)) {
            std::cout << "received " << message.size() << " bytes\n";
            if (!send_frame(client, "server received: " + message)) break;
        }
        net::close_socket(client);
    }
}
