#include <QApplication>

#include "presentation/shell/main_window.h"
/**
*  argc：参数个数，包含程序自身的名称
*  argv：参数字符串数组，argv[0]通常是程序路径或名称，argv[1]起是用户传入的参数
*/
auto main(int argc, char* argv[]) -> int
{
    /**
    *  QApplication是Qt Widget程序的应用级管理对象，它主要负责：
    *   接收窗口系统事件：鼠标点击，键盘输入，窗口移动，重绘请求等
    *   运行事件循环：调用app.exec()后，程序才能持续处理这些事件，窗口才能有响应
    *   管理应用级外观：默认字体，调色板，界面风格等
    *   管理GUI服务：剪贴板，鼠标光标，屏幕信息
    *   处理命令行参数：把argc，argv传给它，Qt可以读取自己的启动选项
    *   继承关系：QCoreApplication  //用于没有图形界面的程序
    *               QGuiApplication //用于GUI程序，但是不使用Widgets
    *                 QApplication  //用于Qt Widgets桌面程序
    */
    QApplication app{argc, argv};

    MainWindow window;
    window.show();

    return app.exec();
}
