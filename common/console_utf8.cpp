#include "console_utf8.hpp"

namespace {

struct ConsoleUtf8Initializer {
    ConsoleUtf8Initializer() noexcept { console_utf8::configure(); }
};

const ConsoleUtf8Initializer consoleUtf8Initializer;

} // namespace
