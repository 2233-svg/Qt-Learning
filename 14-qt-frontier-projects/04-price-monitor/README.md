# Price Monitor

这是一个使用 Qt Widgets 和 SQLite 编写的商品价格监控 MVP。用户粘贴京东、淘宝、天猫或抖音商品链接，程序会识别平台、保存商品记录，并按设定间隔读取商品页面中的常见价格字段。

当前版本支持以下能力：

- 识别京东、淘宝、天猫和抖音链接
- 保存原始链接、标准链接、平台和商品 ID
- 使用 SQLite 保存商品和价格历史
- 为所选商品绘制价格历史折线图
- 使用 Qt Network 异步读取公开页面
- 解析 JSON-LD、`itemprop="price"`、商品价格元数据和常见价格文本
- 设置目标价格并在达到目标时显示系统通知
- 手动检查和按分钟定时检查

页面读取器只处理公开返回的页面内容。京东、淘宝和抖音的官方开放平台接口可以在后续为各自的适配器增加，接口密钥不写入源码。

平台页面结构会变化，动态渲染、SKU 价、会员价和券后价也可能无法从公开 HTML 中取得。读取不到价格时，程序会显示失败状态，不会把页面里的任意数字当成有效价格。

## 构建

需要 Qt 6.5+、CMake 3.21+ 和 ABI 匹配的 C++17 编译器。

```powershell
$env:QT_CMAKE_PREFIX = 'C:\Qt\6.11.1\msvc2022_64'
cmake -S . -B .build -DCMAKE_PREFIX_PATH="$env:QT_CMAKE_PREFIX"
cmake --build .build --config Debug
ctest --test-dir .build -C Debug --output-on-failure
```

如果使用 MinGW Kit，请把变量改成 ABI 对应的 Qt 路径，例如 `C:\Qt\6.11.1\mingw_64`，并使用匹配的 MinGW 编译器。构建出的 `.build/Debug/price_monitor.exe` 可从 Qt Kit 终端启动；普通 PowerShell 需要先将 Qt Kit 的 `bin` 目录加入 `PATH`。

应用数据保存到系统的 `AppDataLocation`，数据库文件名为 `price-monitor.sqlite3`。
