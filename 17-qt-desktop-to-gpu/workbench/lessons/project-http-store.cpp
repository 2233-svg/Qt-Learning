#include "project_qt.hpp"
#include "http_server.hpp"

#include <QApplication>
#include <QJsonDocument>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QTemporaryDir>
#include <QTableWidget>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QTemporaryDir sandbox;
    if (!sandbox.isValid())
        return 1;
    TaskStore store(sandbox.filePath("tasks.sqlite"));
    LocalBackend backend(store);
    if (!backend.listen())
        return 1;
    QNetworkAccessManager client;
    QNetworkRequest request(QUrl("http://127.0.0.1:" + QString::number(backend.port()) + "/api/tasks"));
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
    request.setRawHeader("Idempotency-Key", "project-task-1");
    const QByteArray input = R"json({"title":"verify queue"})json";
    auto* first = client.post(request, input);
    const bool created = lesson::waitUntil([&] { return first->isFinished(); });
    const int firstStatus = first->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
    const auto firstId = QJsonDocument::fromJson(first->readAll()).object().value("id").toString();
    lesson::projectCheck("request", created && firstStatus == 201 && !firstId.isEmpty(),
        "真实 localhost POST 落库并返回任务 ID",
        {{"HTTP", lesson::number(firstStatus)}, {"ID", firstId.toStdString()}});

    auto* second = client.post(request, input);
    const bool retried = lesson::waitUntil([&] { return second->isFinished(); });
    const auto secondId = QJsonDocument::fromJson(second->readAll()).object().value("id").toString();
    const auto tasks = store.list();
    lesson::projectCheck("retry", retried && !firstId.isEmpty() && secondId == firstId && tasks.size() == 1,
        "同一幂等键重试后数据库仍只有一条任务",
        {{"SQLite 行数", lesson::number(tasks.size())}, {"第二次 ID", secondId.toStdString()}});
    QTableWidget view(int(tasks.size()), 3);
    view.setWindowTitle("真实 HTTP 请求写入的 SQLite 任务");
    view.setHorizontalHeaderLabels({"任务 ID", "标题", "幂等键"});
    view.setColumnWidth(1, 180);
    view.setColumnWidth(2, 200);
    view.resize(650, 220);
    int row = 0;
    for (const auto& task : tasks) {
        view.setItem(row, 0, new QTableWidgetItem(QString::number(task.id)));
        view.setItem(row, 1, new QTableWidgetItem(task.title));
        view.setItem(row++, 2, new QTableWidgetItem(task.key));
    }
    lesson::widget("真实数据库行：重试后仍只保留一条任务", view);
}
