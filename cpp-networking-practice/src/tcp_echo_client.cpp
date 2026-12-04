#include "net.hpp"
#include <iostream>
int main(int argc, char** argv) {
    net::Runtime runtime;
    if (!runtime.ok()) return 1;
    const std::string host = argc > 1 ? argv[1] : "127.0.0.1";
    const std::string port = argc > 2 ? argv[2] : "9000";
    auto s = net::connect_tcp(host, port);
    if (s == net::invalid_socket) { std::cerr << "connect failed: " << net::last_error() << '\n'; return 1; }
    std::cout << "Connected. Type lines; /quit exits.\n";
    std::string line;
    while (std::getline(std::cin, line)) {
        if (line == "/quit") break;
        line += '\n';
        if (!net::send_all(s, line.data(), line.size())) { std::cerr << "send failed\n"; break; }
        std::string reply;
        char buffer[1024];
        while (reply.find('\n') == std::string::npos) {
            int n = ::recv(s, buffer, sizeof(buffer), 0);
            if (n <= 0) { std::cout << "server closed connection\n"; net::close_socket(s); return 0; }
            reply.append(buffer, static_cast<std::size_t>(n));
        }
        std::cout << "server: " << reply;
    }
    net::close_socket(s);
}
