#include "io_process_view.hpp"

#include <QFontDatabase>
#include <QHeaderView>
#include <QLabel>
#include <QMap>
#include <QPainter>
#include <QSignalBlocker>
#include <QTreeWidget>
#include <QVariantAnimation>
#include <QVBoxLayout>

namespace {
const QColor text("#dcecff"), muted("#9db4cc"), blue("#68c9ff"), green("#78dfba"), amber("#f4c277");

QString operationLabel(const QString& operation)
{
    static const QMap<QString, QString> labels{
        {"open", QStringLiteral("打开")}, {"read", QStringLiteral("读取")},
        {"write", QStringLiteral("写入")}, {"copy", QStringLiteral("读 → 写")},
        {"seek", QStringLiteral("定位")}, {"close", QStringLiteral("关闭")},
        {"flush", QStringLiteral("刷新")}, {"rename", QStringLiteral("重命名")},
        {"map", QStringLiteral("映射")}, {"scan", QStringLiteral("枚举")},
        {"queue", QStringLiteral("队列")}, {"verify", QStringLiteral("校验")},
    };
    return labels.value(operation, QStringLiteral("观测"));
}

QString value(qint64 bytes)
{
    return bytes >= 0 ? QString::number(bytes) : QStringLiteral("—");
}

void lane(QPainter& painter, const QRectF& box, const QString& caption, const QColor& border)
{
    painter.setBrush(QColor("#233448"));
    painter.setPen(QPen(border));
    painter.drawRoundedRect(box, 5, 5);
    painter.setPen(text);
    painter.drawText(box.adjusted(5, 0, -5, 0), Qt::AlignCenter,
                     painter.fontMetrics().elidedText(caption, Qt::ElideMiddle, qMax(1, int(box.width()) - 10)));
}
}

class FileTransferView final : public QWidget {
public:
    FileTransferView()
    {
        setFixedHeight(104);
        motion_.setDuration(360);
        motion_.setStartValue(0.0);
        motion_.setEndValue(1.0);
        connect(&motion_, &QVariantAnimation::valueChanged, this, [this] { update(); });
    }

    void showFrame(const QJsonObject& frame)
    {
        motion_.stop();
        file_ = frame.value("file").toObject();
        note_ = frame.value("message").toString();
        failed_ = frame.value("failed").toBool();
        const auto operation = file_.value("operation").toString();
        if (!failed_ && file_.value("actual").toInteger(-1) != 0
            && (operation == "read" || operation == "write" || operation == "copy"))
            motion_.start();
        update();
    }

private:
    void paintEvent(QPaintEvent*) override
    {
        QPainter p(this);
        p.setRenderHint(QPainter::Antialiasing);
        p.fillRect(rect(), QColor("#192637"));
        const auto operation = file_.value("operation").toString();
        const auto path = file_.value("path").toString();
        const auto destination = file_.value("destination").toString();
        p.setPen(blue);
        p.drawText(QRect(9, 5, width() - 18, 21), Qt::AlignVCenter,
                   p.fontMetrics().elidedText(note_.isEmpty() ? QStringLiteral("文件操作路径与字节范围") : note_,
                                            Qt::ElideRight, width() - 20));
        if (file_.isEmpty()) {
            p.setPen(muted);
            p.drawText(QRect(10, 34, width() - 20, 52), Qt::AlignLeft | Qt::AlignVCenter | Qt::TextWordWrap,
                       QStringLiteral("左侧程序发出的文件操作会显示在这里。普通运行记录可在下方逐条查看。"));
            return;
        }

        const bool read = operation == "read" || operation == "map" || operation == "copy" || operation == "scan"
            || (operation == "verify" && !destination.isEmpty());
        const auto source = read || operation == "rename" ? path : QStringLiteral("练习代码");
        const auto target = !destination.isEmpty() ? destination : read ? QStringLiteral("程序缓冲区") : path;
        const auto boxWidth = (width() - 76) / 2.0;
        lane(p, {9, 31, boxWidth, 27}, source, blue);
        lane(p, {width() - boxWidth - 9, 31, boxWidth, 27}, target, green);
        const auto arrowStart = 15 + boxWidth;
        const auto arrowEnd = width() - boxWidth - 16;
        p.setPen(QPen(failed_ ? QColor("#ff9e9c") : blue, 2));
        p.drawLine(QPointF(arrowStart, 44), QPointF(arrowEnd, 44));
        p.drawLine(QPointF(arrowEnd - 7, 39), QPointF(arrowEnd, 44));
        p.drawLine(QPointF(arrowEnd - 7, 49), QPointF(arrowEnd, 44));
        if (motion_.state() == QAbstractAnimation::Running) {
            p.setPen(Qt::NoPen);
            p.setBrush(green);
            p.drawEllipse(QPointF(arrowStart + (arrowEnd - arrowStart) * motion_.currentValue().toReal(), 44), 4, 4);
        }

        const auto offset = file_.value("offset").toInteger(-1);
        const auto actual = file_.value("actual").toInteger(-1);
        const auto requested = file_.value("requested").toInteger(-1);
        const auto total = file_.value("size").toInteger(-1);
        const auto known = offset >= 0 && (actual >= 0 || requested >= 0 || total >= 0);
        if (known) {
            const auto extent = qMax(1.0, qMax(double(total), double(offset) + qMax(0.0, double(qMax(actual, requested)))));
            const auto scale = (width() - 20) / extent;
            const auto left = 10 + offset * scale;
            p.fillRect(QRectF(10, 65, width() - 20, 10), QColor("#344c64"));
            if (requested > 0)
                p.fillRect(QRectF(left, 65, requested * scale, 10), amber);
            if (actual > 0)
                p.fillRect(QRectF(left, 65, actual * scale, 10), green);
            p.setPen(QPen(blue, 2));
            p.drawLine(QPointF(qMin(left, width() - 10.0), 63), QPointF(qMin(left, width() - 10.0), 78));
        }
        const auto caption = offset >= 0 || actual >= 0 || requested >= 0
            ? QStringLiteral("偏移 %1　 请求 %2 B　实际 %3 B").arg(value(offset), value(requested), value(actual))
            : operationLabel(operation);
        p.setPen(muted);
        p.drawText(QRect(10, 79, width() - 20, 19), Qt::AlignVCenter, caption);
    }

