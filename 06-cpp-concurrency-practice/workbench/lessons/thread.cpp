#include "lesson_trace.hpp"
#include <thread>

int main()
{
    int result = 0;
    const int input = 5;
    lesson::step("线程启动前", {{"result", lesson::number(result)}});
    std::thread worker([&] { result = input * input; });
    worker.join();
    lesson::step("join 完成后", {{"result", lesson::number(result)}});
}
