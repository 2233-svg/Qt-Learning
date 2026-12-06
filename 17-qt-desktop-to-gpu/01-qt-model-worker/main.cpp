#include "course.hpp"
#include "task_model.hpp"
#include "worker.hpp"
#include <QAbstractItemModelTester>
#include <QApplication>
#include <QEventLoop>
#include <QHeaderView>
#include <QLabel>
#include <QLineEdit>
#include <QMainWindow>
#include <QProgressBar>
#include <QPushButton>
#include <QSortFilterProxyModel>
#include <QStatusBar>
#include <QTableView>
#include <QTimer>
#include <QVBoxLayout>

int self_test()
{
    return course::run("[01] Qt Model/View 与工作对象检查", [] {
        TaskModel model;
        QAbstractItemModelTester tester(&model, QAbstractItemModelTester::FailureReportingMode::Fatal);
        course::require(!model.append(" ") && model.append(QStringLiteral("第一项")), "标题验证失败");
        course::require(model.setData(model.index(0, 0), QStringLiteral("编辑后的任务"), Qt::EditRole), "编辑失败");
        QSortFilterProxyModel proxy; proxy.setSourceModel(&model); proxy.setFilterFixedString(QStringLiteral("编辑"));
        course::expect(proxy.rowCount(), 1, "过滤后的行数");
        course::require(!model.removeRows(0, 2) && model.removeRows(0, 1), "删除边界失败");
        auto check_worker = [](bool pre_cancelled) {
            ImportController worker;
            QEventLoop loop; QTimer timeout; timeout.setSingleShot(true);
            bool timed_out = false, cancelled = false; int received = 0;
            QObject::connect(&worker, &ImportController::item, &loop, [&](const QString&) { ++received; });
            QObject::connect(&worker, &ImportController::completed, &loop, [&](bool value) { cancelled = value; });
            QObject::connect(&worker, &ImportController::busyChanged, &loop, [&](bool busy) { if (!busy) loop.quit(); });
            QObject::connect(&timeout, &QTimer::timeout, &loop, [&] { timed_out = true; worker.cancel(); loop.quit(); });
            course::require(worker.start({"A", "B", "C"}, std::make_shared<std::atomic_bool>(pre_cancelled)), "启动失败");
            timeout.start(3000); loop.exec();
            course::require(!timed_out && cancelled == pre_cancelled, "worker 取消/收尾检查失败");
            course::expect(received, pre_cancelled ? 0 : 3, "工作线程投递数量");
        };
        check_worker(false); check_worker(true);
    });
}
int main(int argc, char** argv)
{
    console_utf8::configure(); QApplication app(argc, argv);
    const auto args = app.arguments();
    if (args.contains("--self-test")) return self_test();
    QMainWindow window; window.setWindowTitle(QStringLiteral("01 · Qt 任务工作台")); window.resize(980, 620);
    auto* central = new QWidget(&window); auto* layout = new QVBoxLayout(central);
    auto* heading = new QLabel(QStringLiteral("任务工作台 · Model/View + 后台取消"));
    heading->setStyleSheet("font-size:24px; font-weight:600; margin:12px;"); layout->addWidget(heading);
    auto* hint = new QLabel(QStringLiteral("编辑、过滤、添加任务；后台生成不会阻塞界面，窗口关闭时等待安全收尾。"));
    layout->addWidget(hint);
    auto* model = new TaskModel(&window); auto* proxy = new QSortFilterProxyModel(&window);
    proxy->setSourceModel(model); proxy->setFilterCaseSensitivity(Qt::CaseInsensitive);
    auto* search = new QLineEdit; search->setPlaceholderText(QStringLiteral("按标题过滤")); layout->addWidget(search);
    QObject::connect(search, &QLineEdit::textChanged, proxy, &QSortFilterProxyModel::setFilterFixedString);
    auto* table = new QTableView; table->setModel(proxy); table->horizontalHeader()->setSectionResizeMode(QHeaderView::Stretch);
    layout->addWidget(table, 1);
    auto* input = new QLineEdit; input->setPlaceholderText(QStringLiteral("新任务标题，1–128 个字符")); layout->addWidget(input);
    auto* buttons = new QHBoxLayout; auto* add = new QPushButton(QStringLiteral("添加任务"));
    auto* start = new QPushButton(QStringLiteral("后台生成 12 项")); auto* cancel = new QPushButton(QStringLiteral("取消"));
    buttons->addWidget(add); buttons->addWidget(start); buttons->addWidget(cancel); layout->addLayout(buttons);
    auto* progress = new QProgressBar; progress->setRange(0, 12); layout->addWidget(progress);
    auto* worker = new ImportController(&window);
    QObject::connect(add, &QPushButton::clicked, &window, [&] {
        if (model->append(input->text())) input->clear();
        else window.statusBar()->showMessage(QStringLiteral("标题为空、过长或任务达到上限"));
    });
    QObject::connect(start, &QPushButton::clicked, &window, [&] {
        QStringList titles; for (int i = 1; i <= 12; ++i) titles << QStringLiteral("后台任务 %1").arg(i);
        progress->setValue(0); worker->start(titles);
    });
    QObject::connect(cancel, &QPushButton::clicked, worker, &ImportController::cancel);
    QObject::connect(worker, &ImportController::item, &window, [model](const QString& title) { model->append(title); });
    QObject::connect(worker, &ImportController::progress, progress, &QProgressBar::setValue);
    QObject::connect(worker, &ImportController::busyChanged, &window, [=](bool busy) { start->setEnabled(!busy); cancel->setEnabled(busy); });
    QObject::connect(worker, &ImportController::completed, &window, [&](bool stopped) {
        window.statusBar()->showMessage(stopped ? QStringLiteral("已取消，已完成项目保留") : QStringLiteral("后台任务完成"));
    });
    cancel->setEnabled(false);
    model->append(QStringLiteral("理解数据模型与视图分离")); model->append(QStringLiteral("检查 QObject 生命周期"));
    model->append(QStringLiteral("下一课：把任务存进 SQLite"));
    window.setCentralWidget(central); window.statusBar()->showMessage(QStringLiteral("就绪 · 所有生成操作仅在内存中"));
    window.setStyleSheet("QWidget{font-size:14px;} QLineEdit,QTableView{padding:8px;} QPushButton{padding:9px 18px;}");
    window.show();
    const auto snapshot = args.indexOf("--snapshot");
    if (snapshot >= 0 && snapshot + 1 < args.size()) QTimer::singleShot(250, &window, [&] {
        app.exit(window.grab().save(args[snapshot + 1]) ? 0 : 1);
    });
    return app.exec();
}
