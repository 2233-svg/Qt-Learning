#include "project_qt.hpp"
#include "project-session.hpp"

#include <QApplication>
#include <QFile>
#include <QHBoxLayout>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QPushButton>
#include <QSplitter>
#include <QTemporaryDir>
#include <QTimer>
#include <QTreeWidget>
#include <QVBoxLayout>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QWidget window;
    window.setWindowTitle("Qt Learning Studio · 本地会话实作");
    window.resize(880, 435);
    auto* outer = new QVBoxLayout(&window);
    auto* panes = new QSplitter(Qt::Horizontal, &window);
    outer->addWidget(panes);
    auto* navigation = new QListWidget;
    navigation->setObjectName("navigation");
    navigation->addItems({"学习首页", "当前会话"});
    navigation->setCurrentRow(1);
    panes->addWidget(navigation);
    auto* center = new QWidget;
    auto* layout = new QVBoxLayout(center);
    panes->addWidget(center);
    auto* documents = new QTreeWidget;
    documents->setObjectName("courseMaterials");
    documents->setHeaderLabels({"资料目录"});
    auto* chapter = new QTreeWidgetItem(documents, {"Qt Learning Studio"});
    for (const auto& entry : {"02 三栏布局", "03 发送交互", "05 会话状态", "06 保存与恢复"})
        new QTreeWidgetItem(chapter, {entry});
    documents->expandAll();
    panes->addWidget(documents);
    panes->setSizes({125, 535, 180});
    auto* history = new QListWidget;
    history->setObjectName("conversation");
    layout->addWidget(history);
    auto* state = new QLabel("等待输入");
    layout->addWidget(state);
    auto* composer = new QHBoxLayout;
    auto* input = new QLineEdit;
    input->setObjectName("composer");
    auto* send = new QPushButton("发送");
    send->setObjectName("send");
    auto* cancel = new QPushButton("取消");
    composer->addWidget(input, 1);
    composer->addWidget(send);
    composer->addWidget(cancel);
    layout->addLayout(composer);

    StudioSession session;
    const auto refresh = [&] {
        history->clear();
        history->addItems(session.messages);
        send->setEnabled(!session.pending && !input->text().trimmed().isEmpty());
        cancel->setEnabled(session.pending);
    };
    QObject::connect(input, &QLineEdit::textChanged, &window, refresh);
    QObject::connect(cancel, &QPushButton::clicked, &window, [&] {
        session.cancel();
        state->setText("请求取消");
        refresh();
    });
    bool replyReturned = false;
    QObject::connect(send, &QPushButton::clicked, &window, [&] {
        if (!session.send(input->text()))
            return;
        input->clear();
        state->setText("等待本地回复");
        const int request = session.generation;
        QTimer::singleShot(40, &window, [&, request] {
            session.finish(request);
            replyReturned = true;
            if (request == session.generation)
                state->setText("回复完成");
            refresh();
        });
        refresh();
    });

    refresh();
    const bool blankDisabled = !send->isEnabled();
    input->setText("布局为什么会重排？");
    send->click();
    const bool pending = session.pending && !send->isEnabled();
    lesson::widget("已发送：输入进入会话，等待异步结果", window);

    if (app.arguments().contains("--cancel"))
        cancel->click();
    const bool reply = lesson::waitUntil([&] { return replyReturned; });

    if (app.arguments().contains("--cancel")) {
        lesson::projectCheck("cancel", reply && !session.pending && history->count() == 1,
            "较旧请求的迟到回复不会追加到取消后的会话",
            {{"消息数", lesson::number(history->count())}, {"实际收到回调", lesson::yes(reply)}});
        lesson::widget("取消后：只保留用户消息，迟到结果已丢弃", window);
    } else if (app.arguments().contains("--save")) {
        QTemporaryDir temp;
        StudioSession restored;
        const auto path = temp.filePath("conversation.json");
        const bool roundTrip = temp.isValid() && session.save(path) && restored.load(path);
        QFile bad(temp.filePath("bad.json"));
        if (!bad.open(QIODevice::WriteOnly))
            return 1;
        bad.write(R"json({"version":9,"messages":[]})json");
        bad.close();
        const bool rejected = !restored.load(bad.fileName());
        refresh();
        lesson::projectCheck("save", roundTrip && rejected && restored.messages == session.messages && restored.messages.size() == 2,
            "保存并重新加载会话，坏版本不会替换已加载状态",
            {{"恢复消息", lesson::number(restored.messages.size())}, {"坏版本被拒绝", lesson::yes(rejected)}});
        history->clear();
        history->addItems(restored.messages);
        state->setText("会话已从临时文件恢复");
        lesson::widget("回读界面：消息来自重新解析的会话文件", window);
    } else {
        lesson::projectCheck("send", reply && blankDisabled && pending && !session.pending && history->count() == 2,
            "按钮状态随输入和请求变化，回复真正进入会话",
            {{"可见消息", lesson::number(history->count())}, {"空白输入禁用", lesson::yes(blankDisabled)}});
        lesson::widget("完成画面：用户消息和本地助手回复同时可见", window);
    }
}