    QJsonObject file_;
    QString note_;
    QVariantAnimation motion_;
    bool failed_ = false;
};

IoProcessView::IoProcessView(std::function<void(int)> selectEvent, QWidget* parent) : QWidget(parent)
{
    setObjectName(QStringLiteral("fileIoProcess"));
    auto* layout = new QVBoxLayout(this);
    layout->setContentsMargins(0, 0, 0, 0);
    layout->setSpacing(4);
    transfer_ = new FileTransferView;
    layout->addWidget(transfer_);
    bytes_ = new QLabel;
    bytes_->setObjectName(QStringLiteral("fileIoBytes"));
    bytes_->setTextFormat(Qt::PlainText);
    bytes_->setFont(QFontDatabase::systemFont(QFontDatabase::FixedFont));
    bytes_->setWordWrap(true);
    bytes_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    bytes_->hide();
    layout->addWidget(bytes_);
    events_ = new QTreeWidget;
    events_->setObjectName(QStringLiteral("fileIoOperations"));
    events_->setAccessibleName(QStringLiteral("文件操作记录"));
    events_->setHeaderLabels({QStringLiteral("操作"), QStringLiteral("文件或事件"), QStringLiteral("请求 / 实际"),
                              QStringLiteral("结果")});
    events_->setRootIsDecorated(false);
    events_->setUniformRowHeights(true);
    events_->setAlternatingRowColors(true);
    events_->setFixedHeight(124);
    events_->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    events_->header()->setStretchLastSection(false);
    events_->header()->setSectionResizeMode(1, QHeaderView::Stretch);
    events_->setColumnWidth(0, 78);
    events_->setColumnWidth(2, 96);
    events_->setColumnWidth(3, 60);
    layout->addWidget(events_);
    connect(events_, &QTreeWidget::currentItemChanged, this, [selectEvent](QTreeWidgetItem* item) {
        if (item)
            selectEvent(item->data(0, Qt::UserRole).toInt());
    });
    setStyleSheet(QStringLiteral(R"css(
        #fileIoOperations { background: #192637; alternate-background-color: #233448;
                            border: 1px solid #385471; }
        #fileIoOperations QHeaderView::section { background: #2b425b; color: #c4e2ff; padding: 4px; border: 0; }
        #fileIoOperations::item { padding: 3px; }
        #fileIoOperations::item:selected { background: #265b7d; color: white; }
        #fileIoBytes { color: #afe8dc; background: #20374a; padding: 3px 6px; }
    )css"));
}

void IoProcessView::clear()
{
    events_->clear();
    bytes_->hide();
    transfer_->showFrame({});
}

void IoProcessView::append(const QJsonObject& frame)
{
    const auto data = frame.value("file").toObject();
    const auto path = data.value("path").toString();
    const auto requested = data.value("requested").toInteger(-1);
    const auto actual = data.value("actual").toInteger(-1);
    const auto measured = requested >= 0 || actual >= 0;
    const auto status = frame.value("failed").toBool() ? QStringLiteral("失败")
        : actual >= 0 && requested > actual ? QStringLiteral("短读写")
        : data.isEmpty() ? QStringLiteral("—") : QStringLiteral("已记录");
    const int index = events_->topLevelItemCount();
    auto* item = new QTreeWidgetItem(events_, {QStringLiteral("%1  %2").arg(index + 1).arg(operationLabel(data.value("operation").toString())),
        path.isEmpty() ? frame.value("message").toString() : path,
        measured ? QStringLiteral("%1 / %2 B").arg(value(requested), value(actual)) : QStringLiteral("—"), status});
    item->setData(0, Qt::UserRole, index);
    item->setToolTip(1, frame.value("message").toString().toHtmlEscaped());
    item->setForeground(3, frame.value("failed").toBool() ? QColor("#ff9e9c") : status == QStringLiteral("短读写") ? amber : green);
}

void IoProcessView::showEvent(int index, const QJsonObject& frame)
{
    const QSignalBlocker guard(events_);
    if (auto* item = events_->topLevelItem(index))
        events_->setCurrentItem(item);
    transfer_->showFrame(frame);
    const auto hex = frame.value("file").toObject().value("hex").toString();
    QStringList separated;
    for (qsizetype offset = 0; offset < hex.size(); offset += 2)
        separated.append(hex.mid(offset, 2));
    bytes_->setText(QStringLiteral("HEX　") + separated.join(' '));
    bytes_->setVisible(!hex.isEmpty());
}
