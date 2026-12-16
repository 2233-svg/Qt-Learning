// 声明名为 practice.math 的模块接口。其他源文件通过 import practice.math 使用它。
export module practice.math;
// 只有 export 的名称可供导入者使用。
export int add(int a, int b) { return a + b; }
// multiply 在模块内供 square 调用，导入者不能直接按名字调用它。
int multiply(int a, int b) { return a * b; }
export int square(int value) { return multiply(value, value); }
