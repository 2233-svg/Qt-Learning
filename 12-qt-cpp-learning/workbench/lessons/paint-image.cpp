// 学习目标：在真实 QImage 上使用 QPainter，保存可核对的像素。
// 动手实验：把颜色从 red 改成 blue，检查像素值和 paint.png。
// 运行前预测：绘制之外的像素会一起变色吗？
// 验收：中心像素为 #ff0000，角落仍为白色。

#include "lesson_trace.hpp"

#include <QImage>
#include <QPainter>
int main(){
    QImage image(80,60,QImage::Format_ARGB32);image.fill(Qt::white);
    {QPainter painter(&image);painter.fillRect(20,10,40,40,Qt::red);}
    if(!image.save("paint.png"))return 1;
    lesson::step("检查实际像素",{{"中心",image.pixelColor(40,30).name().toStdString()},
        {"角落",image.pixelColor(0,0).name().toStdString()}});
}
