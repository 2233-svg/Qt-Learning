#include "work_support.hpp"
#include <deque>
#include <sstream>
#include <string>

std::string json_quote(const std::string& input)
{
    static constexpr char hex[] = "0123456789abcdef";
    std::string result = "\"";
    for (const unsigned char ch : input) {
        switch (ch) {
        case '"': result += "\\\""; break;
        case '\\': result += "\\\\"; break;
        case '\n': result += "\\n"; break;
        case '\r': result += "\\r"; break;
        case '\t': result += "\\t"; break;
        default:
            if (ch < 0x20) {
                result += "\\u00";
                result += hex[ch >> 4]; result += hex[ch & 0x0F];
            } else result += static_cast<char>(ch);
        }
    }
    return result + '"';
}

struct Request { std::string id; std::string api_token; std::string private_body; };
class RingLog {
    std::deque<std::string> records_;
    std::size_t capacity_;
public:
    unsigned dropped = 0;
    explicit RingLog(std::size_t capacity) : capacity_(capacity)
    { work::require(capacity > 0, "日志容量必须大于零"); }
    void write(const Request& request, const std::string& event, const std::string& error_code, unsigned elapsed_ms)
    {
        work::require(request.id.size() <= 64 && event.size() <= 64 && error_code.size() <= 32,
                      "结构化字段超过本例上限");
        // 只写允许的字段，没有把整个 Request 序列化，也不接受任意敏感错误文本。
        std::ostringstream line;
        line << "{\"request_id\":" << json_quote(request.id)
             << ",\"event\":" << json_quote(event) << ",\"error_code\":" << json_quote(error_code)
             << ",\"elapsed_ms\":" << elapsed_ms << '}';
        if (records_.size() == capacity_) { records_.pop_front(); ++dropped; }
        records_.push_back(line.str());
    }
    const std::deque<std::string>& records() const { return records_; }
};
int main()
{
    return work::run("[03] 结构化日志：关联 ID、字段白名单和有界缓冲", [] {
        const Request request{"req-007", "DEMO_TOKEN_DO_NOT_LOG", "DEMO_PRIVATE_REQUEST_BODY"};
        RingLog log(3);
        log.write(request, "job.received", "", 0);
        log.write(request, "job.started", "", 1);
        log.write(request, "job.retry", "E_TIMEOUT", 3);
        log.write(request, "job.completed", "", 7);
        work::expect(log.records().size(), std::size_t{3}, "保留的日志条数");
        work::expect(log.dropped, 1u, "超限后淘汰的旧日志数");
        for (const auto& line : log.records()) {
            std::cout << line << '\n';
            work::require(line.find(request.api_token) == std::string::npos, "不应输出令牌");
            work::require(line.find(request.private_body) == std::string::npos, "不应输出私密正文");
            work::require(line.find("req-007") != std::string::npos, "关联 ID 丢失");
        }
        const auto quoted = json_quote("quote\"\n\\\t");
        std::cout << "转义测试=" << quoted << '\n';
        work::require(quoted == "\"quote\\\"\\n\\\\\\t\"", "日志字符串未正确转义");
        work::require(quoted.find('\n') == std::string::npos, "一条记录不应被注入真实换行");
        std::cout << "本例缓冲位于内存；落盘轮转、并发和保留天数是后续练习。\n";
    });
}
