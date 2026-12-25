#include <cstdlib>
#include <crtdbg.h>

namespace {
struct ReportErrorsToWorkbench {
    ReportErrorsToWorkbench()
    {
        // 将调试断言写入运行日志，避免弹窗卡住工作台。
        _set_abort_behavior(0, _WRITE_ABORT_MSG | _CALL_REPORTFAULT);
#ifdef _DEBUG
        _CrtSetReportMode(_CRT_ASSERT, _CRTDBG_MODE_FILE);
        _CrtSetReportFile(_CRT_ASSERT, _CRTDBG_FILE_STDERR);
#endif
    }
};

const ReportErrorsToWorkbench reportErrorsToWorkbench;
}
