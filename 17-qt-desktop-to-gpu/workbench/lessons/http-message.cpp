// 学习目标：调用原 HTTP 解析器，区分 incomplete 和 ready。
// 动手实验：给正文增加一个字符，并同步修改 Content-Length。
// 运行前预测：收到头部后，正文没到齐可以执行请求吗？
// 验收：头部单独解析为 incomplete；补齐正文后 ready。

#include "lesson_trace.hpp"

#include "http_server.hpp"
int main(){
    const QByteArray head="POST /tasks HTTP/1.1\r\nHost: localhost\r\nContent-Length: 2\r\n\r\n";
    Request request;
    const auto before=parse_request(head,request),after=parse_request(head+"{}",request);
    lesson::step("原解析器状态",{{"仅头时 incomplete",lesson::yes(before==ParseState::incomplete)},
        {"补齐时 ready",lesson::yes(after==ParseState::ready)},{"正文",request.body.toStdString()}});
}
