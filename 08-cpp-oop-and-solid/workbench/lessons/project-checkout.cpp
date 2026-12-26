#include "checkout.hpp"
#include "lesson_trace.hpp"

int main()
{
    std::vector<std::string> events;
    auto payment = checkout::make_gateway("recording", events);
    checkout::RecordingReceipt receipt(events);
    checkout::TenPercentDiscount discount;
    checkout::CheckoutService service(*payment, receipt, discount);
    const bool paid = service.checkout({"A-1", 1000});
    for (const auto& event : events)
        lesson::step("真实依赖调用", {{"事件", event}});
    lesson::projectCheck("checkout", paid && events == std::vector<std::string>{"charge:900", "receipt:A-1"},
        "策略算价后支付，支付成功后发送收据",
        {{"支付事件", events.empty() ? "无" : events.front()}, {"调用数", lesson::number(events.size())}});

    struct DecliningPayment final : checkout::PaymentGateway {
        bool charge(int) override { return false; }
    } declined;
    events.clear();
    checkout::CheckoutService failure(declined, receipt, discount);
    const bool accepted = failure.checkout({"A-2", 1000});
    lesson::projectCheck("decline", !accepted && events.empty(), "替换支付实现后的真实副作用",
        {{"收据数", lesson::number(events.size())}});
}
