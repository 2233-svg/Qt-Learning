#include "lesson_trace.hpp"
#include "ranker.h"

int main()
{
    const auto tokens = vault::tokenize("Qt signals and slots");
    for (const auto& token : tokens)
        lesson::step("得到词项", {{"token", token.toStdString()}, {"总数", lesson::number(tokens.size())}});
    return tokens.isEmpty() ? 1 : 0;
}
