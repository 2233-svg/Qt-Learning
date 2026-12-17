#include "mainwindow.h"

#include "price_fetcher.h"
#include "sqlite_store.h"
#include "url_parser.h"

#include <QApplication>
#include <QDateTime>
#include <QDoubleSpinBox>
#include <QHeaderView>
#include <QLabel>
#include <QLineEdit>
#include <QMessageBox>
#include <QPushButton>
#include <QPainter>
#include <QPainterPath>
#include <QPen>
#include <QPaintEvent>
#include <QSpinBox>
#include <QStatusBar>
#include <QStyle>
#include <QSystemTrayIcon>
#include <QTableView>
#include <QTimer>
#include <QToolButton>
#include <QVBoxLayout>

namespace price_monitor
{

ProductTableModel::ProductTableModel(QObject* parent) : QAbstractTableModel(parent) {}

int ProductTableModel::rowCount(const QModelIndex& parent) const
{
    return parent.isValid() ? 0 : m_products.size();
}

int ProductTableModel::columnCount(const QModelIndex& parent) const
{
    return parent.isValid() ? 0 : 6;
}

QVariant ProductTableModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_products.size())
        return {};

    const ProductRecord& product = m_products.at(index.row());
    if (role == Qt::UserRole)
        return product.id;
    if (role == Qt::ForegroundRole && product.targetPrice > 0.0 &&
        product.currentPrice >= 0.0 && product.currentPrice <= product.targetPrice)
        return QColor(QStringLiteral("#b6f0c3"));
    if (role != Qt::DisplayRole)
        return {};

    switch (index.column())
    {
    case 0:
        return platformName(product.platform);
    case 1:
        return product.title.isEmpty() ? product.canonicalUrl : product.title;
    case 2:
        return product.currentPrice >= 0.0 ? QStringLiteral("¥%1").arg(product.currentPrice, 0, 'f', 2)
                                           : QStringLiteral("未读取");
    case 3:
        return product.targetPrice > 0.0 ? QStringLiteral("¥%1").arg(product.targetPrice, 0, 'f', 2)
                                         : QStringLiteral("未设置");
    case 4:
        return product.checkedAt.isValid() ? product.checkedAt.toString(QStringLiteral("MM-dd HH:mm"))
                                           : QStringLiteral("未检查");
    case 5:
        if (!product.lastError.isEmpty())
            return QStringLiteral("读取失败");
        return product.currentPrice >= 0.0 ? QStringLiteral("已读取") : QStringLiteral("等待检查");
    default:
        return {};
    }
}

QVariant ProductTableModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (orientation != Qt::Horizontal || role != Qt::DisplayRole)
        return {};
    static const QStringList headers = {QStringLiteral("平台"), QStringLiteral("商品"),
                                        QStringLiteral("当前价"), QStringLiteral("目标价"),
                                        QStringLiteral("最近检查"), QStringLiteral("状态")};
    return section >= 0 && section < headers.size() ? headers.at(section) : QVariant{};
}

auto ProductTableModel::setProducts(QVector<ProductRecord> products) -> void
{
    beginResetModel();
    m_products = std::move(products);
    endResetModel();
}

auto ProductTableModel::append(ProductRecord product) -> void
{
    const int row = m_products.size();
    beginInsertRows({}, row, row);
    m_products.append(std::move(product));
    endInsertRows();
}

auto ProductTableModel::update(ProductRecord product) -> void
{
    for (int row = 0; row < m_products.size(); ++row)
    {
        if (m_products.at(row).id == product.id)
        {
            m_products[row] = std::move(product);
            emit dataChanged(index(row, 0), index(row, columnCount() - 1));
            return;
        }
    }
}

auto ProductTableModel::remove(int row) -> ProductRecord
{
    const ProductRecord product = m_products.at(row);
    beginRemoveRows({}, row, row);
    m_products.removeAt(row);
    endRemoveRows();
    return product;
}

auto ProductTableModel::at(int row) const -> ProductRecord
{
    return m_products.at(row);
}

PriceHistoryWidget::PriceHistoryWidget(QWidget* parent) : QWidget(parent)
{
    setMinimumHeight(180);
    setSizePolicy(QSizePolicy::Expanding, QSizePolicy::Preferred);
}

auto PriceHistoryWidget::setHistory(QVector<PricePoint> points) -> void
{
    m_points = std::move(points);
    update();
}

