#include "net.hpp"
#include <iostream>
#include <string>
namespace {
bool send_frame(net::socket_t s, const std::string& data) {
    const auto wire_size = htonl(static_cast<std::uint32_t>(data.size()));
    return net::send_all(s, &wire_size, sizeof(wire_size)) && net::send_all(s, data.data(), data.size());
}
bool receive_frame(net::socket_t s, std::string& out) {
    std::uint32_t wire_size = 0;
    if (!net::recv_exact(s, &wire_size, sizeof(wire_size))) return false;
    const auto size = ntohl(wire_size);
    if (size > 1024 * 1024) return false;
    out.resize(size);
    return size == 0 || net::recv_exact(s, out.data(), size);
}
}
int main(int argc, char** argv) {
    net::Runtime runtime; if (!runtime.ok()) return 1;
    const std::string host = argc > 1 ? argv[1] : "127.0.0.1";
    const std::string port = argc > 2 ? argv[2] : "9002";
    auto s = net::connect_tcp(host, port);
    if (s == net::invalid_socket) { std::cerr << "connect failed: " << net::last_error() << '\n'; return 1; }
    std::cout << "Type a message per line; /quit exits.\n";
    std::string line;
    while (std::getline(std::cin, line)) {
        if (line == "/quit") break;
        if (!send_frame(s, line)) { std::cerr << "send failed\n"; break; }
        std::string reply;
        if (!receive_frame(s, reply)) { std::cerr << "server disconnected or invalid frame\n"; break; }
        std::cout << reply << '\n';
    }
    net::close_socket(s);
}
