export module practice.math;
// 只有 export 的名称可供导入者使用。
export int add(int a, int b) { return a + b; }
int multiply(int a, int b) { return a * b; }
export int square(int value) { return multiply(value, value); }
