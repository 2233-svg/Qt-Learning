#include <QApplication>
#include <QLabel>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QPushButton>
#include <QVBoxLayout>
#include <QWidget>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QWidget window;
    window.setWindowTitle(QStringLiteral("Qt Network：异步 HTTP"));
    auto *layout = new QVBoxLayout(&window);
    auto *result = new QLabel(QStringLiteral("点击按钮请求 Qt 官方首页"));
    auto *button = new QPushButton(QStringLiteral("发送 GET 请求"));
    auto *manager = new QNetworkAccessManager(&window);
    layout->addWidget(result);
    layout->addWidget(button);

    QObject::connect(button, &QPushButton::clicked, &window, [manager, result, button] {
        button->setEnabled(false);
        result->setText(QStringLiteral("请求中…"));
        QNetworkRequest request(QUrl(QStringLiteral("https://www.qt.io/")));
        QNetworkReply *reply = manager->get(request);
        QObject::connect(reply, &QNetworkReply::finished, result, [reply, result, button] {
            const auto error = reply->error();
            const QByteArray body = reply->readAll();
            result->setText(error == QNetworkReply::NoError
                                ? QStringLiteral("HTTP 请求完成，响应体 %1 字节。\n下一步：检查状态码并解析 JSON。")
                                      .arg(body.size())
                                : QStringLiteral("网络错误：%1").arg(reply->errorString()));
            reply->deleteLater();
            button->setEnabled(true);
        });
    });
    window.resize(440, 150);
    window.show();
    return app.exec();
}