auto PriceHistoryWidget::paintEvent(QPaintEvent*) -> void
{
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.fillRect(rect(), QColor(QStringLiteral("#151f2d")));
    const QRectF area = QRectF(rect()).adjusted(52.0, 16.0, -18.0, -34.0);

    painter.setPen(QPen(QColor(QStringLiteral("#2b3b4f")), 1.0));
    for (int line = 0; line <= 4; ++line)
    {
        const qreal y = area.top() + area.height() * line / 4.0;
        painter.drawLine(QPointF(area.left(), y), QPointF(area.right(), y));
    }

    if (m_points.isEmpty())
    {
        painter.setPen(QColor(QStringLiteral("#9baabd")));
        painter.drawText(area, Qt::AlignCenter, QStringLiteral("选择商品后显示价格历史"));
        return;
    }

    double low = m_points.first().price;
    double high = low;
    for (const PricePoint& point : m_points)
    {
        low = qMin(low, point.price);
        high = qMax(high, point.price);
    }
    if (qFuzzyCompare(low, high))
    {
        low = qMax(0.0, low - 1.0);
        high += 1.0;
    }

    for (int line = 0; line <= 4; ++line)
    {
        const double value = high - (high - low) * line / 4.0;
        const qreal y = area.top() + area.height() * line / 4.0;
        painter.setPen(QColor(QStringLiteral("#a8b5c5")));
        painter.drawText(QRectF(4.0, y - 8.0, 43.0, 16.0), Qt::AlignRight | Qt::AlignVCenter,
                         QString::number(value, 'f', 2));
    }

    QPainterPath path;
    for (int i = 0; i < m_points.size(); ++i)
    {
        const qreal x = area.left() + area.width() * i / qMax(1, m_points.size() - 1);
        const qreal y = area.bottom() - area.height() * (m_points.at(i).price - low) / (high - low);
        if (i == 0)
            path.moveTo(x, y);
        else
            path.lineTo(x, y);
    }
    painter.setPen(QPen(QColor(QStringLiteral("#78d6c3")), 2.2));
    painter.drawPath(path);
    painter.setPen(Qt::NoPen);
    painter.setBrush(QColor(QStringLiteral("#78d6c3")));
    for (int i = 0; i < m_points.size(); ++i)
    {
        const qreal x = area.left() + area.width() * i / qMax(1, m_points.size() - 1);
        const qreal y = area.bottom() - area.height() * (m_points.at(i).price - low) / (high - low);
        painter.drawEllipse(QPointF(x, y), 3.0, 3.0);
    }
    painter.setPen(QColor(QStringLiteral("#a8b5c5")));
    painter.drawText(QRectF(area.left(), area.bottom() + 7.0, area.width(), 18.0),
                     Qt::AlignLeft | Qt::AlignVCenter,
                     m_points.first().checkedAt.toString(QStringLiteral("MM-dd HH:mm")));
    painter.drawText(QRectF(area.left(), area.bottom() + 7.0, area.width(), 18.0),
                     Qt::AlignRight | Qt::AlignVCenter,
                     m_points.last().checkedAt.toString(QStringLiteral("MM-dd HH:mm")));
}

