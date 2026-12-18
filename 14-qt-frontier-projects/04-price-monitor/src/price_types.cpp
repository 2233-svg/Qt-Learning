#include "price_types.h"

namespace price_monitor
{

auto platformName(Platform platform) -> QString
{
    switch (platform)
    {
    case Platform::Jd:
        return QStringLiteral("京东");
    case Platform::Taobao:
        return QStringLiteral("淘宝/天猫");
    case Platform::Douyin:
        return QStringLiteral("抖音");
    case Platform::Pinduoduo:
        return QStringLiteral("拼多多");
    case Platform::Unknown:
        return QStringLiteral("未知");
    }
    return QStringLiteral("未知");
}

} // namespace price_monitor
