#pragma once

// jthread 可以发出停止请求，并在线程对象析构时等待工作结束。
#include <chrono>
#include <iostream>
#include <thread>

namespace article {
inline int run()
{
    {
        std::jthread worker([](std::stop_token token) {
            while (!token.stop_requested()) {
                std::this_thread::sleep_for(std::chrono::milliseconds(10));
            }
            std::cout << "Worker: stopped\n";
        });
        worker.request_stop(); // 协作停止，工作函数必须主动检查 token。
    } // 自动 join，所以最后一行总在工作线程退出之后输出。
    std::cout << "Caller: joined\n";
    return 0;
}
}
