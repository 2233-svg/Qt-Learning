# C++ 面向对象设计与 SOLID 练习

从仓库根目录运行 `.\tools\build.ps1 -Practice solid -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-solid/Debug/Debug/solid_practice.exe`。

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

场景：结账流程使用可替换的折扣策略、支付接口和收据接口。样例可直接运行，并覆盖成功、拒付和无效订单。

| 原则 | 本例位置/观察点 | 扩展练习 |
|---|---|---|
| SRP 单一职责 | CheckoutService 编排流程；折扣、支付、收据分离 | 把金额校验、订单储存和通知分别建模 |
| OCP 开闭原则 | 新增 DiscountPolicy / PaymentGateway 派生类即可扩展 | 实现固定减免、会员折扣、模拟拒付网关 |
| LSP 里氏替换 | 成功与拒付网关都遵守 charge 合同 | 为接口写前置/后置条件，验证异常行为一致 |
| ISP 接口隔离 | PaymentGateway 与 ReceiptSender 不混成大接口 | 只读查询和退款分别建独立接口 |
| DIP 依赖倒置 | CheckoutService 构造时注入抽象依赖 | 接入真实 SDK 前先用 fake 做契约测试 |

`make_gateway` 展示简单工厂，`DiscountPolicy` 是策略，记录器是可替换的测试替身。不要为了模式而模式：只有存在真实变化点时才抽象。构建：`cmake -S . -B build`、`cmake --build build --config Release`、`ctest --test-dir build -C Release --output-on-failure`。