MainWindow::MainWindow(SqliteStore* store, QWidget* parent)
    : QMainWindow(parent), m_store(store), m_fetcher(new PriceFetcher(this)),
      m_model(new ProductTableModel(this)), m_timer(new QTimer(this)),
      m_tray(new QSystemTrayIcon(this))
{
    setWindowTitle(QStringLiteral("商品价格监控"));
    resize(1120, 680);
    setStyleSheet(QStringLiteral(
        "QMainWindow { background:#101722; color:#e7edf6; }"
        "QWidget { color:#e7edf6; font-family:'Microsoft YaHei UI'; }"
        "QLineEdit, QDoubleSpinBox, QSpinBox { background:#182231; border:1px solid #35465f; "
        "border-radius:6px; padding:7px; }"
        "QPushButton { background:#234461; border:1px solid #3a668e; border-radius:6px; padding:8px 14px; }"
        "QPushButton:hover { background:#2d587b; }"
        "QTableView { background:#151f2d; alternate-background-color:#1a2737; "
        "gridline-color:#2a3a4d; selection-background-color:#2c5a7c; }"
        "QHeaderView::section { background:#1f3043; padding:7px; border:0; }"));

    auto* root = new QWidget(this);
    auto* layout = new QVBoxLayout(root);
    auto* title = new QLabel(QStringLiteral("商品价格监控"), root);
    title->setStyleSheet(QStringLiteral("font-size:24px; font-weight:700; color:#8ed8ca;"));
    auto* subtitle = new QLabel(
        QStringLiteral("粘贴京东、淘宝、天猫或抖音链接，记录公开页面价格变化"), root);
    subtitle->setStyleSheet(QStringLiteral("color:#99a9bc; padding-bottom:8px;"));
    layout->addWidget(title);
    layout->addWidget(subtitle);

    auto* addLayout = new QHBoxLayout;
    m_urlEdit = new QLineEdit(root);
    m_urlEdit->setPlaceholderText(QStringLiteral("粘贴商品链接，例如 https://item.jd.com/100012345678.html"));
    auto* addButton = new QPushButton(QStringLiteral("添加商品"), root);
    m_targetPrice = new QDoubleSpinBox(root);
    m_targetPrice->setRange(0.0, 100000000.0);
    m_targetPrice->setDecimals(2);
    m_targetPrice->setSpecialValueText(QStringLiteral("不设目标价"));
    m_targetPrice->setPrefix(QStringLiteral("目标 ¥"));
    m_targetPrice->setToolTip(QStringLiteral("价格低于或等于该值时通知，0 表示不设目标价"));
    addLayout->addWidget(m_urlEdit, 1);
    addLayout->addWidget(m_targetPrice);
    addLayout->addWidget(addButton);
    layout->addLayout(addLayout);

    auto* controls = new QHBoxLayout;
    auto* checkButton = new QPushButton(QStringLiteral("立即检查选中商品"), root);
    auto* deleteButton = new QPushButton(QStringLiteral("删除选中商品"), root);
    m_interval = new QSpinBox(root);
    m_interval->setRange(5, 1440);
    m_interval->setValue(30);
    m_interval->setSuffix(QStringLiteral(" 分钟"));
    m_monitorButton = new QPushButton(QStringLiteral("开始定时监控"), root);
    controls->addWidget(checkButton);
    controls->addWidget(deleteButton);
    controls->addStretch();
    controls->addWidget(new QLabel(QStringLiteral("检查间隔"), root));
    controls->addWidget(m_interval);
    controls->addWidget(m_monitorButton);
    layout->addLayout(controls);

    m_table = new QTableView(root);
    m_table->setModel(m_model);
    m_table->setAlternatingRowColors(true);
    m_table->setSelectionBehavior(QAbstractItemView::SelectRows);
    m_table->setSelectionMode(QAbstractItemView::SingleSelection);
    m_table->horizontalHeader()->setSectionResizeMode(0, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
    m_table->horizontalHeader()->setSectionResizeMode(2, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(3, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(4, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(5, QHeaderView::ResizeToContents);
    layout->addWidget(m_table, 1);
    auto* historyTitle = new QLabel(QStringLiteral("价格历史"), root);
    historyTitle->setStyleSheet(QStringLiteral("font-size:15px; font-weight:600; padding-top:8px;"));
    layout->addWidget(historyTitle);
    m_history = new PriceHistoryWidget(root);
    layout->addWidget(m_history);
    setCentralWidget(root);

    m_status = new QLabel(QStringLiteral("就绪"), this);
    statusBar()->addWidget(m_status);
    m_tray->setIcon(style()->standardIcon(QStyle::SP_MessageBoxInformation));

    m_model->setProducts(m_store->loadProducts());
    connect(addButton, &QPushButton::clicked, this, [this] { addProduct(); });
    connect(m_urlEdit, &QLineEdit::returnPressed, this, [this] { addProduct(); });
    connect(checkButton, &QPushButton::clicked, this, [this] { checkSelected(); });
    connect(deleteButton, &QPushButton::clicked, this, [this] {
        const QModelIndex index = m_table->currentIndex();
        if (!index.isValid())
            return;
        const ProductRecord product = m_model->remove(index.row());
        m_store->removeProduct(product.id);
        m_status->setText(QStringLiteral("已删除商品"));
    });
    connect(m_monitorButton, &QPushButton::clicked, this, [this] {
        if (m_timer->isActive())
        {
            m_timer->stop();
            m_monitorButton->setText(QStringLiteral("开始定时监控"));
            m_status->setText(QStringLiteral("定时监控已暂停"));
        }
        else
        {
            updateTimer();
            m_timer->start();
            m_monitorButton->setText(QStringLiteral("暂停定时监控"));
            m_status->setText(QStringLiteral("定时监控运行中"));
        }
    });
    connect(m_interval, &QSpinBox::valueChanged, this, [this] {
        if (m_timer->isActive())
            updateTimer();
    });
    connect(m_timer, &QTimer::timeout, this, [this] { checkAll(); });
    connect(m_table->selectionModel(), &QItemSelectionModel::currentRowChanged, this,
            [this](const QModelIndex& current)
            {
                if (!current.isValid())
                {
                    m_history->setHistory({});
                    return;
                }
                const ProductRecord product = m_model->at(current.row());
                m_history->setHistory(m_store->loadPriceHistory(product.id));
            });
    connect(m_fetcher, &PriceFetcher::finished, this,
            [this](int productId, PriceResult result) { handlePrice(productId, std::move(result)); });
}

auto MainWindow::addProduct() -> void
{
    const UrlParseResult parsed = parseProductUrl(m_urlEdit->text());
    if (!parsed.success)
    {
        QMessageBox::warning(this, QStringLiteral("无法添加商品"), parsed.error);
        return;
    }

    ProductRecord product = parsed.product;
    product.targetPrice = m_targetPrice->value();
    try
    {
        product.id = m_store->addProduct(product);
    }
    catch (const std::exception& error)
    {
        QMessageBox::warning(this, QStringLiteral("保存失败"), QString::fromLocal8Bit(error.what()));
        return;
    }
    m_model->append(product);
    m_urlEdit->clear();
    m_status->setText(QStringLiteral("已添加 %1，正在读取价格…").arg(platformName(product.platform)));
    m_fetcher->fetch(product);
}

auto MainWindow::selectedProduct() const -> ProductRecord
{
    const QModelIndex index = m_table->currentIndex();
    return index.isValid() ? m_model->at(index.row()) : ProductRecord{};
}

auto MainWindow::checkSelected() -> void
{
    const ProductRecord product = selectedProduct();
    if (product.id <= 0)
    {
        m_status->setText(QStringLiteral("请先选择一个商品"));
        return;
    }
    m_status->setText(QStringLiteral("正在检查 %1…").arg(platformName(product.platform)));
    m_fetcher->fetch(product);
}

auto MainWindow::checkAll() -> void
{
    const QVector<ProductRecord> products = m_store->loadProducts();
    for (const ProductRecord& product : products)
    {
        if (product.enabled)
            m_fetcher->fetch(product);
    }
    m_status->setText(QStringLiteral("已开始检查 %1 个商品").arg(products.size()));
}

auto MainWindow::handlePrice(int productId, PriceResult result) -> void
{
    ProductRecord previousProduct;
    for (int row = 0; row < m_model->rowCount(); ++row)
    {
        const ProductRecord product = m_model->at(row);
        if (product.id == productId)
        {
            previousProduct = product;
            break;
        }
    }

    try
    {
        m_store->updatePrice(productId, result);
    }
    catch (const std::exception& error)
    {
        m_status->setText(QStringLiteral("保存价格失败：%1").arg(QString::fromLocal8Bit(error.what())));
        return;
    }

    const QVector<ProductRecord> products = m_store->loadProducts();
    for (const ProductRecord& product : products)
    {
        if (product.id != productId)
            continue;
        m_model->update(product);
        const QModelIndex selected = m_table->currentIndex();
        if (selected.isValid() && m_model->at(selected.row()).id == productId)
            m_history->setHistory(m_store->loadPriceHistory(productId));
        if (result.success)
        {
            m_status->setText(QStringLiteral("%1 当前价格 ¥%2")
                                  .arg(platformName(product.platform))
                                  .arg(result.price, 0, 'f', 2));
            const bool crossedTarget = previousProduct.currentPrice < 0.0 ||
                                       previousProduct.currentPrice > product.targetPrice;
            if (product.targetPrice > 0.0 && result.price <= product.targetPrice && crossedTarget)
            {
                m_tray->show();
                m_tray->showMessage(QStringLiteral("价格达到目标"),
                                    QStringLiteral("%1 已降到 ¥%2")
                                        .arg(result.title.isEmpty() ? product.canonicalUrl : result.title)
                                        .arg(result.price, 0, 'f', 2),
                                    QSystemTrayIcon::Information, 8000);
                QApplication::beep();
            }
        }
        else
        {
            m_status->setText(QStringLiteral("检查失败：%1").arg(result.error));
        }
        return;
    }
}

auto MainWindow::updateTimer() -> void
{
    m_timer->setInterval(m_interval->value() * 60 * 1000);
}

} // namespace price_monitor
