// 这是练习目标的模块接口。export 公开接口，main.cpp 通过模块名导入。
export module practice.math;
// 20.04：完成两个导出函数；可引入未 export 的 multiply 辅助函数。
// 临时实现可编译，但检查应失败。demo 与 exercise 是独立目标，各自编译同名模块。
export int add(int, int) { return 0; } // TODO: 3+4=7，-2+2=0
export int square(int) { return 0; } // TODO: 5*5=25，(-3)*(-3)=9
