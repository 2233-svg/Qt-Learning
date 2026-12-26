#include "mainwindow.h"

#include "browser_products.h"
#include "price_fetcher.h"
#include "price_forecaster.h"
#include "price_parser.h"
#include "sqlite_store.h"
#include "url_parser.h"

#include <QApplication>
#include <QAction>
#include <QComboBox>
#include <QCheckBox>
#include <QCloseEvent>
#include <QDateTime>
#include <QDialog>
#include <QDialogButtonBox>
#include <QDir>
#include <QDoubleSpinBox>
#include <QEasingCurve>
#include <QGraphicsDropShadowEffect>
#include <QFileDialog>
#include <QFontMetrics>
#include <QGuiApplication>
#include <QHBoxLayout>
#include <QHeaderView>
#include <QInputDialog>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonValue>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QMenu>
#include <QMenuBar>
#include <QMessageBox>
#include <QMouseEvent>
#include <QPainter>
#include <QPainterPath>
#include <QPaintEvent>
#include <QPen>
#include <QPropertyAnimation>
#include <QProgressBar>
#include <QPointer>
#include <QPushButton>
#include <QRegularExpression>
#include <QScreen>
#include <QScrollArea>
#include <QSaveFile>
#include <QSettings>
#include <QSet>
#include <QSizePolicy>
#include <QSignalBlocker>
#include <QSortFilterProxyModel>
#include <QSpinBox>
#include <QStatusBar>
#include <QStandardPaths>
#include <QStringConverter>
#include <QSplitter>
#include <QStyle>
#include <QSystemTrayIcon>
#include <QTabWidget>
#include <QTableView>
#include <QTableWidget>
#include <QTableWidgetItem>
#include <QTimer>
#include <QToolButton>
#include <QToolTip>
#include <QVariantAnimation>
#include <QWebEngineNewWindowRequest>
#include <QWebEnginePage>
#include <QWebEngineProfile>
#include <QWebEngineView>
#include <QVBoxLayout>
#include <QTextStream>
#include <QDate>

#include <algorithm>
#include <functional>
#include <limits>
#include <stdexcept>
#include <tuple>

namespace price_monitor
{
namespace
{

class AccountBrowserDialog final : public QDialog
{
public:
    AccountBrowserDialog(QWebEngineProfile* profile, ProductRecord selectedProduct,
                         std::function<QString(QVector<ProductRecord>, QWidget*)> addToMonitor,
                         QWidget* parent = nullptr, Platform initialPlatform = Platform::Unknown,
                         QUrl requestedUrl = {}, bool autoCollectSearch = false)
        : QDialog(parent), m_addToMonitor(std::move(addToMonitor))
    {
        setObjectName(QStringLiteral("accountBrowserDialog"));
        setWindowTitle(QStringLiteral("网页选品工作台"));
        setWindowFlags(windowFlags() | Qt::WindowMinMaxButtonsHint);
        setSizeGripEnabled(true);
        setStyleSheet(QStringLiteral(
            "QDialog#accountBrowserDialog { background:#0b1320; }"
            "QWidget { color:#dbe7f6; font-family:'Microsoft YaHei UI'; font-size:9pt; }"
            "QWidget#browserHero { background:qlineargradient(x1:0,y1:0,x2:1,y2:1,"
            "stop:0 #14243a,stop:0.58 #172b42,stop:1 #292344); "
            "border:1px solid #344c69; border-radius:13px; }"
            "QLabel { background:transparent; }"
            "QWidget#browserToolbar { background:#101c2b; border:1px solid #263a52; "
            "border-radius:10px; }"
            "QWidget#browserActions { background:#0f1928; border:1px solid #22344a; "
            "border-radius:10px; }"
            "QToolButton#browserNavButton { background:#18283c; color:#d6e8fb; "
            "border:1px solid #304660; border-radius:8px; min-width:34px; min-height:32px; "
            "font-size:13pt; font-weight:600; }"
            "QToolButton#browserNavButton:hover { background:#233c55; border-color:#56b9cb; color:#f1fcff; }"
            "QToolButton#browserNavButton:pressed { background:#102337; }"
            "QLineEdit#browserAddress { background:#0c1624; color:#dce9f8; "
            "border:1px solid #304763; border-radius:8px; padding:8px 11px; "
            "selection-background-color:#176276; min-height:22px; }"
            "QLineEdit#browserAddress:focus { border-color:#55d7eb; background:#101f30; }"
            "QPushButton { background:#18283c; color:#d8e7f8; border:1px solid #304660; "
            "border-radius:8px; padding:7px 11px; font-weight:600; min-height:18px; }"
            "QPushButton:hover { background:#223b54; border-color:#4f91ac; color:#f2fbff; }"
            "QPushButton:pressed { background:#112237; border-color:#57d6e9; }"
            "QPushButton#browserOpenButton { color:#e8fbff; background:#126579; border-color:#3bb3c7; }"
            "QPushButton#browserOpenButton:hover { background:#18839a; border-color:#80eaff; }"
            "QPushButton#browserMonitorButton { color:#e6fffa; background:#12574f; border-color:#43bb9e; }"
            "QPushButton#browserMonitorButton:hover { background:#187464; border-color:#79ebc9; }"
            "QPushButton#browserImportButton { color:#e9e2ff; background:#35275c; border-color:#8064bd; }"
            "QPushButton#browserImportButton:hover { background:#49347a; border-color:#b59cff; }"
            "QPushButton#browserCartButton { color:#ffe6bd; background:#382b1d; border-color:#806440; }"
            "QPushButton#browserCartButton:hover { background:#4c3822; border-color:#d4a55b; }"
            "QTabWidget::pane { background:#0d1725; border:1px solid #2b405a; "
            "border-radius:10px; top:-1px; }"
            "QTabWidget#platformTabs { background:#0d1725; }"
            "QWidget#browserTabPage { background:#0d1725; }"
            "QTabBar::tab { background:#111d2d; color:#9eb1c8; border:1px solid #263a52; "
            "border-bottom:0; padding:9px 20px; margin-right:5px; "
            "border-top-left-radius:8px; border-top-right-radius:8px; min-width:88px; }"
            "QTabBar::tab:hover { background:#1a2d43; color:#d6e8fb; }"
            "QTabBar::tab:selected { background:#19374b; color:#78e6f4; "
            "border-color:#3b8294; font-weight:700; }"
            "QProgressBar#browserProgress { background:#121e2e; border:0; "
            "border-radius:2px; max-height:4px; min-height:4px; text-align:center; }"
            "QProgressBar#browserProgress::chunk { background:qlineargradient(x1:0,y1:0,x2:1,y2:0,"
            "stop:0 #42d8ea,stop:1 #9a7dff); border-radius:2px; }"
            "QLabel#browserStatus { color:#8ea6c1; padding:3px 4px; }"
            "QLabel#browserFooter { color:#8297b0; padding:1px 4px; }"
            "QToolTip { background:#16263b; color:#e7f1fc; border:1px solid #53718f; "
            "border-radius:6px; padding:6px 8px; }"));
        QScreen* screen = parentWidget() ? parentWidget()->screen()
                                         : QGuiApplication::primaryScreen();
        if (screen)
        {
            const QRect available = screen->availableGeometry();
            const QSize initialSize(qMin(1080, qRound(available.width() * 0.92)),
                                    qMin(760, qRound(available.height() * 0.92)));
            setMinimumSize(qMin(640, initialSize.width()), qMin(480, initialSize.height()));
            resize(initialSize);
            move(available.topLeft() + QPoint((available.width() - width()) / 2,
                                               (available.height() - height()) / 2));
        }
        else
        {
            setMinimumSize(640, 480);
            resize(1080, 760);
        }
        auto* layout = new QVBoxLayout(this);
        layout->setContentsMargins(12, 12, 12, 10);
        layout->setSpacing(9);
        auto* hero = new QWidget(this);
        hero->setObjectName(QStringLiteral("browserHero"));
        auto* heroLayout = new QHBoxLayout(hero);
        heroLayout->setContentsMargins(17, 10, 17, 10);
        auto* heading = new QVBoxLayout;
        auto* eyebrow = new QLabel(QStringLiteral("PRICE MONITOR  /  WEB RESEARCH"), hero);
        eyebrow->setStyleSheet(QStringLiteral("color:#8ca9c8; font-size:8pt; font-weight:700;"));
        auto* titleLabel = new QLabel(QStringLiteral("网页选品工作台"), hero);
        titleLabel->setStyleSheet(QStringLiteral("color:#eff7ff; font-size:15pt; font-weight:700;"));
        auto* note = new QLabel(
            QStringLiteral("登录后浏览商品，加入监控或批量导入。登录会话保存在本机。"), hero);
        note->setStyleSheet(QStringLiteral("color:#a8bdd4;"));
        heading->addWidget(eyebrow);
        heading->addWidget(titleLabel);
        heading->addWidget(note);
        heroLayout->addLayout(heading, 1);
        auto* sessionBadge = new QLabel(QStringLiteral("●  本机账号会话"), hero);
        sessionBadge->setStyleSheet(QStringLiteral(
            "color:#8cebd1; background:#153b3a; border:1px solid #34766d; "
            "border-radius:12px; padding:7px 11px; font-weight:600;"));
        heroLayout->addWidget(sessionBadge, 0, Qt::AlignVCenter);
        layout->addWidget(hero);

        m_tabs = new QTabWidget(this);
        m_tabs->setObjectName(QStringLiteral("platformTabs"));
        m_tabs->setAttribute(Qt::WA_StyledBackground, true);
        m_tabs->setDocumentMode(true);
        m_tabs->setUsesScrollButtons(true);
        layout->addWidget(m_tabs, 1);
        addPlatformTab(profile, Platform::Jd, QStringLiteral("京东"),
                       QUrl(QStringLiteral("https://www.jd.com/")),
                       QUrl(QStringLiteral("https://cart.jd.com/")));
        addPlatformTab(profile, Platform::Taobao, QStringLiteral("淘宝/天猫"),
                       QUrl(QStringLiteral("https://www.taobao.com/")),
                       QUrl(QStringLiteral("https://cart.taobao.com/cart.htm")));
        addPlatformTab(profile, Platform::Pinduoduo, QStringLiteral("拼多多"),
                       QUrl(QStringLiteral("https://mobile.yangkeduo.com/")),
                       QUrl(QStringLiteral("https://mobile.yangkeduo.com/cart.html")));
        if (selectedProduct.id > 0 && selectedProduct.platform == Platform::Douyin)
            addPlatformTab(profile, Platform::Douyin, QStringLiteral("商品详情"),
                           QUrl(selectedProduct.canonicalUrl), {});

        auto* footer = new QLabel(
            QStringLiteral("页面价格由平台当前展示内容决定 · 加购前请核对规格 · 不会自动领券或下单"),
            this);
        footer->setObjectName(QStringLiteral("browserFooter"));
        layout->addWidget(footer);
        auto* closeButton = new QPushButton(QStringLiteral("返回监控列表"), this);
        connect(closeButton, &QPushButton::clicked, this, &QDialog::accept);
        layout->addWidget(closeButton, 0, Qt::AlignRight);

        int initialIndex = 0;
        QUrl initialUrl;
        if (selectedProduct.id > 0)
        {
            for (int index = 0; index < m_pages.size(); ++index)
            {
                if (m_pages.at(index).platform == selectedProduct.platform)
                {
                    initialIndex = index;
                    initialUrl = QUrl(selectedProduct.canonicalUrl);
                    break;
                }
            }
        }
        if (initialPlatform != Platform::Unknown)
        {
            for (int index = 0; index < m_pages.size(); ++index)
            {
                if (m_pages.at(index).platform == initialPlatform)
                {
                    initialIndex = index;
                    initialUrl = requestedUrl;
                    break;
                }
            }
        }
        m_tabs->setCurrentIndex(initialIndex);
        connect(m_tabs, &QTabWidget::currentChanged, this,
                [this](int index) { activatePage(index); });
        if (autoCollectSearch && requestedUrl.isValid() && initialIndex >= 0 &&
            initialIndex < m_pages.size())
        {
            QPointer<QWebEngineView> searchView = m_pages.at(initialIndex).view;
            connect(searchView->page(), &QWebEnginePage::loadFinished, this,
                    [this, searchView](bool success)
                    {
                        if (!searchView)
                            return;
                        if (!success)
                        {
                            setImportFeedback(searchView,
                                              QStringLiteral("搜索页未能完整加载，可登录平台后重试。"));
                            return;
                        }
                        if (searchView->isVisible())
                            collectVisibleProductLinks(searchView, false, true);
                    }, Qt::SingleShotConnection);
        }
        activatePage(initialIndex, initialUrl);
    }

private:
    struct PlatformPage
    {
        Platform platform;
        QUrl homeUrl;
        QUrl cartUrl;
        QWebEngineView* view = nullptr;
        QLabel* statusLabel = nullptr;
        QProgressBar* progressBar = nullptr;
        QLabel* importFeedback = nullptr;
        bool loaded = false;
    };

    auto activatePage(int activeIndex, const QUrl& initialUrl = {}) -> void
    {
        for (int index = 0; index < m_pages.size(); ++index)
        {
            PlatformPage& page = m_pages[index];
            if (index == activeIndex)
            {
                page.view->page()->setLifecycleState(QWebEnginePage::LifecycleState::Active);
                if (!page.loaded)
                {
                    page.loaded = true;
                    page.view->load(initialUrl.isValid() ? initialUrl : page.homeUrl);
                }
                continue;
            }

            if (page.loaded &&
                page.view->page()->lifecycleState() == QWebEnginePage::LifecycleState::Active)
            {
                page.view->page()->setLifecycleState(QWebEnginePage::LifecycleState::Frozen);
            }
        }
    }

    auto addPlatformTab(QWebEngineProfile* profile, Platform platform, const QString& title,
                        const QUrl& homeUrl, const QUrl& cartUrl) -> void
    {
        auto* tab = new QWidget(m_tabs);
        tab->setObjectName(QStringLiteral("browserTabPage"));
        tab->setAttribute(Qt::WA_StyledBackground, true);
        auto* tabLayout = new QVBoxLayout(tab);
        tabLayout->setContentsMargins(8, 8, 8, 7);
        tabLayout->setSpacing(6);
        auto* navigation = new QWidget(tab);
        navigation->setObjectName(QStringLiteral("browserToolbar"));
        auto* navigationLayout = new QHBoxLayout(navigation);
        navigationLayout->setContentsMargins(7, 6, 7, 6);
        navigationLayout->setSpacing(6);
        auto* backButton = new QToolButton(tab);
        backButton->setText(QStringLiteral("←"));
        backButton->setObjectName(QStringLiteral("browserNavButton"));
        backButton->setToolTip(QStringLiteral("后退"));
        backButton->setAutoRaise(false);
        auto* forwardButton = new QToolButton(tab);
        forwardButton->setText(QStringLiteral("→"));
        forwardButton->setObjectName(QStringLiteral("browserNavButton"));
        forwardButton->setToolTip(QStringLiteral("前进"));
        forwardButton->setAutoRaise(false);
        auto* reloadButton = new QToolButton(tab);
        reloadButton->setText(QStringLiteral("⟳"));
        reloadButton->setObjectName(QStringLiteral("browserNavButton"));
        reloadButton->setToolTip(QStringLiteral("刷新页面"));
        reloadButton->setAutoRaise(false);
        auto* address = new QLineEdit(tab);
        address->setObjectName(QStringLiteral("browserAddress"));
        address->setClearButtonEnabled(true);
        address->setPlaceholderText(QStringLiteral("输入商品链接或搜索地址"));
        address->setText(homeUrl.toString());
        auto* goButton = new QPushButton(QStringLiteral("打开页面"), tab);
        goButton->setObjectName(QStringLiteral("browserOpenButton"));
        navigationLayout->addWidget(backButton);
        navigationLayout->addWidget(forwardButton);
        navigationLayout->addWidget(reloadButton);
        navigationLayout->addWidget(address, 1);
        navigationLayout->addWidget(goButton);
        tabLayout->addWidget(navigation);

        auto* actions = new QWidget(tab);
        actions->setObjectName(QStringLiteral("browserActions"));
        auto* actionLayout = new QHBoxLayout(actions);
        actionLayout->setContentsMargins(8, 5, 8, 5);
        actionLayout->setSpacing(6);
        auto* actionLabel = new QLabel(QStringLiteral("商品操作"), actions);
        actionLabel->setStyleSheet(QStringLiteral("color:#829bb8; font-weight:600; padding:0 5px;"));
        auto* cartButton = new QPushButton(QStringLiteral("打开购物车"), actions);
        cartButton->setObjectName(QStringLiteral("browserCartButton"));
        auto* monitorButton = new QPushButton(QStringLiteral("加入监控"), tab);
        monitorButton->setObjectName(QStringLiteral("browserMonitorButton"));
        auto* batchMonitorButton = new QPushButton(QStringLiteral("批量选品"), tab);
        batchMonitorButton->setObjectName(QStringLiteral("browserImportButton"));
        auto* cartImportButton = new QPushButton(QStringLiteral("购物车导入"), tab);
        cartImportButton->setObjectName(QStringLiteral("browserImportButton"));
        auto* addButton = new QPushButton(QStringLiteral("尝试加购"), tab);
        addButton->setObjectName(QStringLiteral("browserCartButton"));
        addButton->setToolTip(QStringLiteral("点击前会要求确认商品规格和页面按钮"));
        actionLayout->addWidget(actionLabel);
        actionLayout->addStretch();
        actionLayout->addWidget(monitorButton);
        actionLayout->addWidget(batchMonitorButton);
        actionLayout->addWidget(cartImportButton);
        actionLayout->addWidget(addButton);
        actionLayout->addWidget(cartButton);
        tabLayout->addWidget(actions);
        auto* importFeedback = new QLabel(tab);
        importFeedback->setObjectName(QStringLiteral("browserImportFeedback"));
        importFeedback->setWordWrap(true);
        importFeedback->setTextInteractionFlags(Qt::TextSelectableByMouse);
        importFeedback->setStyleSheet(QStringLiteral("color:#8cebd1; padding:5px 8px;"));
        importFeedback->hide();
        tabLayout->addWidget(importFeedback);

        auto* view = new QWebEngineView(tab);
        view->setSizePolicy(QSizePolicy::Expanding, QSizePolicy::Expanding);
        view->setPage(new QWebEnginePage(profile, view));
        view->page()->setBackgroundColor(QColor(QStringLiteral("#0b1421")));
        connect(view->page(), &QWebEnginePage::newWindowRequested, view,
                [view](QWebEngineNewWindowRequest& request)
                {
                    if (!request.isUserInitiated())
                        return;
                    const auto product = parseProductUrl(request.requestedUrl().toString());
                    if (product.success && !product.product.productId.isEmpty())
                        request.openIn(view->page());
                });
        tabLayout->addWidget(view, 1);

        auto* progress = new QProgressBar(tab);
        progress->setObjectName(QStringLiteral("browserProgress"));
        progress->setRange(0, 100);
        progress->setValue(0);
        progress->setTextVisible(false);
        progress->hide();
        tabLayout->addWidget(progress);

        auto* statusBar = new QWidget(tab);
        auto* statusLayout = new QHBoxLayout(statusBar);
        statusLayout->setContentsMargins(3, 0, 3, 0);
        auto* status = new QLabel(QStringLiteral("就绪 · 页面按需加载"), statusBar);
        status->setObjectName(QStringLiteral("browserStatus"));
        statusLayout->addWidget(status);
        statusLayout->addStretch();
        auto* platformBadge = new QLabel(platformName(platform), statusBar);
        platformBadge->setStyleSheet(QStringLiteral("color:#7fa7c7; font-weight:600;"));
        statusLayout->addWidget(platformBadge);
        tabLayout->addWidget(statusBar);

        auto* slowLoadNotice = new QTimer(tab);
        slowLoadNotice->setSingleShot(true);
        slowLoadNotice->setInterval(15000);
        connect(backButton, &QToolButton::clicked, view, &QWebEngineView::back);
        connect(forwardButton, &QToolButton::clicked, view, &QWebEngineView::forward);
        connect(reloadButton, &QToolButton::clicked, view, &QWebEngineView::reload);
        connect(goButton, &QPushButton::clicked, this,
                [view, address] { view->load(QUrl::fromUserInput(address->text())); });
        connect(address, &QLineEdit::returnPressed, this,
                [view, address] { view->load(QUrl::fromUserInput(address->text())); });
        connect(view, &QWebEngineView::urlChanged, address,
                [address](const QUrl& url) { address->setText(url.toString()); });
        connect(view, &QWebEngineView::loadStarted, this,
                [status, progress, slowLoadNotice]
                {
                    status->setText(QStringLiteral("正在加载页面…"));
                    progress->setValue(0);
                    progress->show();
                    slowLoadNotice->start();
                });
        connect(view, &QWebEngineView::loadProgress, progress, &QProgressBar::setValue);
        connect(view, &QWebEngineView::loadFinished, this,
                [status, progress, slowLoadNotice](bool success)
                {
                    slowLoadNotice->stop();
                    progress->setValue(100);
                    progress->hide();
                    status->setText(success ? QStringLiteral("页面已就绪")
                                            : QStringLiteral("页面加载未完成，可刷新或重新登录"));
                });
        connect(slowLoadNotice, &QTimer::timeout, this,
                [status, progress]
                {
                    progress->hide();
                    status->setText(QStringLiteral("页面主体已显示，后台资源仍在加载"));
                });
        connect(cartButton, &QPushButton::clicked, this,
                [this, platform, cartUrl, view]
                {
                    if (cartUrl.isValid())
                    {
                        view->load(cartUrl);
                        return;
                    }
                    QMessageBox::information(
                        this, QStringLiteral("平台购物车"),
                        QStringLiteral("该平台没有配置通用购物车地址。请在已登录页面手动打开购物车后再导入商品。\n平台：%1")
                            .arg(platformName(platform)));
                });
        connect(addButton, &QPushButton::clicked, this,
                [this, view] { tryAddCurrentPageToCart(view); });
        connect(monitorButton, &QPushButton::clicked, this,
                [this, view] { addCurrentPageToMonitor(view); });
        connect(batchMonitorButton, &QPushButton::clicked, this,
                [this, view] { collectVisibleProductLinks(view, false); });
        connect(cartImportButton, &QPushButton::clicked, this,
                [this, view] { collectVisibleProductLinks(view, true); });

        m_tabs->addTab(tab, title);
        m_pages.append({platform, homeUrl, cartUrl, view, status, progress, importFeedback, false});
    }

    auto setImportFeedback(QWebEngineView* view, const QString& text) -> void
    {
        for (const PlatformPage& page : m_pages)
        {
            if (page.view == view)
            {
                page.importFeedback->setText(text);
                page.importFeedback->show();
                return;
            }
        }
    }

    auto tryAddCurrentPageToCart(QWebEngineView* view) -> void
    {
        const QString findButtons = QStringLiteral(
            "Array.from(document.querySelectorAll('button,a,[role=button]'))"
            ".filter(e=>e.getClientRects().length && /加入购物车|加购/.test("
            "(e.innerText||e.getAttribute('aria-label')||'').trim()))"
            ".map(e=>((e.innerText||e.getAttribute('aria-label')||'').trim()+' '+"
            "(e.getAttribute('aria-label')||'')).trim().slice(0,100))");
        view->page()->runJavaScript(
            findButtons,
            [this, view, findButtons](const QVariant& value)
            {
                QStringList candidates;
                for (const QVariant& candidate : value.toList())
                    candidates.append(candidate.toString());
                if (candidates.isEmpty())
                {
                    QMessageBox::information(
                        this, QStringLiteral("找不到加购按钮"),
                        QStringLiteral("页面尚未加载商品，或当前平台页面没有可识别的“加入购物车”按钮。"));
                    return;
                }

                bool accepted = false;
                const QString choice = QInputDialog::getItem(
                    this, QStringLiteral("选择加购按钮"),
                    QStringLiteral("先确认页面中的商品规格，再选择按钮"), candidates, 0, false,
                    &accepted);
                if (!accepted)
                    return;

                const int candidateIndex = candidates.indexOf(choice);
                if (candidateIndex < 0 ||
                    QMessageBox::question(
                        this, QStringLiteral("确认加入购物车"),
                        QStringLiteral("将用当前网页登录会话，把当前页面的商品加入购物车。继续吗？")) !=
                        QMessageBox::Yes)
                {
                    return;
                }

                const QString clickButton = QStringLiteral(
                    "(()=>{const a=Array.from(document.querySelectorAll('button,a,[role=button]'))"
                    ".filter(e=>e.getClientRects().length && /加入购物车|加购/.test("
                    "(e.innerText||e.getAttribute('aria-label')||'').trim()));"
                    "if(!a[%1])return false;a[%1].click();return true;})()")
                                                .arg(candidateIndex);
                view->page()->runJavaScript(
                    clickButton,
                    [this](const QVariant& clicked)
                    {
                        const bool success = clicked.toBool();
                        QMessageBox::information(
                            this, success ? QStringLiteral("已发送加购操作")
                                          : QStringLiteral("加购未完成"),
                            success ? QStringLiteral("页面已收到加购点击，请确认购物车中的商品和规格。")
                                    : QStringLiteral("页面按钮已变化，请刷新后重试。"));
                    });
            });
    }

    auto addCurrentPageToMonitor(QWebEngineView* view) -> void
    {
        const QString url = view->url().toString();
        const UrlParseResult parsed = parseProductUrl(url);
        if (!parsed.success || parsed.product.productId.isEmpty())
        {
            QMessageBox::information(
                this, QStringLiteral("当前页面不是可监控商品"),
                QStringLiteral("请先打开具体商品详情页。购物车或搜索结果页请点击“购物车导入”或“批量选品”，再勾选商品。"));
            return;
        }

        const QString title = view->title().trimmed();
        const QString description = title.isEmpty()
                                        ? QStringLiteral("将当前商品加入主界面的监控列表？")
                                        : QStringLiteral("将“%1”加入主界面的监控列表？").arg(title);
        if (QMessageBox::question(this, QStringLiteral("加入价格监控"), description) !=
            QMessageBox::Yes)
        {
            return;
        }

        ProductRecord product = parsed.product;
        product.title = title.isEmpty()
                            ? QStringLiteral("%1商品 %2").arg(platformName(product.platform), product.productId)
                            : title;
        if (m_addToMonitor)
        {
            const QString summary = m_addToMonitor({product}, this);
            setImportFeedback(view, summary);
            QMessageBox::information(this, QStringLiteral("加入监控结果"), summary);
        }
    }

    auto collectVisibleProductLinks(QWebEngineView* view, bool cartMode,
                                    bool searchMode = false) -> void
    {
        if (m_scanTimeout)
        {
            setImportFeedback(view, QStringLiteral("正在识别商品链接，请稍候…"));
            return;
        }
        setImportFeedback(view, QStringLiteral("正在识别当前页面中的商品链接…"));
        auto* timeout = new QTimer(this);
        timeout->setSingleShot(true);
        m_scanTimeout = timeout;
        connect(timeout, &QTimer::timeout, this,
                [this, view, timeout]
                {
                    m_scanTimeout = nullptr;
                    setImportFeedback(view, QStringLiteral("识别超时，请等待页面加载完成后重试。"));
                    timeout->deleteLater();
                });
        timeout->start(15000);
        scanProductLinks(view, view->url(), cartMode, searchMode, 5, timeout);
    }

    auto scanProductLinks(QWebEngineView* view, const QUrl& sourceUrl, bool cartMode,
                          bool searchMode, int retriesLeft, QPointer<QTimer> pending) -> void
    {
        if (!pending || !pending->isActive())
            return;
        if (view->url() != sourceUrl || !view->isVisible())
        {
            finishProductScan(pending);
            setImportFeedback(view, QStringLiteral("页面已切换，请在目标页面重新识别商品。"));
            return;
        }
        const QPointer<AccountBrowserDialog> guard(this);
        view->page()->runJavaScript(
            productLinksScript(),
            [this, guard, pending, view, sourceUrl, cartMode, searchMode, retriesLeft](const QVariant& value)
            {
                if (!guard || !pending || !pending->isActive())
                    return;
                if (view->url() != sourceUrl || !view->isVisible())
                {
                    finishProductScan(pending);
                    setImportFeedback(view, QStringLiteral("页面已切换，请在目标页面重新识别商品。"));
                    return;
                }
                const QJsonDocument document = QJsonDocument::fromJson(value.toString().toUtf8());
                QVector<ProductRecord> products = productsFromLinks(document.array(), sourceUrl);
                if (products.isEmpty() && retriesLeft > 0)
                {
                    QTimer::singleShot(800, pending,
                                       [this, view, sourceUrl, cartMode, searchMode, retriesLeft, pending]
                                       {
                                           scanProductLinks(view, sourceUrl, cartMode,
                                                            searchMode, retriesLeft - 1, pending);
                                       });
                    return;
                }
                finishProductScan(pending);
                if (products.isEmpty())
                {
                    setImportFeedback(view, document.isArray()
                        ? QStringLiteral("当前页面未识别到可导入的商品。可滚动后再点“批量选品”，或点商品打开详情页后使用“加入监控”。")
                        : QStringLiteral("读取页面失败，请刷新页面后重试。"));
                    return;
                }
                showProductSelection(std::move(products), cartMode, view, searchMode);
            });
    }

    auto finishProductScan(QTimer* timeout) -> void
    {
        timeout->stop();
        timeout->deleteLater();
        m_scanTimeout = nullptr;
    }

    auto showProductSelection(QVector<ProductRecord> products, bool cartMode,
                              QWebEngineView* view, bool searchMode = false) -> void
    {
        QDialog selectionDialog(this);
        selectionDialog.setObjectName(QStringLiteral("productSelectionDialog"));
        selectionDialog.setWindowTitle(searchMode
                                           ? QStringLiteral("从搜索结果选品")
                                           : (cartMode ? QStringLiteral("从购物车导入商品")
                                                       : QStringLiteral("从当前页面批量选品")));
        selectionDialog.resize(720, 540);
        auto* layout = new QVBoxLayout(&selectionDialog);
        auto* note = new QLabel(
            searchMode
                ? QStringLiteral("已从当前搜索结果页识别商品。勾选要监控的具体型号后加入；页面还在加载时可取消、等待完成后重试。")
                : (cartMode
                ? QStringLiteral("勾选要监控的购物车商品，再点击下方“加入监控”。列表来自当前页面已加载的商品链接，可滚动网页后再次导入。")
                : QStringLiteral("勾选商品，再点击下方“加入监控”。系列沿用主窗口填写值；型号和阈值可在主窗口逐项补充。")),
            &selectionDialog);
        note->setWordWrap(true);
        layout->addWidget(note);

        auto* list = new QListWidget(&selectionDialog);
        list->setUniformItemSizes(true);
        for (const ProductRecord& product : products)
        {
            const QString title = product.title.isEmpty() ? product.productId : product.title;
            auto* item = new QListWidgetItem(
                QStringLiteral("%1 · %2").arg(platformName(product.platform), title), list);
            item->setToolTip(QStringLiteral("%1\n%2").arg(product.title, product.canonicalUrl));
            item->setFlags(item->flags() | Qt::ItemIsUserCheckable);
            item->setCheckState(Qt::Unchecked);
        }
        layout->addWidget(list, 1);

        auto* selectionButtons = new QHBoxLayout;
        auto* selectAllButton = new QPushButton(QStringLiteral("全选"), &selectionDialog);
        auto* clearButton = new QPushButton(QStringLiteral("清空选择"), &selectionDialog);
        selectionButtons->addWidget(selectAllButton);
        selectionButtons->addWidget(clearButton);
        selectionButtons->addStretch();
        auto* selectionCount = new QLabel(&selectionDialog);
        selectionCount->setObjectName(QStringLiteral("productSelectionCount"));
        selectionButtons->addWidget(selectionCount);
        layout->addLayout(selectionButtons);

        auto* buttonBox = new QDialogButtonBox(
            QDialogButtonBox::Ok | QDialogButtonBox::Cancel, &selectionDialog);
        buttonBox->button(QDialogButtonBox::Ok)->setEnabled(false);
        buttonBox->button(QDialogButtonBox::Cancel)->setText(QStringLiteral("取消"));
        layout->addWidget(buttonBox);
        const auto updateAddButton = [list, buttonBox, selectionCount]
        {
            int selectedCount = 0;
            for (int row = 0; row < list->count(); ++row)
                selectedCount += list->item(row)->checkState() == Qt::Checked ? 1 : 0;
            selectionCount->setText(QStringLiteral("识别 %1 件，已勾选 %2 件")
                                        .arg(list->count()).arg(selectedCount));
            buttonBox->button(QDialogButtonBox::Ok)->setText(
                QStringLiteral("加入监控（%1 件）").arg(selectedCount));
            buttonBox->button(QDialogButtonBox::Ok)->setEnabled(selectedCount > 0);
        };
        updateAddButton();
        connect(list, &QListWidget::itemChanged, &selectionDialog,
                [updateAddButton](QListWidgetItem*) { updateAddButton(); });
        connect(selectAllButton, &QPushButton::clicked, list,
                [list]
                {
                    for (int row = 0; row < list->count(); ++row)
                        list->item(row)->setCheckState(Qt::Checked);
                });
        connect(clearButton, &QPushButton::clicked, list,
                [list]
                {
                    for (int row = 0; row < list->count(); ++row)
                        list->item(row)->setCheckState(Qt::Unchecked);
                });
        QString summary;
        connect(buttonBox, &QDialogButtonBox::accepted, &selectionDialog,
                [this, &selectionDialog, list, &products, &summary]
                {
                    QVector<ProductRecord> selectedProducts;
                    for (int row = 0; row < list->count(); ++row)
                    {
                        if (list->item(row)->checkState() == Qt::Checked)
                            selectedProducts.append(products.at(row));
                    }
                    if (m_addToMonitor)
                        summary = m_addToMonitor(std::move(selectedProducts), &selectionDialog);
                    selectionDialog.accept();
                });
        connect(buttonBox, &QDialogButtonBox::rejected, &selectionDialog,
                &QDialog::reject);
        if (selectionDialog.exec() == QDialog::Accepted)
        {
            setImportFeedback(view, summary);
            QMessageBox::information(this, QStringLiteral("导入结果"), summary);
        }
        else
        {
            setImportFeedback(view, QStringLiteral("已取消本次选品。"));
        }
    }

    QTabWidget* m_tabs = nullptr;
    QVector<PlatformPage> m_pages;
    std::function<QString(QVector<ProductRecord>, QWidget*)> m_addToMonitor;
    QPointer<QTimer> m_scanTimeout;
};

class DashboardBannerWidget final : public QWidget
{
public:
    explicit DashboardBannerWidget(QTimer* animationTimer, QWidget* parent = nullptr)
        : QWidget(parent)
    {
        setFixedHeight(112);
        connect(animationTimer, &QTimer::timeout, this,
                [this]
                {
                    m_phase += 0.035;
                    if (m_phase > 6.283185307)
                        m_phase -= 6.283185307;
                    update();
                });
        animationTimer->setInterval(40);
    }

protected:
    auto paintEvent(QPaintEvent*) -> void override
    {
        QPainter painter(this);
        painter.setRenderHint(QPainter::Antialiasing);
        QLinearGradient background(rect().topLeft(), rect().bottomRight());
        background.setColorAt(0.0, QColor(QStringLiteral("#101a2b")));
        background.setColorAt(0.52, QColor(QStringLiteral("#14243a")));
        background.setColorAt(1.0, QColor(QStringLiteral("#201c3c")));
        painter.setBrush(background);
        painter.setPen(QPen(QColor(QStringLiteral("#304866")), 1.0));
        painter.drawRoundedRect(rect().adjusted(0, 0, -1, -1), 16.0, 16.0);

        const QPointF center(width() * 0.84, height() * 0.54);
        QRadialGradient glow(center, height() * 0.76);
        glow.setColorAt(0.0, QColor(75, 220, 255, 58));
        glow.setColorAt(0.55, QColor(119, 94, 255, 22));
        glow.setColorAt(1.0, QColor(16, 26, 43, 0));
        painter.setPen(Qt::NoPen);
        painter.setBrush(glow);
        painter.drawEllipse(center, height() * 0.76, height() * 0.76);

        const QRectF orbit(center.x() - 140.0, center.y() - 42.0, 280.0, 84.0);
        painter.save();
        painter.translate(center);
        painter.rotate(-15.0);
        painter.translate(-center);
        painter.setPen(QPen(QColor(107, 186, 255, 52), 1.1));
        painter.setBrush(Qt::NoBrush);
        painter.drawEllipse(orbit);
        painter.rotate(29.0);
        painter.setPen(QPen(QColor(176, 133, 255, 65), 1.0));
        painter.drawEllipse(QRectF(center.x() - 116.0, center.y() - 29.0, 232.0, 58.0));
        painter.restore();

        for (int star = 0; star < 27; ++star)
        {
            const qreal x = static_cast<qreal>((star * 113 + 47) % qMax(1, width()));
            const qreal y = 10.0 + static_cast<qreal>((star * 37 + 11) % qMax(1, height() - 20));
            const qreal pulse = (qSin(m_phase + star * 1.7) + 1.0) * 0.5;
            const qreal radius = star % 7 == 0 ? 2.4 : 1.15;
            painter.setBrush(QColor(182, 222, 255, static_cast<int>(70 + pulse * 145)));
            painter.drawEllipse(QPointF(x, y), radius, radius);
        }

        const qreal orbitAngle = m_phase * 0.63;
        const QPointF satellite(center.x() + qCos(orbitAngle) * 132.0,
                                center.y() + qSin(orbitAngle) * 34.0);
        painter.setBrush(QColor(QStringLiteral("#7be7ff")));
        painter.drawEllipse(satellite, 3.2, 3.2);
        painter.setBrush(QColor(110, 224, 255, 36));
        painter.drawEllipse(satellite, 8.0, 8.0);

        painter.setPen(QColor(QStringLiteral("#8da6c6")));
        painter.setFont(QFont(QStringLiteral("Microsoft YaHei UI"), 8, QFont::DemiBold));
        painter.drawText(QPointF(25.0, 28.0), QStringLiteral("PRICE INTELLIGENCE  /  LIVE"));
        painter.setPen(QColor(QStringLiteral("#f0f6ff")));
        painter.setFont(QFont(QStringLiteral("Microsoft YaHei UI"), 23, QFont::Bold));
        painter.drawText(QPointF(23.0, 62.0), QStringLiteral("商品价格监控"));
        painter.setPen(QColor(QStringLiteral("#a9bdd8")));
        painter.setFont(QFont(QStringLiteral("Microsoft YaHei UI"), 9));
        painter.drawText(QPointF(25.0, 84.0),
                         QStringLiteral("跨平台追踪 · 同型号比价 · 价格提醒"));

        const QRectF statusRect(width() - 174.0, 15.0, 150.0, 27.0);
        painter.setBrush(QColor(17, 36, 52, 210));
        painter.setPen(QPen(QColor(76, 205, 197, 100), 1.0));
        painter.drawRoundedRect(statusRect, 13.0, 13.0);
        painter.setPen(QColor(QStringLiteral("#72f0ca")));
        painter.setBrush(QColor(QStringLiteral("#72f0ca")));
        painter.drawEllipse(QPointF(statusRect.left() + 16.0, statusRect.center().y()), 3.0, 3.0);
        painter.setPen(QColor(QStringLiteral("#b7e8df")));
        painter.setFont(QFont(QStringLiteral("Microsoft YaHei UI"), 8, QFont::DemiBold));
        painter.drawText(QRectF(statusRect.left() + 27.0, statusRect.top(), 115.0, statusRect.height()),
                         Qt::AlignVCenter, QStringLiteral("SYSTEM ONLINE"));

        QLinearGradient underline(0.0, 0.0, width(), 0.0);
        underline.setColorAt(0.0, QColor(82, 225, 255, 0));
        underline.setColorAt(0.42, QColor(82, 225, 255, 170));
        underline.setColorAt(0.76, QColor(171, 127, 255, 185));
        underline.setColorAt(1.0, QColor(171, 127, 255, 0));
        painter.setPen(Qt::NoPen);
        painter.setBrush(underline);
        painter.drawRoundedRect(QRectF(22.0, height() - 4.0, width() - 44.0, 2.0), 1.0, 1.0);
    }

private:
    qreal m_phase = 0.0;
};

auto csvRow(const QStringList& values) -> QString
{
    QStringList escapedValues;
    escapedValues.reserve(values.size());
    for (QString value : values)
    {
        value.replace(QLatin1Char('"'), QStringLiteral("\"\""));
        escapedValues.append(QStringLiteral("\"%1\"").arg(value));
    }
    return escapedValues.join(QLatin1Char(','));
}

auto confidenceName(PriceConfidence confidence) -> QString
{
    switch (confidence)
    {
    case PriceConfidence::High:
        return QStringLiteral("较高");
    case PriceConfidence::Medium:
        return QStringLiteral("一般");
    case PriceConfidence::Low:
        return QStringLiteral("较低");
    case PriceConfidence::Unknown:
        return QStringLiteral("未知");
    }
    return QStringLiteral("未知");
}

auto hasUnverifiedTextPrice(const ProductRecord& product) -> bool
{
    return requiresDetailPrice(product.platform) &&
           product.priceSource == QLatin1String("普通页面文本");
}

} // namespace

ProductTableModel::ProductTableModel(QObject* parent) : QAbstractTableModel(parent) {}

int ProductTableModel::rowCount(const QModelIndex& parent) const
{
    return parent.isValid() ? 0 : m_products.size();
}

int ProductTableModel::columnCount(const QModelIndex& parent) const
{
    return parent.isValid() ? 0 : 10;
}

QVariant ProductTableModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_products.size())
        return {};

    const ProductRecord& product = m_products.at(index.row());
    if (role == Qt::CheckStateRole && index.column() == 0)
        return m_checkedProductIds.contains(product.id) ? Qt::Checked : Qt::Unchecked;
    if (role == Qt::UserRole)
        return product.id;
    if (role == Qt::ToolTipRole)
    {
        if (!product.lastError.isEmpty())
            return QStringLiteral("%1\n价格来源：%2")
                .arg(product.lastError, product.priceSource.isEmpty()
                                            ? QStringLiteral("未知")
                                            : product.priceSource);
        if (!product.priceSource.isEmpty())
            return QStringLiteral("读取来源：%1").arg(product.priceSource);
        return {};
    }
    if (role == Qt::ForegroundRole &&
        product.priceConfidence >= PriceConfidence::Medium && product.targetPrice > 0.0 &&
        product.currentPrice >= 0.0 && product.currentPrice <= product.targetPrice)
        return QColor(QStringLiteral("#477245"));
    if (role == Qt::ForegroundRole && !product.enabled)
        return QColor(QStringLiteral("#8a8170"));
    if (role != Qt::DisplayRole)
        return {};

    switch (index.column())
    {
    case 0:
        return platformName(product.platform);
    case 1:
        return product.title.isEmpty() ? product.canonicalUrl : product.title;
    case 2:
        return product.comparisonGroup.isEmpty() ? QStringLiteral("未分组") : product.comparisonGroup;
    case 3:
        return product.comparisonModel.isEmpty() ? QStringLiteral("未填写") : product.comparisonModel;
    case 4:
        return product.shopName.isEmpty() ? QStringLiteral("未填写") : product.shopName;
    case 5:
        if (hasUnverifiedTextPrice(product))
            return QStringLiteral("未确认");
        return product.currentPrice >= 0.0 ? QStringLiteral("¥%1").arg(product.currentPrice, 0, 'f', 2)
                                           : QStringLiteral("未读取");
    case 6:
        if (hasUnverifiedTextPrice(product))
            return QStringLiteral("—");
        return product.coupon > 0.0 ? QStringLiteral("-¥%1").arg(product.coupon, 0, 'f', 2)
                                    : QStringLiteral("—");
    case 7:
        return product.targetPrice > 0.0 ? QStringLiteral("¥%1").arg(product.targetPrice, 0, 'f', 2)
                                         : QStringLiteral("未设置");
    case 8:
        return product.checkedAt.isValid() ? product.checkedAt.toString(QStringLiteral("MM-dd HH:mm"))
                                           : QStringLiteral("未检查");
    case 9:
        if (!product.enabled)
            return QStringLiteral("已暂停");
        switch (m_checkStates.value(product.id, PriceCheckState::Idle))
        {
        case PriceCheckState::Queued:
            return QStringLiteral("排队中");
        case PriceCheckState::Running:
            return QStringLiteral("检查中");
        case PriceCheckState::Retrying:
            return QStringLiteral("等待重试");
        case PriceCheckState::Idle:
            break;
        }
        if (hasUnverifiedTextPrice(product) &&
            product.lastError.startsWith(QStringLiteral("仅从页面普通文本")))
            return QStringLiteral("请重新检查");
        if (!product.lastError.isEmpty())
            return QStringLiteral("读取失败");
        if (product.currentPrice >= 0.0 && product.priceConfidence <= PriceConfidence::Low)
            return QStringLiteral("待复核");
        if (product.priceConfidence == PriceConfidence::High)
            return QStringLiteral("较可信");
        return product.currentPrice >= 0.0 ? QStringLiteral("一般可信") : QStringLiteral("等待检查");
    default:
        return {};
    }
}

Qt::ItemFlags ProductTableModel::flags(const QModelIndex& index) const
{
    auto result = QAbstractTableModel::flags(index);
    if (index.isValid() && index.column() == 0)
        result |= Qt::ItemIsUserCheckable;
    return result;
}

bool ProductTableModel::setData(const QModelIndex& index, const QVariant& value, int role)
{
    if (role != Qt::CheckStateRole || !index.isValid() || index.column() != 0 ||
        index.row() < 0 || index.row() >= m_products.size())
        return false;
    const int productId = m_products.at(index.row()).id;
    if (value.toInt() == Qt::Checked)
        m_checkedProductIds.insert(productId);
    else
        m_checkedProductIds.remove(productId);
    emit dataChanged(index, index, {Qt::CheckStateRole});
    return true;
}

QVariant ProductTableModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (orientation != Qt::Horizontal || role != Qt::DisplayRole)
        return {};
    static const QStringList headers = {QStringLiteral("选择 / 平台"), QStringLiteral("商品标题"),
                                        QStringLiteral("产品系列"), QStringLiteral("具体型号"),
                                        QStringLiteral("店铺"), QStringLiteral("当前价"),
                                        QStringLiteral("优惠券"), QStringLiteral("阈值"),
                                        QStringLiteral("最近检查"),
                                        QStringLiteral("状态")};
    return section >= 0 && section < headers.size() ? headers.at(section) : QVariant{};
}

auto ProductTableModel::setProducts(QVector<ProductRecord> products) -> void
{
    beginResetModel();
    m_checkedProductIds.clear();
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

auto ProductTableModel::setCheckState(int productId, PriceCheckState state) -> void
{
    if (state == PriceCheckState::Idle)
        m_checkStates.remove(productId);
    else
        m_checkStates.insert(productId, state);
    for (int row = 0; row < m_products.size(); ++row)
    {
        if (m_products.at(row).id == productId)
        {
            const QModelIndex statusIndex = index(row, columnCount() - 1);
            emit dataChanged(statusIndex, statusIndex, {Qt::DisplayRole});
            break;
        }
    }
}

auto ProductTableModel::remove(int row) -> ProductRecord
{
    const ProductRecord product = m_products.at(row);
    beginRemoveRows({}, row, row);
    m_checkedProductIds.remove(product.id);
    m_checkStates.remove(product.id);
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
    setMouseTracking(true);
    m_seriesAnimation = new QVariantAnimation(this);
    m_seriesAnimation->setDuration(440);
    m_seriesAnimation->setStartValue(0.0);
    m_seriesAnimation->setEndValue(1.0);
    m_seriesAnimation->setEasingCurve(QEasingCurve::OutCubic);
    connect(m_seriesAnimation, &QVariantAnimation::valueChanged, this,
            [this](const QVariant& value)
            {
                m_revealProgress = value.toReal();
                update();
            });
}

auto PriceHistoryWidget::setSeries(QVector<PriceSeries> series) -> void
{
    unsetCursor();
    m_showTrendSummary = false;
    m_showPriceRanking = false;
    m_trendSummary = {};
    m_priceRanking.clear();
    m_series = std::move(series);
    setMinimumHeight(180);
    m_hitPoints.clear();
    m_hitTexts.clear();
    m_hitColors.clear();
    m_hoveredHit = -1;
    QToolTip::hideText();
    m_seriesAnimation->stop();
    if (m_series.isEmpty())
    {
        m_revealProgress = 1.0;
        update();
        return;
    }
    m_revealProgress = 0.0;
    m_seriesAnimation->start();
}

auto PriceHistoryWidget::setTrendSummary(RelativePriceTrendSummary summary) -> void
{
    unsetCursor();
    m_showTrendSummary = true;
    m_showPriceRanking = false;
    m_trendSummary = std::move(summary);
    m_priceRanking.clear();
    m_series.clear();
    setMinimumHeight(180);
    m_hitPoints.clear();
    m_hitTexts.clear();
    m_hitColors.clear();
    m_hoveredHit = -1;
    QToolTip::hideText();
    m_seriesAnimation->stop();
    if (m_trendSummary.points.isEmpty())
    {
        m_revealProgress = 1.0;
        update();
        return;
    }
    m_revealProgress = 0.0;
    m_seriesAnimation->start();
}

auto PriceHistoryWidget::setPriceRanking(QVector<ProductRecord> products) -> void
{
    m_showTrendSummary = false;
    m_showPriceRanking = true;
    m_trendSummary = {};
    m_series.clear();
    for (ProductRecord& product : products)
    {
        if (hasUnverifiedTextPrice(product))
        {
            product.currentPrice = -1.0;
            product.coupon = 0.0;
        }
    }
    std::stable_sort(products.begin(), products.end(),
                     [](const ProductRecord& left, const ProductRecord& right)
                     {
                         const bool leftHasPrice = left.currentPrice > 0.0;
                         const bool rightHasPrice = right.currentPrice > 0.0;
                         if (leftHasPrice != rightHasPrice)
                             return leftHasPrice;
                         if (leftHasPrice && left.currentPrice != right.currentPrice)
                             return left.currentPrice < right.currentPrice;
                         return left.title.toCaseFolded() < right.title.toCaseFolded();
                     });
    m_priceRanking = std::move(products);
    const int rowCount = static_cast<int>(m_priceRanking.size());
    setMinimumHeight(qMax(220, rowCount * 25 + 82));
    m_hitPoints.clear();
    m_hitTexts.clear();
    m_hitColors.clear();
    m_hoveredHit = -1;
    QToolTip::hideText();
    m_seriesAnimation->stop();
    if (m_priceRanking.isEmpty())
    {
        m_revealProgress = 1.0;
        update();
        return;
    }
    m_revealProgress = 0.0;
    m_seriesAnimation->start();
}

auto PriceHistoryWidget::paintEvent(QPaintEvent*) -> void
{
    m_hitPoints.clear();
    m_hitTexts.clear();
    m_hitColors.clear();
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    QLinearGradient chartBackground(rect().topLeft(), rect().bottomLeft());
    chartBackground.setColorAt(0.0, QColor(QStringLiteral("#0c1625")));
    chartBackground.setColorAt(1.0, QColor(QStringLiteral("#0e1929")));
    painter.fillRect(rect(), chartBackground);
    if (m_showPriceRanking)
    {
        const QRectF area = QRectF(rect()).adjusted(204.0, 54.0, -76.0, -30.0);
        double maximumPrice = 0.0;
        for (const ProductRecord& product : m_priceRanking)
        {
            if (product.currentPrice > 0.0)
                maximumPrice = qMax(maximumPrice, product.currentPrice);
            if (product.targetPrice > 0.0)
                maximumPrice = qMax(maximumPrice, product.targetPrice);
        }
        if (maximumPrice <= 0.0)
            maximumPrice = 1.0;

        painter.setPen(QColor(QStringLiteral("#b8c8dc")));
        painter.drawText(QPointF(14.0, 24.0),
                         QStringLiteral("当前价从低到高排列 · 共 %1 件商品")
                             .arg(m_priceRanking.size()));
        painter.setPen(QColor(QStringLiteral("#91a5bf")));
        painter.drawText(QPointF(370.0, 24.0),
                         QStringLiteral("蓝色：可信  橙色：待复核  黄色虚线：目标价"));
        const qreal chartWidth = qMax<qreal>(40.0, area.width() - 92.0);
        for (int tick = 0; tick <= 4; ++tick)
        {
            const qreal fraction = static_cast<qreal>(tick) / 4.0;
            const qreal x = area.left() + chartWidth * fraction;
            painter.setPen(QPen(QColor(QStringLiteral("#203148")), 1.0));
            painter.drawLine(QPointF(x, area.top() - 5.0), QPointF(x, area.bottom()));
            painter.setPen(QColor(QStringLiteral("#91a5bf")));
            painter.drawText(QRectF(x - 42.0, 30.0, 84.0, 18.0), Qt::AlignHCenter,
                             QStringLiteral("¥%1").arg(maximumPrice * fraction, 0, 'f', 0));
        }

        const qreal rowHeight = area.height() /
                                qMax(1, static_cast<int>(m_priceRanking.size()));
        const QFontMetrics metrics(painter.font());
        for (int index = 0; index < m_priceRanking.size(); ++index)
        {
            const ProductRecord& product = m_priceRanking.at(index);
            const qreal centerY = area.top() + rowHeight * (index + 0.5);
            const QString productName = product.comparisonModel.trimmed().isEmpty()
                                            ? (product.title.isEmpty() ? product.productId : product.title)
                                            : product.comparisonModel.trimmed();
            const QString sellerName = product.shopName.trimmed().isEmpty()
                                           ? platformName(product.platform)
                                           : product.shopName.trimmed();
            const QString title = QStringLiteral("%1 · %2").arg(productName, sellerName);
            painter.setPen(QColor(QStringLiteral("#81ddec")));
            painter.drawText(QRectF(14.0, centerY - 9.0, 180.0, 18.0),
                             Qt::AlignLeft | Qt::AlignVCenter,
                             metrics.elidedText(title, Qt::ElideRight, 180));

            const qreal barHeight = qMin<qreal>(12.0, rowHeight * 0.56);
            const QRectF track(area.left(), centerY - barHeight / 2.0,
                               chartWidth, barHeight);
            painter.setPen(Qt::NoPen);
            painter.setBrush(QColor(QStringLiteral("#17263a")));
            painter.drawRoundedRect(track, 4.0, 4.0);
            if (product.currentPrice > 0.0)
            {
                const qreal barWidth = chartWidth * product.currentPrice / maximumPrice;
                const QRectF bar(track.left(), track.top(), barWidth, track.height());
                const QColor color = product.priceConfidence >= PriceConfidence::Medium
                                         ? QColor(QStringLiteral("#42c7dd"))
                                         : QColor(QStringLiteral("#e4ae65"));
                painter.setBrush(color);
                painter.drawRoundedRect(bar, 4.0, 4.0);
                if (product.targetPrice > 0.0)
                {
                    const qreal targetX = area.left() + chartWidth * product.targetPrice / maximumPrice;
                    painter.setPen(QPen(QColor(QStringLiteral("#ffcf75")), 1.5, Qt::DashLine));
                    painter.drawLine(QPointF(targetX, track.top() - 2.0),
                                     QPointF(targetX, track.bottom() + 2.0));
                }
                painter.setPen(QColor(QStringLiteral("#e4edf8")));
                painter.drawText(QRectF(area.left() + chartWidth + 8.0, centerY - 9.0, 78.0, 18.0),
                                 Qt::AlignLeft | Qt::AlignVCenter,
                                 QStringLiteral("¥%1").arg(product.currentPrice, 0, 'f', 2));
            }
            else
            {
                painter.setPen(QColor(QStringLiteral("#8193aa")));
                painter.drawText(QRectF(area.left() + 8.0, centerY - 9.0, 150.0, 18.0),
                                 Qt::AlignLeft | Qt::AlignVCenter,
                                 product.lastError.isEmpty() ? QStringLiteral("等待首次检查")
                                                             : QStringLiteral("读取失败"));
            }

            const qreal hoverX = product.currentPrice > 0.0
                                     ? area.left() + chartWidth * product.currentPrice / maximumPrice
                                     : area.left() + 20.0;
            m_hitPoints.append(QPointF(hoverX, centerY));
            m_hitTexts.append(
                QStringLiteral("%1\n平台：%2\n当前价：%3\n目标价：%4\n状态：%5\n点击打开商品详情")
                    .arg(product.title.isEmpty() ? product.canonicalUrl : product.title,
                         platformName(product.platform),
                         product.currentPrice > 0.0
                             ? QStringLiteral("¥%1").arg(product.currentPrice, 0, 'f', 2)
                             : QStringLiteral("尚未读取"),
                         product.targetPrice > 0.0
                             ? QStringLiteral("¥%1").arg(product.targetPrice, 0, 'f', 2)
                             : QStringLiteral("未设置"),
                         product.lastError.isEmpty()
                             ? confidenceName(product.priceConfidence)
                             : QStringLiteral("读取失败：%1").arg(product.lastError)));
            m_hitColors.append(QColor(QStringLiteral("#50ddf4")));
        }
        return;
    }
    const QRectF area = QRectF(rect()).adjusted(68.0, 40.0, -18.0, -34.0);
    static const QVector<QColor> colors = {
        QColor(QStringLiteral("#50ddf4")), QColor(QStringLiteral("#b18aff")),
        QColor(QStringLiteral("#ffb56b")), QColor(QStringLiteral("#ff78a8")),
        QColor(QStringLiteral("#74e2b2")), QColor(QStringLiteral("#80aaff")),
    };

    painter.setPen(QPen(QColor(QStringLiteral("#203148")), 1.0));
    for (int line = 0; line <= 4; ++line)
    {
        const qreal y = area.top() + area.height() * line / 4.0;
        painter.drawLine(QPointF(area.left(), y), QPointF(area.right(), y));
    }

    double low = std::numeric_limits<double>::max();
    double high = std::numeric_limits<double>::lowest();
    qint64 firstTime = std::numeric_limits<qint64>::max();
    qint64 lastTime = std::numeric_limits<qint64>::lowest();
    qint64 latestObservedTime = std::numeric_limits<qint64>::lowest();
    bool hasPoints = false;
    bool hasForecast = false;
    if (m_showTrendSummary)
    {
        for (const RelativePriceTrendPoint& point : m_trendSummary.points)
        {
            const qint64 timestamp = QDateTime(point.date, QTime(12, 0)).toMSecsSinceEpoch();
            low = qMin(low, point.lowerQuartilePercent);
            high = qMax(high, point.upperQuartilePercent);
            firstTime = qMin(firstTime, timestamp);
            lastTime = qMax(lastTime, timestamp);
            latestObservedTime = qMax(latestObservedTime, timestamp);
            hasPoints = true;
        }
    }
    for (const PriceSeries& series : m_series)
    {
        for (const PricePoint& point : series.points)
        {
            low = qMin(low, point.price);
            high = qMax(high, point.price);
            firstTime = qMin(firstTime, point.checkedAt.toMSecsSinceEpoch());
            lastTime = qMax(lastTime, point.checkedAt.toMSecsSinceEpoch());
            latestObservedTime = qMax(latestObservedTime, point.checkedAt.toMSecsSinceEpoch());
            hasPoints = true;
        }
        if (series.forecast.available)
        {
            low = qMin(low, series.forecast.lowerPrice);
            high = qMax(high, series.forecast.upperPrice);
            lastTime = qMax(lastTime, series.forecast.forecastAt.toMSecsSinceEpoch());
            hasForecast = true;
        }
        if (series.targetPrice > 0.0)
        {
            low = qMin(low, series.targetPrice);
            high = qMax(high, series.targetPrice);
        }
    }

    if (!hasPoints)
    {
        painter.setPen(QColor(QStringLiteral("#8295ae")));
        painter.drawText(area, Qt::AlignCenter,
                         m_showTrendSummary
                             ? QStringLiteral("最近 30 天至少要有两次可信价格记录，才能计算整体趋势")
                             : QStringLiteral("完成商品首次检查后，价格轨迹会在这里展开"));
        return;
    }

    if (high - low < 0.01)
    {
        const double padding = m_showTrendSummary ? qMax(1.0, qAbs(high) * 0.05)
                                                  : qMax(0.5, high * 0.02);
        low = m_showTrendSummary ? low - padding : qMax(0.0, low - padding);
        high += padding;
    }

    for (int line = 0; line <= 4; ++line)
    {
        const double value = high - (high - low) * line / 4.0;
        const qreal y = area.top() + area.height() * line / 4.0;
        painter.setPen(QColor(QStringLiteral("#91a5bf")));
        painter.drawText(QRectF(3.0, y - 8.0, 60.0, 16.0), Qt::AlignRight | Qt::AlignVCenter,
                         m_showTrendSummary ? QStringLiteral("%1%").arg(value, 0, 'f', 1)
                                            : QStringLiteral("¥%1").arg(value, 0, 'f', 2));
    }

    const auto yForPrice = [&area, low, high](double price) -> qreal
    {
        return area.bottom() - area.height() * (price - low) / (high - low);
    };
    const auto xForTime = [&area, firstTime, lastTime](qint64 timestamp) -> qreal
    {
        if (lastTime > firstTime)
        {
            const qreal fraction = static_cast<qreal>(timestamp - firstTime) /
                                   static_cast<qreal>(lastTime - firstTime);
            return area.left() + area.width() * fraction;
        }
        return area.right();
    };
    const auto xForPoint = [&area, firstTime, lastTime, &xForTime](const PricePoint& point,
                                                                  int index, int count) -> qreal
    {
        if (lastTime > firstTime)
            return xForTime(point.checkedAt.toMSecsSinceEpoch());
        return area.left() + area.width() * index / qMax(1, count - 1);
    };

    if (hasForecast && lastTime > latestObservedTime)
    {
        const qreal forecastStartX = xForTime(latestObservedTime);
        painter.fillRect(QRectF(forecastStartX, area.top(), area.right() - forecastStartX,
                                area.height()),
                         QColor(79, 190, 220, 18));
    }

    const qint64 timeRange = lastTime - firstTime;
    const QString timeFormat = timeRange < 2LL * 24 * 60 * 60 * 1000
                                   ? QStringLiteral("HH:mm")
                                   : QStringLiteral("MM-dd");
    for (int tick = 0; tick <= 4; ++tick)
    {
        const qreal fraction = static_cast<qreal>(tick) / 4.0;
        const qint64 timestamp = firstTime + static_cast<qint64>(timeRange * fraction);
        const qreal x = xForTime(timestamp);
        painter.setPen(QPen(QColor(QStringLiteral("#1d2d43")), 1.0));
        painter.drawLine(QPointF(x, area.top()), QPointF(x, area.bottom()));
        painter.setPen(QColor(QStringLiteral("#8da1bc")));
        const QString tickLabel = hasForecast && tick == 4
                                      ? QStringLiteral("预测 +7日")
                                      : QDateTime::fromMSecsSinceEpoch(timestamp).toString(timeFormat);
        painter.drawText(QRectF(x - 42.0, area.bottom() + 7.0, 84.0, 18.0),
                         Qt::AlignHCenter | Qt::AlignVCenter, tickLabel);
    }

    if (hasForecast && lastTime > latestObservedTime)
    {
        const qreal forecastStartX = xForTime(latestObservedTime);
        QPen forecastDivider(QColor(QStringLiteral("#526d8d")), 1.0, Qt::DashLine);
        painter.setPen(forecastDivider);
        painter.drawLine(QPointF(forecastStartX, area.top()),
                         QPointF(forecastStartX, area.bottom()));
    }

    int legendX = static_cast<int>(area.left());
    if (m_showTrendSummary)
    {
        const QColor color(QStringLiteral("#50ddf4"));
        painter.setPen(QPen(color, 2.5));
        painter.drawLine(legendX, 17, legendX + 16, 17);
        painter.setPen(QColor(QStringLiteral("#b8c8dc")));
        painter.drawText(QPointF(legendX + 22, 21),
                         QStringLiteral("单品按最近 30 天首个可信日价归一化 · 中位数与 25–75% 范围 · %1 个商品")
                             .arg(m_trendSummary.productCount));
    }
    else
    {
        const int visibleLegendCount = qMin(5, m_series.size());
        for (int seriesIndex = 0; seriesIndex < visibleLegendCount; ++seriesIndex)
        {
            const PriceSeries& series = m_series.at(seriesIndex);
            const QColor color = colors.at(seriesIndex % colors.size());
            painter.setPen(QPen(color, 2.5));
            painter.drawLine(legendX, 17, legendX + 16, 17);
            const QString threshold = series.targetPrice > 0.0
                                          ? QStringLiteral("  阈值 ¥%1").arg(series.targetPrice, 0, 'f', 2)
                                          : QString{};
            const QString forecastLabel = series.forecast.available
                                              ? QStringLiteral("  7日 ¥%1")
                                                    .arg(series.forecast.expectedPrice, 0, 'f', 0)
                                              : QString{};
            const QString legend = series.label + threshold + forecastLabel;
            const QFontMetrics metrics(painter.font());
            const QString clipped = metrics.elidedText(legend, Qt::ElideRight, 230);
            painter.setPen(QColor(QStringLiteral("#b8c8dc")));
            painter.drawText(QPointF(legendX + 22, 21), clipped);
            legendX += 32 + metrics.horizontalAdvance(clipped);
            if (legendX > width() - 140)
                break;
        }
        if (m_series.size() > visibleLegendCount)
        {
            painter.setPen(QColor(QStringLiteral("#91a5bf")));
            painter.drawText(QPointF(legendX + 8, 21),
                             QStringLiteral("+%1 条曲线").arg(m_series.size() - visibleLegendCount));
        }
    }

    painter.save();
    painter.setOpacity(m_revealProgress);
    if (m_showTrendSummary && m_trendSummary.points.size() > 1)
    {
        QPainterPath band;
        for (int index = 0; index < m_trendSummary.points.size(); ++index)
        {
            const RelativePriceTrendPoint& point = m_trendSummary.points.at(index);
            const qint64 timestamp = QDateTime(point.date, QTime(12, 0)).toMSecsSinceEpoch();
            const QPointF upper(xForTime(timestamp), yForPrice(point.upperQuartilePercent));
            if (index == 0)
                band.moveTo(upper);
            else
                band.lineTo(upper);
        }
        for (int index = m_trendSummary.points.size() - 1; index >= 0; --index)
        {
            const RelativePriceTrendPoint& point = m_trendSummary.points.at(index);
            const qint64 timestamp = QDateTime(point.date, QTime(12, 0)).toMSecsSinceEpoch();
            band.lineTo(xForTime(timestamp), yForPrice(point.lowerQuartilePercent));
        }
        band.closeSubpath();
        painter.fillPath(band, QColor(80, 221, 244, 38));

        QPainterPath medianPath;
        for (int index = 0; index < m_trendSummary.points.size(); ++index)
        {
            const RelativePriceTrendPoint& point = m_trendSummary.points.at(index);
            const qint64 timestamp = QDateTime(point.date, QTime(12, 0)).toMSecsSinceEpoch();
            const QPointF position(xForTime(timestamp), yForPrice(point.medianChangePercent));
            if (index == 0)
                medianPath.moveTo(position);
            else
                medianPath.lineTo(position);
            m_hitPoints.append(position);
            m_hitTexts.append(
                QStringLiteral("%1\n参与商品 %2 件\n变化中位数 %3%\n25–75% 范围 %4% 至 %5%")
                    .arg(point.date.toString(QStringLiteral("yyyy-MM-dd")))
                    .arg(point.productCount)
                    .arg(point.medianChangePercent, 0, 'f', 2)
                    .arg(point.lowerQuartilePercent, 0, 'f', 2)
                    .arg(point.upperQuartilePercent, 0, 'f', 2));
            m_hitColors.append(QColor(QStringLiteral("#50ddf4")));
        }
        painter.setPen(QPen(QColor(QStringLiteral("#50ddf4")), 2.8));
        painter.drawPath(medianPath);
    }
    for (int seriesIndex = 0; seriesIndex < m_series.size(); ++seriesIndex)
    {
        const PriceSeries& series = m_series.at(seriesIndex);
        if (series.targetPrice <= 0.0 && !series.forecast.available)
            continue;
        const QColor color = colors.at(seriesIndex % colors.size());
        if (series.targetPrice > 0.0)
        {
            QPen thresholdPen(color, series.selected ? 1.7 : 1.2, Qt::DashLine);
            painter.setPen(thresholdPen);
            const qreal y = yForPrice(series.targetPrice);
            painter.drawLine(QPointF(area.left(), y), QPointF(area.right(), y));
        }
    }

    for (int seriesIndex = 0; seriesIndex < m_series.size(); ++seriesIndex)
    {
        const PriceSeries& series = m_series.at(seriesIndex);
        if (series.points.isEmpty())
            continue;
        const QColor color = colors.at(seriesIndex % colors.size());
        if (series.forecast.available)
        {
            const PricePoint& lastPoint = series.points.last();
            const QPointF start(xForPoint(lastPoint, series.points.size() - 1,
                                          series.points.size()),
                                yForPrice(lastPoint.price));
            const QPointF finish(xForTime(series.forecast.forecastAt.toMSecsSinceEpoch()),
                                 yForPrice(series.forecast.expectedPrice));
            const qreal lowY = yForPrice(series.forecast.lowerPrice);
            const qreal highY = yForPrice(series.forecast.upperPrice);
            QColor rangeColor = color;
            rangeColor.setAlpha(55);
            painter.fillRect(QRectF(finish.x() - 4.0, highY, 8.0,
                                    qMax<qreal>(2.0, lowY - highY)), rangeColor);
            painter.setPen(QPen(color, series.selected ? 2.4 : 1.6, Qt::DashLine));
            painter.drawLine(start, finish);
            painter.setBrush(QColor(QStringLiteral("#101a2a")));
            painter.setPen(QPen(color, 2.0));
            painter.drawEllipse(finish, 4.2, 4.2);
            m_hitPoints.append(finish);
            m_hitTexts.append(
                QStringLiteral("7日趋势参考\n%1\n估算 ¥%2\n波动带 ¥%3–%4\n样本 %5 天")
                    .arg(series.label)
                    .arg(series.forecast.expectedPrice, 0, 'f', 2)
                    .arg(series.forecast.lowerPrice, 0, 'f', 2)
                    .arg(series.forecast.upperPrice, 0, 'f', 2)
                    .arg(series.forecast.observedDays));
            m_hitColors.append(color);
        }
        QPainterPath path;
        for (int i = 0; i < series.points.size(); ++i)
        {
            const PricePoint& point = series.points.at(i);
            const qreal x = xForPoint(point, i, series.points.size());
            const qreal y = yForPrice(point.price);
            if (i == 0)
                path.moveTo(x, y);
            else
                path.lineTo(x, y);
        }
        painter.setBrush(Qt::NoBrush);
        painter.setPen(QPen(color, series.selected ? 2.6 : 1.8));
        painter.drawPath(path);
        painter.setPen(Qt::NoPen);
        painter.setBrush(color);
        for (int i = 0; i < series.points.size(); ++i)
        {
            const PricePoint& point = series.points.at(i);
            const QPointF position(xForPoint(point, i, series.points.size()),
                                   yForPrice(point.price));
            const qreal radius = m_series.size() > 8 ? 1.6 : (series.selected ? 3.4 : 2.8);
            if (m_series.size() <= 8)
                painter.drawEllipse(position, radius, radius);
            m_hitPoints.append(position);
            m_hitTexts.append(
                QStringLiteral("%1\n%2\n页面价格 ¥%3\n优惠券 ¥%4\n可信度 %5\n来源 %6")
                    .arg(series.label, point.checkedAt.toString(QStringLiteral("yyyy-MM-dd HH:mm")))
                    .arg(point.price, 0, 'f', 2)
                    .arg(point.coupon, 0, 'f', 2)
                    .arg(confidenceName(point.confidence),
                         point.source.isEmpty() ? QStringLiteral("未知") : point.source));
            m_hitColors.append(color);
        }
    }
    painter.restore();

    if (m_hoveredHit >= 0 && m_hoveredHit < m_hitPoints.size())
    {
        const QPointF hoverPoint = m_hitPoints.at(m_hoveredHit);
        painter.setPen(QPen(QColor(108, 226, 248, 190), 1.0, Qt::DashLine));
        painter.drawLine(QPointF(hoverPoint.x(), area.top()),
                         QPointF(hoverPoint.x(), area.bottom()));
        painter.drawLine(QPointF(area.left(), hoverPoint.y()), QPointF(area.right(), hoverPoint.y()));
        painter.setBrush(m_hitColors.at(m_hoveredHit));
        painter.setPen(QPen(QColor(QStringLiteral("#e9fbff")), 2.0));
        painter.drawEllipse(hoverPoint, 6.0, 6.0);
        const auto details = m_hitTexts.at(m_hoveredHit).split(QLatin1Char('\n'));
        const auto text = details.value(2);
        const int width = painter.fontMetrics().horizontalAdvance(text) + 14;
        const auto y = qBound(area.top(), hoverPoint.y() - 10, area.bottom() - 22);
        const QRectF chip(area.left() - 3, y, width, 22);
        painter.fillRect(chip, QColor(QStringLiteral("#293d56")));
        painter.setPen(QColor(QStringLiteral("#edf7ff")));
        painter.drawText(chip.adjusted(7, 0, -7, 0), Qt::AlignVCenter, text);
    }

}

auto PriceHistoryWidget::rankingRowAt(const QPointF& position) const -> int
{
    if (!m_showPriceRanking || m_priceRanking.isEmpty())
        return -1;
    const QRectF rows = QRectF(rect()).adjusted(14.0, 54.0, -14.0, -30.0);
    if (!rows.contains(position) || rows.height() <= 0.0)
        return -1;
    const int row = static_cast<int>((position.y() - rows.top()) * m_priceRanking.size() / rows.height());
    return row < m_priceRanking.size() ? row : -1;
}

auto PriceHistoryWidget::mouseReleaseEvent(QMouseEvent* event) -> void
{
    const int row = rankingRowAt(event->position());
    if (event->button() == Qt::LeftButton && row >= 0)
    {
        QToolTip::hideText();
        emit productDetailRequested(m_priceRanking.at(row).id);
        return;
    }
    QWidget::mouseReleaseEvent(event);
}

auto PriceHistoryWidget::mouseMoveEvent(QMouseEvent* event) -> void
{
    if (m_showPriceRanking)
    {
        const int row = rankingRowAt(event->position());
        if (row < 0)
        {
            unsetCursor();
            QToolTip::hideText();
        }
        else
        {
            setCursor(Qt::PointingHandCursor);
            if (row < m_hitTexts.size() && (m_hoveredHit != row || !QToolTip::isVisible()))
                QToolTip::showText(event->globalPosition().toPoint(), m_hitTexts.at(row), this);
        }
        m_hoveredHit = row;
        return;
    }
    const QPointF mouse = event->position();
    int nearestIndex = -1;
    qreal nearestDistanceSquared = 14.0 * 14.0;
    for (int index = 0; index < m_hitPoints.size(); ++index)
    {
        const QPointF delta = m_hitPoints.at(index) - mouse;
        const qreal distanceSquared = delta.x() * delta.x() + delta.y() * delta.y();
        if (distanceSquared <= nearestDistanceSquared)
        {
            nearestIndex = index;
            nearestDistanceSquared = distanceSquared;
        }
    }

    if (nearestIndex < 0)
    {
        if (m_hoveredHit >= 0)
        {
            m_hoveredHit = -1;
            QToolTip::hideText();
            update();
        }
        return;
    }

    const bool changed = nearestIndex != m_hoveredHit;
    m_hoveredHit = nearestIndex;
    if (changed || !QToolTip::isVisible())
    {
        QToolTip::showText(event->globalPosition().toPoint(), m_hitTexts.at(nearestIndex), this);
        update();
    }
}

auto PriceHistoryWidget::leaveEvent(QEvent* event) -> void
{
    unsetCursor();
    m_hoveredHit = -1;
    QToolTip::hideText();
    update();
    QWidget::leaveEvent(event);
}

MainWindow::MainWindow(SqliteStore* store, QWidget* parent)
    : QMainWindow(parent), m_store(store),
      m_browserProfile(new QWebEngineProfile(QStringLiteral("PriceMonitorAccount"), this)),
      m_fetcher(new PriceFetcher(m_browserProfile, this)),
      m_model(new ProductTableModel(this)), m_timer(new QTimer(this)),
      m_decorationTimer(new QTimer(this)),
      m_tray(new QSystemTrayIcon(this))
{
    const QString appDataDirectory =
        QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    const QString browserDataDirectory =
        QDir(appDataDirectory).filePath(QStringLiteral("browser-profile"));
    if (!QDir().mkpath(browserDataDirectory))
    {
        throw std::runtime_error("无法创建浏览器会话数据目录");
    }
    m_browserProfile->setPersistentStoragePath(browserDataDirectory);
    m_browserProfile->setCachePath(QDir(browserDataDirectory).filePath(QStringLiteral("cache")));
    m_browserProfile->setPersistentCookiesPolicy(QWebEngineProfile::ForcePersistentCookies);

    setWindowTitle(QStringLiteral("商品价格监控"));
    resize(1120, 680);
    setStyleSheet(QStringLiteral(
        "QMainWindow { background:#0a101c; }"
        "QWidget { color:#dce7f6; font-family:'Microsoft YaHei UI'; font-size:9pt; }"
        "QWidget#dashboardRoot { background:#0a101c; }"
        "QWidget#surfaceCard { background:#101a2a; border:1px solid #263750; border-radius:13px; }"
        "QLabel { background:transparent; }"
        "QLineEdit, QDoubleSpinBox, QSpinBox, QComboBox { background:#111d30; color:#e2edfc; "
        "border:1px solid #304560; border-radius:9px; padding:8px 11px; "
        "selection-background-color:#1b9bb0; selection-color:#f4fbff; min-height:22px; }"
        "QLineEdit:hover, QDoubleSpinBox:hover, QSpinBox:hover, QComboBox:hover { "
        "border-color:#4b7491; background:#14243a; }"
        "QLineEdit:focus, QDoubleSpinBox:focus, QSpinBox:focus, QComboBox:focus { "
        "border:1px solid #54d9f0; background:#14243a; }"
        "QLineEdit:disabled, QDoubleSpinBox:disabled, QSpinBox:disabled, QComboBox:disabled { "
        "color:#66768c; background:#0d1522; border-color:#202d40; }"
        "QComboBox::drop-down { border:0; width:28px; }"
        "QComboBox QAbstractItemView { background:#152238; color:#e2edfc; "
        "border:1px solid #385271; selection-background-color:#155b72; outline:0; padding:5px; }"
        "QAbstractSpinBox::up-button, QAbstractSpinBox::down-button { width:19px; "
        "background:#1a2a40; border:0; border-left:1px solid #304560; }"
        "QAbstractSpinBox::up-button:hover, QAbstractSpinBox::down-button:hover { background:#24425b; }"
        "QPushButton { background:#1a293d; color:#d8e7fa; border:1px solid #30455f; "
        "border-radius:9px; padding:8px 12px; font-weight:600; min-height:20px; }"
        "QPushButton:hover { background:#223852; border-color:#4c7a99; color:#f4fbff; }"
        "QPushButton:pressed { background:#142338; border-color:#58d7ef; padding-top:9px; }"
        "QPushButton:disabled { color:#65758a; background:#101927; border-color:#202d40; }"
        "QPushButton#addProductButton { background:#14677a; color:#e8fbff; "
        "border:1px solid #40bdd1; font-weight:700; padding-left:18px; padding-right:18px; }"
        "QPushButton#addProductButton:hover { background:#19849b; border-color:#7cecff; }"
        "QPushButton#monitorButton { background:#6045a5; color:#f7f1ff; border:1px solid #a68bea; "
        "font-weight:700; padding-left:15px; padding-right:15px; }"
        "QPushButton#monitorButton:hover { background:#7555c1; border-color:#c2aaff; }"
        "QPushButton#monitorButton[monitoring=\"true\"] { background:#14624f; color:#eafff6; "
        "border-color:#63e6b1; }"
        "QPushButton#monitorButton[monitoring=\"true\"]:hover { background:#19785f; border-color:#91ffd0; }"
        "QPushButton#compareButton { color:#78e6f7; background:#122638; border-color:#2b7587; }"
        "QPushButton#compareButton:hover { background:#17394b; border-color:#55d8ed; }"
        "QPushButton#checkButton, QPushButton#checkCheckedButton { "
        "color:#9beaf5; background:#132b3a; border-color:#2a6676; }"
        "QPushButton#checkButton:hover, QPushButton#checkCheckedButton:hover { "
        "background:#194052; border-color:#4fc9dd; }"
        "QPushButton#thresholdButton { color:#ffd18f; background:#30271c; border-color:#715834; }"
        "QPushButton#thresholdButton:hover { background:#463522; border-color:#bd8e4d; }"
        "QPushButton#accountButton { color:#b8cdff; background:#1a2440; border-color:#43598c; }"
        "QPushButton#accountButton:hover { background:#25345a; border-color:#738fe0; }"
        "QPushButton#toggleProductButton { color:#9ce9c7; background:#142c2a; border-color:#326b59; }"
        "QPushButton#toggleProductButton:hover { background:#1c4038; border-color:#59b993; }"
        "QPushButton#deleteButton { color:#ffacb7; background:#321e2a; border-color:#77404e; }"
        "QPushButton#deleteButton:hover { background:#492431; border-color:#d56a7b; }"
        "QPushButton#exportButton { color:#c6d3e5; background:#1b2738; border-color:#3a4d67; }"
        "QPushButton#saveComparisonButton { color:#d8c6ff; background:#28203e; border-color:#65518f; }"
        "QPushButton#saveComparisonButton:hover { background:#392b59; border-color:#9c81d8; }"
        "QTableView { background:#0d1726; alternate-background-color:#111e30; color:#d8e5f6; "
        "gridline-color:#1c2a3d; selection-background-color:#16465b; selection-color:#effcff; "
        "border:1px solid #263750; border-radius:10px; outline:0; }"
        "QTableView::item { padding:7px 6px; border:0; border-bottom:1px solid #1a2839; }"
        "QTableView::item:hover { background:#172a3c; }"
        "QTableView::item:selected { background:#153d50; color:#f0fcff; }"
        "QHeaderView::section { background:#15243a; color:#8fa8c6; padding:9px 6px; "
        "border:0; border-bottom:1px solid #2b405c; border-right:1px solid #202f44; font-weight:700; }"
        "QHeaderView::section:hover { color:#72e6f5; background:#1a2c44; }"
        "QMenuBar { background:#0d1523; color:#aebdd1; border-bottom:1px solid #1c2a3d; spacing:5px; }"
        "QMenuBar::item { background:transparent; padding:7px 12px; border-radius:7px; }"
        "QMenuBar::item:selected { color:#effcff; background:#192b40; }"
        "QMenu { background:#121e2e; color:#dce7f6; border:1px solid #344a65; padding:5px; }"
        "QMenu::item { padding:7px 25px; border-radius:5px; }"
        "QMenu::item:selected { background:#1c5367; color:#f0fcff; }"
        "QStatusBar { background:#0d1523; color:#8ca2be; border-top:1px solid #1c2a3d; }"
        "QStatusBar QLabel { color:#9bb0c9; padding-left:8px; }"
        "QStatusBar::item { border:0; }"
        "QSplitter::handle:vertical { background:#20344b; height:7px; margin:2px 12px; border-radius:3px; }"
        "QSplitter::handle:vertical:hover { background:#3e9bb0; }"
        "QToolTip { background:#15253a; color:#e4f0ff; border:1px solid #52728f; "
        "border-radius:6px; padding:6px 8px; }"
        "QDialog { background:#0f1928; }"
        "QDialogButtonBox QPushButton { min-width:88px; }"
        "QListWidget, QTableWidget { background:#0d1726; alternate-background-color:#111e30; "
        "color:#d8e5f6; border:1px solid #263750; border-radius:9px; outline:0; }"
        "QListWidget::item, QTableWidget::item { padding:7px; border-bottom:1px solid #1a2839; }"
        "QListWidget::item:selected, QTableWidget::item:selected { background:#16465b; color:#effcff; }"
        "QCheckBox { color:#d8e5f6; spacing:8px; }"
        "QCheckBox::indicator { width:17px; height:17px; border:1px solid #47617d; "
        "border-radius:5px; background:#111d30; }"
        "QCheckBox::indicator:hover { border-color:#54d9f0; }"
        "QCheckBox::indicator:checked { background:#15849a; border-color:#6ce8f6; }"
        "QScrollBar:vertical { background:#0d1726; width:10px; margin:3px; border-radius:5px; }"
        "QScrollBar::handle:vertical { background:#344a65; min-height:24px; border-radius:5px; }"
        "QScrollBar::handle:vertical:hover { background:#4e7a96; }"
        "QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical { height:0; }"
        "QScrollBar:horizontal { background:#0d1726; height:10px; margin:3px; border-radius:5px; }"
        "QScrollBar::handle:horizontal { background:#344a65; min-width:24px; border-radius:5px; }"
        "QScrollBar::handle:horizontal:hover { background:#4e7a96; }"
        "QScrollBar::add-line:horizontal, QScrollBar::sub-line:horizontal { width:0; }"));

    auto* root = new QWidget(this);
    root->setObjectName(QStringLiteral("dashboardRoot"));
    auto* layout = new QVBoxLayout(root);
    layout->setContentsMargins(14, 12, 14, 10);
    layout->setSpacing(9);
    layout->addWidget(new DashboardBannerWidget(m_decorationTimer, root));

    auto* addLayout = new QHBoxLayout;
    m_urlEdit = new QLineEdit(root);
    m_urlEdit->setPlaceholderText(QStringLiteral("粘贴商品链接"));
    m_urlEdit->setClearButtonEnabled(true);
    auto* addButton = new QPushButton(QStringLiteral("添加商品链接"), root);
    addButton->setObjectName(QStringLiteral("addProductButton"));
    auto* addGlow = new QGraphicsDropShadowEffect(addButton);
    addGlow->setBlurRadius(19.0);
    addGlow->setColor(QColor(45, 203, 230, 78));
    addGlow->setOffset(0.0, 0.0);
    addButton->setGraphicsEffect(addGlow);
    addLayout->addWidget(m_urlEdit, 1);
    addLayout->addWidget(addButton);
    layout->addLayout(addLayout);

    auto* productSearchLayout = new QHBoxLayout;
    auto* productSearchLabel = new QLabel(QStringLiteral("商品名搜索"), root);
    m_productSearchEdit = new QLineEdit(root);
    m_productSearchEdit->setObjectName(QStringLiteral("productSearchEdit"));
    m_productSearchEdit->setPlaceholderText(QStringLiteral("例如 RTX 5060"));
    m_productSearchEdit->setClearButtonEnabled(true);
    m_productSearchEdit->setToolTip(QStringLiteral("在所选平台的登录态搜索商品，并勾选具体型号后加入监控。"));
    m_productSearchPlatform = new QComboBox(root);
    m_productSearchPlatform->setObjectName(QStringLiteral("productSearchPlatform"));
    m_productSearchPlatform->addItem(QStringLiteral("京东"), static_cast<int>(Platform::Jd));
    m_productSearchPlatform->addItem(QStringLiteral("淘宝/天猫"), static_cast<int>(Platform::Taobao));
    m_productSearchPlatform->addItem(QStringLiteral("拼多多"), static_cast<int>(Platform::Pinduoduo));
    auto* productSearchButton = new QPushButton(QStringLiteral("搜索并选品"), root);
    productSearchButton->setObjectName(QStringLiteral("productSearchButton"));
    productSearchLayout->addWidget(productSearchLabel);
    productSearchLayout->addWidget(m_productSearchEdit, 1);
    productSearchLayout->addWidget(m_productSearchPlatform);
    productSearchLayout->addWidget(productSearchButton);
    layout->addLayout(productSearchLayout);

    auto* comparisonInfoLayout = new QHBoxLayout;
    m_groupEdit = new QLineEdit(root);
    m_groupEdit->setPlaceholderText(QStringLiteral("产品系列，如 RTX 5080"));
    m_groupEdit->setToolTip(QStringLiteral("同系列不同品牌/型号使用相同系列名"));
    m_modelNameEdit = new QLineEdit(root);
    m_modelNameEdit->setPlaceholderText(QStringLiteral("品牌和具体型号，如 TUF OC"));
    m_shopNameEdit = new QLineEdit(root);
    m_shopNameEdit->setPlaceholderText(QStringLiteral("店铺，如京东自营"));
    m_groupEdit->setMaximumWidth(200);
    m_modelNameEdit->setMaximumWidth(250);
    m_shopNameEdit->setMaximumWidth(190);
    m_targetPrice = new QDoubleSpinBox(root);
    m_targetPrice->setRange(0.0, 100000000.0);
    m_targetPrice->setDecimals(2);
    m_targetPrice->setSpecialValueText(QStringLiteral("不设阈值"));
    m_targetPrice->setPrefix(QStringLiteral("阈值 ¥"));
    m_targetPrice->setToolTip(QStringLiteral("价格跌到或低于该阈值时通知，0 表示不设置阈值"));
    auto* saveComparisonInfoButton = new QPushButton(QStringLiteral("保存到选中商品"), root);
    saveComparisonInfoButton->setObjectName(QStringLiteral("saveComparisonButton"));
    comparisonInfoLayout->addWidget(m_groupEdit);
    comparisonInfoLayout->addWidget(m_modelNameEdit);
    comparisonInfoLayout->addWidget(m_shopNameEdit);
    comparisonInfoLayout->addWidget(m_targetPrice);
    comparisonInfoLayout->addWidget(saveComparisonInfoButton);
    layout->addLayout(comparisonInfoLayout);

    auto* controls = new QHBoxLayout;
    auto* checkButton = new QPushButton(QStringLiteral("立即检查选中商品"), root);
    checkButton->setObjectName(QStringLiteral("checkButton"));
    auto* thresholdButton = new QPushButton(QStringLiteral("更新选中阈值"), root);
    thresholdButton->setObjectName(QStringLiteral("thresholdButton"));
    auto* accountButton = new QPushButton(QStringLiteral("账号网页/购物车"), root);
    accountButton->setObjectName(QStringLiteral("accountButton"));
    auto* deleteButton = new QPushButton(QStringLiteral("删除选中商品"), root);
    deleteButton->setToolTip(QStringLiteral("勾选一个或多个商品后删除，或直接删除当前选中行。"));
    deleteButton->setObjectName(QStringLiteral("deleteButton"));
    auto* exportButton = new QPushButton(QStringLiteral("导出历史 CSV"), root);
    exportButton->setObjectName(QStringLiteral("exportButton"));
    auto* toggleProductButton = new QPushButton(QStringLiteral("暂停/启用选中商品"), root);
    toggleProductButton->setObjectName(QStringLiteral("toggleProductButton"));
    m_interval = new QSpinBox(root);
    m_interval->setRange(5, 1440);
    QSettings applicationSettings;
    m_interval->setValue(applicationSettings.value(QStringLiteral("monitoring/intervalMinutes"), 30).toInt());
    m_interval->setSuffix(QStringLiteral(" 分钟"));
    m_monitorButton = new QPushButton(QStringLiteral("开始定时监控"), root);
    m_monitorButton->setObjectName(QStringLiteral("monitorButton"));
    auto* monitorGlow = new QGraphicsDropShadowEffect(m_monitorButton);
    monitorGlow->setBlurRadius(14.0);
    monitorGlow->setColor(QColor(156, 118, 255, 72));
    monitorGlow->setOffset(0.0, 0.0);
    m_monitorButton->setGraphicsEffect(monitorGlow);
    m_monitorGlowAnimation = new QPropertyAnimation(monitorGlow, "blurRadius", monitorGlow);
    m_monitorGlowAnimation->setDuration(1450);
    m_monitorGlowAnimation->setStartValue(12.0);
    m_monitorGlowAnimation->setEndValue(24.0);
    m_monitorGlowAnimation->setEasingCurve(QEasingCurve::InOutSine);
    m_monitorGlowAnimation->setLoopCount(-1);
    controls->addWidget(checkButton);
    controls->addWidget(thresholdButton);
    controls->addWidget(accountButton);
    controls->addWidget(toggleProductButton);
    controls->addWidget(deleteButton);
    controls->addWidget(exportButton);
    controls->addStretch();
    controls->addWidget(new QLabel(QStringLiteral("检查间隔"), root));
    controls->addWidget(m_interval);
    controls->addWidget(m_monitorButton);
    layout->addLayout(controls);

    auto* contentSplitter = new QSplitter(Qt::Vertical, root);
    contentSplitter->setHandleWidth(6);
    contentSplitter->setChildrenCollapsible(false);
    auto* tablePane = new QWidget(contentSplitter);
    tablePane->setObjectName(QStringLiteral("surfaceCard"));
    auto* tablePaneLayout = new QVBoxLayout(tablePane);
    tablePaneLayout->setContentsMargins(11, 9, 11, 10);
    tablePaneLayout->setSpacing(8);
    auto* tableHeader = new QHBoxLayout;
    auto* tableTitle = new QLabel(QStringLiteral("监控商品"), tablePane);
    tableTitle->setStyleSheet(QStringLiteral("font-size:11pt; font-weight:700; color:#e3efff;"));
    auto* compareButton = new QPushButton(QStringLiteral("系列/型号比价"), tablePane);
    compareButton->setObjectName(QStringLiteral("compareButton"));
    auto* selectVisibleButton = new QPushButton(QStringLiteral("全选当前列表"), tablePane);
    selectVisibleButton->setToolTip(QStringLiteral("勾选搜索结果中的全部商品。"));
    auto* clearCheckedButton = new QPushButton(QStringLiteral("清空勾选"), tablePane);
    clearCheckedButton->setToolTip(QStringLiteral("取消所有勾选，包括被搜索筛选隐藏的商品。"));
    auto* checkCheckedButton = new QPushButton(QStringLiteral("立即检查勾选商品"), tablePane);
    checkCheckedButton->setObjectName(QStringLiteral("checkCheckedButton"));
    checkCheckedButton->setToolTip(QStringLiteral("逐个检查当前列表中已勾选且启用监控的商品。"));
    m_searchEdit = new QLineEdit(tablePane);
    m_searchEdit->setObjectName(QStringLiteral("monitorListSearch"));
    m_searchEdit->setClearButtonEnabled(true);
    m_searchEdit->setPlaceholderText(QStringLiteral("搜索标题、系列、型号、店铺或平台"));
    m_searchEdit->setMaximumWidth(390);
    tableHeader->addWidget(tableTitle);
    tableHeader->addWidget(compareButton);
    tableHeader->addWidget(selectVisibleButton);
    tableHeader->addWidget(clearCheckedButton);
    tableHeader->addWidget(checkCheckedButton);
    tableHeader->addStretch();
    tableHeader->addWidget(m_searchEdit);
    tablePaneLayout->addLayout(tableHeader);

    m_proxyModel = new QSortFilterProxyModel(this);
    m_proxyModel->setSourceModel(m_model);
    m_proxyModel->setFilterKeyColumn(-1);
    m_proxyModel->setFilterCaseSensitivity(Qt::CaseInsensitive);
    m_proxyModel->setDynamicSortFilter(true);
    m_table = new QTableView(tablePane);
    m_table->setModel(m_proxyModel);
    m_table->setAlternatingRowColors(true);
    m_table->setShowGrid(false);
    m_table->setMouseTracking(true);
    m_table->setSelectionBehavior(QAbstractItemView::SelectRows);
    m_table->setSelectionMode(QAbstractItemView::SingleSelection);
    m_table->verticalHeader()->setVisible(false);
    m_table->verticalHeader()->setDefaultSectionSize(38);
    m_table->horizontalHeader()->setMinimumHeight(36);
    m_table->horizontalHeader()->setSectionResizeMode(0, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
    m_table->horizontalHeader()->setSectionResizeMode(2, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(3, QHeaderView::ResizeToContents);
    m_table->horizontalHeader()->setSectionResizeMode(4, QHeaderView::ResizeToContents);
    for (int column = 5; column < 10; ++column)
        m_table->horizontalHeader()->setSectionResizeMode(column, QHeaderView::ResizeToContents);
    tablePaneLayout->addWidget(m_table, 1);
    tablePane->setMinimumHeight(150);

    auto* historyPane = new QWidget(contentSplitter);
    historyPane->setObjectName(QStringLiteral("surfaceCard"));
    auto* historyPaneLayout = new QVBoxLayout(historyPane);
    historyPaneLayout->setContentsMargins(11, 8, 11, 9);
    historyPaneLayout->setSpacing(5);
    auto* historyHeader = new QHBoxLayout;
    auto* historyTitle = new QLabel(QStringLiteral("商品价格图表与趋势"), historyPane);
    historyTitle->setStyleSheet(
        QStringLiteral("font-size:11pt; font-weight:700; color:#e3efff; padding-top:3px;"));
    m_forecastSummary = new QLabel(QStringLiteral("7日趋势参考 · 有效历史不足"), historyPane);
    m_forecastSummary->setStyleSheet(
        QStringLiteral("color:#70e0ef; background:#122638; border:1px solid #2d5b70; "
                       "border-radius:8px; font-weight:600; padding:5px 9px;"));
    m_forecastSummary->setToolTip(QStringLiteral(
        "按最近30天的每日中位价计算稳健趋势，至少需要7个不同日期且跨度达到6天。"
        "区间表示历史残差波动，不是统计置信区间。当前不纳入优惠券或外部市场数据。"));
    m_historyModelFilter = new QComboBox(historyPane);
    m_historyModelFilter->setMinimumWidth(250);
    historyHeader->addWidget(historyTitle);
    historyHeader->addWidget(m_forecastSummary);
    historyHeader->addStretch();
    historyHeader->addWidget(new QLabel(QStringLiteral("显示范围"), historyPane));
    historyHeader->addWidget(m_historyModelFilter);
    historyPaneLayout->addLayout(historyHeader);
    m_history = new PriceHistoryWidget;
    m_historyScrollArea = new QScrollArea(historyPane);
    m_historyScrollArea->setWidgetResizable(true);
    m_historyScrollArea->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    m_historyScrollArea->setStyleSheet(QStringLiteral("QScrollArea { border:0; background:transparent; }"));
    m_historyScrollArea->setWidget(m_history);
    historyPaneLayout->addWidget(m_historyScrollArea, 1);
    connect(m_history, &PriceHistoryWidget::productDetailRequested, this, [this](int productId)
    {
        for (int row = 0; row < m_model->rowCount(); ++row)
        {
            const ProductRecord product = m_model->at(row);
            if (product.id != productId)
                continue;
            if (!parseProductUrl(product.canonicalUrl).success)
            {
                QMessageBox::information(this, QStringLiteral("无法打开商品详情"),
                                         QStringLiteral("这条记录没有可用的商品详情链接。"));
                return;
            }
            openAccountBrowser(product);
            return;
        }
    });
    historyPane->setMinimumHeight(220);

    contentSplitter->addWidget(tablePane);
    contentSplitter->addWidget(historyPane);
    contentSplitter->setStretchFactor(0, 3);
    contentSplitter->setStretchFactor(1, 2);
    contentSplitter->setSizes({250, 210});
    layout->addWidget(contentSplitter, 1);
    setCentralWidget(root);

    m_status = new QLabel(QStringLiteral("就绪"), this);
    statusBar()->addWidget(m_status);
    m_tray->setIcon(style()->standardIcon(QStyle::SP_MessageBoxInformation));

    auto* dataMenu = menuBar()->addMenu(QStringLiteral("比价与数据"));
    QAction* compareAction = dataMenu->addAction(QStringLiteral("系列/型号比价"));
    QAction* productSettingsAction = dataMenu->addAction(QStringLiteral("选中商品提醒设置"));
    QAction* alertHistoryAction = dataMenu->addAction(QStringLiteral("价格提醒记录"));
    dataMenu->addSeparator();
    QAction* exportBackupAction = dataMenu->addAction(QStringLiteral("导出迁移备份…"));
    QAction* mergeBackupAction = dataMenu->addAction(QStringLiteral("合并迁移备份…"));
    m_autoStartAction = dataMenu->addAction(QStringLiteral("登录 Windows 后启动并监控"));
    m_autoStartAction->setCheckable(true);
#ifdef Q_OS_WIN
    QSettings startupSettings(
        QStringLiteral("HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Run"),
        QSettings::NativeFormat);
    m_autoStartAction->setChecked(startupSettings.contains(QStringLiteral("PriceMonitor")));
#else
    m_autoStartAction->setEnabled(false);
    m_autoStartAction->setToolTip(QStringLiteral("此选项目前支持 Windows"));
#endif

    m_trayMenu = new QMenu(this);
    QAction* showAction = m_trayMenu->addAction(QStringLiteral("打开价格监控"));
    m_trayMonitorAction = m_trayMenu->addAction(QStringLiteral("暂停定时监控"));
    m_trayMenu->addSeparator();
    QAction* trayAlertsAction = m_trayMenu->addAction(QStringLiteral("查看价格提醒"));
    QAction* quitAction = m_trayMenu->addAction(QStringLiteral("退出程序"));
    m_tray->setContextMenu(m_trayMenu);
    m_tray->setToolTip(QStringLiteral("商品价格监控"));
    if (QSystemTrayIcon::isSystemTrayAvailable())
        m_tray->show();

    m_model->setProducts(m_store->loadProducts());
    connect(addButton, &QPushButton::clicked, this, [this] { addProduct(); });
    connect(m_urlEdit, &QLineEdit::returnPressed, this, [this] { addProduct(); });
    connect(productSearchButton, &QPushButton::clicked, this,
            [this] { searchProductsByName(); });
    connect(m_productSearchEdit, &QLineEdit::returnPressed, this,
            [this] { searchProductsByName(); });
    connect(saveComparisonInfoButton, &QPushButton::clicked, this,
            [this] { updateSelectedComparisonInfo(); });
    connect(checkButton, &QPushButton::clicked, this, [this] { checkSelected(); });
    connect(checkCheckedButton, &QPushButton::clicked, this, [this] { checkCheckedProducts(); });
    connect(thresholdButton, &QPushButton::clicked, this,
            [this] { updateSelectedThreshold(); });
    connect(accountButton, &QPushButton::clicked, this,
            [this] { openAccountBrowser(selectedProduct()); });
    connect(exportButton, &QPushButton::clicked, this, [this] { exportHistoryCsv(); });
    connect(toggleProductButton, &QPushButton::clicked, this,
            [this] { toggleSelectedProduct(); });
    connect(compareButton, &QPushButton::clicked, this, [this] { showComparison(); });
    connect(compareAction, &QAction::triggered, this, [this] { showComparison(); });
    connect(productSettingsAction, &QAction::triggered, this,
            [this] { configureSelectedProduct(); });
    connect(alertHistoryAction, &QAction::triggered, this,
            [this] { showAlertHistory(); });
    connect(trayAlertsAction, &QAction::triggered, this,
            [this] { showAlertHistory(); });
    connect(exportBackupAction, &QAction::triggered, this,
            [this] { exportPortableBackup(); });
    connect(mergeBackupAction, &QAction::triggered, this,
            [this] { mergePortableBackup(); });
    connect(m_autoStartAction, &QAction::toggled, this,
            [this](bool enabled) { setAutoStart(enabled); });
    connect(showAction, &QAction::triggered, this,
            [this] { showNormal(); raise(); activateWindow(); });
    connect(m_trayMonitorAction, &QAction::triggered, this, [this]
    {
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
        updateTrayMonitorAction();
    });
    connect(quitAction, &QAction::triggered, qApp, &QApplication::quit);
    connect(m_searchEdit, &QLineEdit::textChanged, this,
            [this](const QString& text)
            {
                m_proxyModel->setFilterRegularExpression(
                    QRegularExpression(QRegularExpression::escape(text),
                                       QRegularExpression::CaseInsensitiveOption));
            });
    connect(selectVisibleButton, &QPushButton::clicked, this, [this]
    {
        const int count = m_proxyModel->rowCount();
        for (int row = 0; row < count; ++row)
            m_proxyModel->setData(m_proxyModel->index(row, 0), Qt::Checked, Qt::CheckStateRole);
        m_status->setText(QStringLiteral("已勾选当前列表的 %1 个商品").arg(count));
    });
    connect(clearCheckedButton, &QPushButton::clicked, this, [this]
    {
        for (int row = 0; row < m_model->rowCount(); ++row)
            m_model->setData(m_model->index(row, 0), Qt::Unchecked, Qt::CheckStateRole);
        m_status->setText(QStringLiteral("已清空商品勾选"));
    });
    connect(deleteButton, &QPushButton::clicked, this, [this] {
        QVector<ProductRecord> selectedProducts = checkedVisibleProducts();
        if (selectedProducts.isEmpty() && selectedProduct().id > 0)
            selectedProducts.append(selectedProduct());
        if (selectedProducts.isEmpty())
        {
            m_status->setText(QStringLiteral("请先勾选商品，或选中要删除的商品行。"));
            return;
        }
        QStringList titles;
        for (const ProductRecord& product : selectedProducts)
            titles.append(product.title.isEmpty() ? product.canonicalUrl : product.title);
        QString prompt = QStringLiteral("是否确认删除以下 %1 个商品及其价格历史和提醒记录？\n\n%2")
                             .arg(selectedProducts.size()).arg(titles.mid(0, 5).join(QLatin1Char('\n')));
        if (titles.size() > 5)
            prompt += QStringLiteral("\n其余 %1 个商品可展开详情查看。").arg(titles.size() - 5);
        QMessageBox confirmation(QMessageBox::Question, QStringLiteral("确认删除商品"), prompt,
                                 QMessageBox::Yes | QMessageBox::Cancel, this);
        confirmation.setTextFormat(Qt::PlainText);
        confirmation.button(QMessageBox::Yes)->setText(QStringLiteral("确认删除"));
        confirmation.button(QMessageBox::Cancel)->setText(QStringLiteral("取消"));
        confirmation.setDefaultButton(QMessageBox::Cancel);
        confirmation.setEscapeButton(QMessageBox::Cancel);
        confirmation.setDetailedText(titles.join(QLatin1Char('\n')));
        if (confirmation.exec() != QMessageBox::Yes)
            return;

        int removedCount = 0;
        QStringList errors;
        for (const ProductRecord& product : selectedProducts)
        {
            try
            {
                m_store->removeProduct(product.id);
            }
            catch (const std::exception& error)
            {
                errors.append(QString::fromUtf8(error.what()));
                continue;
            }
            m_fetcher->cancelProduct(product.id);
            for (int row = 0; row < m_model->rowCount(); ++row)
            {
                if (m_model->at(row).id == product.id)
                {
                    m_model->remove(row);
                    break;
                }
            }
            ++removedCount;
        }
        if (m_proxyModel->rowCount() > 0)
        {
            m_table->selectRow(0);
            m_table->setCurrentIndex(m_proxyModel->index(0, 0));
        }
        else
        {
            m_history->setSeries({});
            m_forecastSummary->setText(QStringLiteral("7日趋势参考 · 有效历史不足"));
        }
        m_status->setText(QStringLiteral("已删除 %1 个商品").arg(removedCount));
        if (!errors.isEmpty())
            QMessageBox::warning(this, QStringLiteral("部分商品删除失败"),
                                 QStringLiteral("已删除 %1 个，失败 %2 个。\n%3")
                                     .arg(removedCount).arg(errors.size()).arg(errors.first()));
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
        updateTrayMonitorAction();
    });
    connect(m_interval, &QSpinBox::valueChanged, this, [this] {
        QSettings().setValue(QStringLiteral("monitoring/intervalMinutes"), m_interval->value());
        if (m_timer->isActive())
            updateTimer();
    });
    connect(m_timer, &QTimer::timeout, this, [this] { checkAll(); });
    connect(m_table->selectionModel(), &QItemSelectionModel::currentRowChanged, this,
            [this](const QModelIndex& current)
            {
                if (!current.isValid())
                {
                    m_history->setSeries({});
                    return;
                }
                const QModelIndex sourceIndex = m_proxyModel->mapToSource(current);
                const ProductRecord product = m_model->at(sourceIndex.row());
                m_targetPrice->setValue(product.targetPrice);
                m_groupEdit->setText(product.comparisonGroup);
                m_modelNameEdit->setText(product.comparisonModel);
                m_shopNameEdit->setText(product.shopName);
                updateHistory(product, true);
            });
    connect(m_historyModelFilter, &QComboBox::currentIndexChanged, this,
            [this](int)
            {
                const ProductRecord product = selectedProduct();
                if (product.id > 0)
                    updateHistory(product);
            });
    connect(m_fetcher, &PriceFetcher::checkStateChanged, m_model, &ProductTableModel::setCheckState);
    connect(m_fetcher, &PriceFetcher::finished, this,
            [this](int productId, PriceResult result) { handlePrice(productId, std::move(result)); });
    connect(m_fetcher, &PriceFetcher::retrying, this,
            [this](int productId, int attempt, const QString& error)
            {
                m_status->setText(QStringLiteral("商品 %1 检查失败，%2 秒后重试（第 %3 次）：%4")
                                      .arg(productId)
                                      .arg(attempt == 1 ? 2 : 7)
                                      .arg(attempt)
                                      .arg(error));
            });
    connect(m_tray, &QSystemTrayIcon::activated, this,
            [this](QSystemTrayIcon::ActivationReason reason)
            {
                if (reason == QSystemTrayIcon::DoubleClick)
                {
                    showNormal();
                    raise();
                    activateWindow();
                }
            });

    if (m_autoStartAction->isChecked())
    {
        updateTimer();
        m_timer->start();
        m_monitorButton->setText(QStringLiteral("暂停定时监控"));
        m_status->setText(QStringLiteral("登录 Windows 后自动监控已启用"));
        QTimer::singleShot(0, this, [this] { checkAll(); });
    }
    updateTrayMonitorAction();
}

MainWindow::~MainWindow()
{
    m_timer->stop();
    if (m_fetcher)
    {
        m_fetcher->cancelAll();
        delete m_fetcher;
        m_fetcher = nullptr;
    }
    delete m_browserProfile;
    m_browserProfile = nullptr;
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
    product.comparisonGroup = m_groupEdit->text().trimmed();
    product.comparisonModel = m_modelNameEdit->text().trimmed();
    product.shopName = m_shopNameEdit->text().trimmed();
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
    m_searchEdit->clear();
    const int row = m_model->rowCount() - 1;
    const QModelIndex visibleIndex = m_proxyModel->mapFromSource(m_model->index(row, 0));
    m_table->selectRow(visibleIndex.row());
    m_table->setCurrentIndex(visibleIndex);
    m_urlEdit->clear();
    m_status->setText(QStringLiteral("已添加 %1，正在读取价格…").arg(platformName(product.platform)));
    m_fetcher->fetch(product);
}

auto MainWindow::searchProductsByName() -> void
{
    const Platform platform = static_cast<Platform>(m_productSearchPlatform->currentData().toInt());
    const QString keyword = m_productSearchEdit->text().trimmed();
    const QUrl searchUrl = productSearchUrl(platform, keyword);
    if (!searchUrl.isValid())
    {
        m_status->setText(keyword.isEmpty()
                              ? QStringLiteral("请先输入商品名称")
                              : QStringLiteral("当前平台暂不支持关键词搜索"));
        m_productSearchEdit->setFocus();
        return;
    }

    m_status->setText(QStringLiteral("正在打开 %1 的“%2”搜索结果…")
                          .arg(platformName(platform), keyword));
    openAccountBrowser({}, platform, searchUrl, true);
}

auto MainWindow::addProductsToMonitor(QVector<ProductRecord> products,
                                      QWidget* feedbackParent) -> QString
{
    if (products.isEmpty())
        return QStringLiteral("请先勾选要加入监控的商品。");

    QString comparisonGroup = m_groupEdit->text().trimmed();
    if (products.size() > 1 && comparisonGroup.isEmpty())
    {
        bool accepted = false;
        comparisonGroup = QInputDialog::getText(
            feedbackParent, QStringLiteral("设置产品系列"),
            QStringLiteral("为这批商品填写共同系列，例如 RTX 5080"),
            QLineEdit::Normal, {}, &accepted).trimmed();
        if (!accepted)
            return QStringLiteral("已取消本次导入。");
        m_groupEdit->setText(comparisonGroup);
    }

    m_searchEdit->clear();
    int addedCount = 0;
    int duplicateCount = 0;
    int failedCount = 0;
    int lastAddedRow = -1;
    QString firstError;
    QSet<QString> existingUrls;
    for (int row = 0; row < m_model->rowCount(); ++row)
        existingUrls.insert(m_model->at(row).canonicalUrl);
    for (ProductRecord& product : products)
    {
        const auto parsed = parseProductUrl(product.canonicalUrl);
        if (!parsed.success || parsed.product.productId.isEmpty())
        {
            ++failedCount;
            if (firstError.isEmpty())
                firstError = QStringLiteral("链接未指向具体商品详情页，请重新选品。");
            continue;
        }
        product.originalUrl = parsed.product.originalUrl;
        product.canonicalUrl = parsed.product.canonicalUrl;
        product.platform = parsed.product.platform;
        product.productId = parsed.product.productId;
        product.skuId = parsed.product.skuId;
        if (existingUrls.contains(product.canonicalUrl))
        {
            ++duplicateCount;
            continue;
        }
        product.comparisonGroup = comparisonGroup;
        if (products.size() == 1)
        {
            product.comparisonModel = m_modelNameEdit->text().trimmed();
            product.shopName = m_shopNameEdit->text().trimmed();
            product.targetPrice = m_targetPrice->value();
        }

        try
        {
            product.id = m_store->addProduct(product);
        }
        catch (const std::exception& error)
        {
            ++failedCount;
            if (firstError.isEmpty())
                firstError = QString::fromUtf8(error.what());
            continue;
        }

        m_model->append(product);
        existingUrls.insert(product.canonicalUrl);
        lastAddedRow = m_model->rowCount() - 1;
        ++addedCount;
        m_fetcher->fetch(product);
    }

    if (lastAddedRow >= 0)
    {
        const QModelIndex visibleIndex =
            m_proxyModel->mapFromSource(m_model->index(lastAddedRow, 0));
        if (visibleIndex.isValid())
        {
            m_table->selectRow(visibleIndex.row());
            m_table->setCurrentIndex(visibleIndex);
        }
    }

    QString status = QStringLiteral("新增 %1 个，已在监控中 %2 个，添加失败 %3 个。")
                         .arg(addedCount).arg(duplicateCount).arg(failedCount);
    if (!firstError.isEmpty())
        status += QLatin1Char('\n') + firstError;
    if (addedCount > 0)
        status += QStringLiteral("\n已保存到主界面。点击“返回监控列表”后开始逐个读取价格。");
    m_status->setText(status);
    return status;
}

auto MainWindow::updateSelectedComparisonInfo() -> void
{
    ProductRecord product = selectedProduct();
    if (product.id <= 0)
    {
        m_status->setText(QStringLiteral("请先选择一个商品，再保存系列、型号和店铺"));
        return;
    }

    product.comparisonGroup = m_groupEdit->text().trimmed();
    product.comparisonModel = m_modelNameEdit->text().trimmed();
    product.shopName = m_shopNameEdit->text().trimmed();
    try
    {
        m_store->updateProductComparisonInfo(product);
    }
    catch (const std::exception& error)
    {
        m_status->setText(QStringLiteral("保存商品分类失败：%1")
                              .arg(QString::fromLocal8Bit(error.what())));
        return;
    }

    m_model->setProducts(m_store->loadProducts());
    m_searchEdit->clear();
    for (int row = 0; row < m_model->rowCount(); ++row)
    {
        if (m_model->at(row).id == product.id)
        {
            const QModelIndex visibleIndex =
                m_proxyModel->mapFromSource(m_model->index(row, 0));
            m_table->selectRow(visibleIndex.row());
            m_table->setCurrentIndex(visibleIndex);
            break;
        }
    }
    updateHistory(product, true);
    m_status->setText(QStringLiteral("已保存产品系列、具体型号和店铺信息"));
}

auto MainWindow::exportHistoryCsv() -> void
{
    if (QMessageBox::warning(
            this, QStringLiteral("导出明文价格历史"),
            QStringLiteral("CSV 会包含商品标题、店铺和价格记录，文件不加密。请保存到可信位置。继续吗？"),
            QMessageBox::Save | QMessageBox::Cancel, QMessageBox::Cancel) != QMessageBox::Save)
    {
        return;
    }

    const QString defaultName = QStringLiteral("price-history-%1.csv")
                                    .arg(QDate::currentDate().toString(QStringLiteral("yyyy-MM-dd")));
    const QString path = QFileDialog::getSaveFileName(
        this, QStringLiteral("导出价格历史"), defaultName,
        QStringLiteral("CSV 文件 (*.csv);;所有文件 (*.*)"));
    if (path.isEmpty())
        return;

    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text))
    {
        m_status->setText(QStringLiteral("无法创建 CSV 文件：%1").arg(file.errorString()));
        return;
    }

    QTextStream stream(&file);
    stream.setEncoding(QStringConverter::Utf8);
    stream << QChar(0xfeff);
    stream << csvRow({QStringLiteral("商品编号"), QStringLiteral("平台"),
                      QStringLiteral("产品系列"), QStringLiteral("具体型号"),
                      QStringLiteral("店铺"), QStringLiteral("商品标题"),
                      QStringLiteral("采集时间"), QStringLiteral("页面价格"),
                      QStringLiteral("优惠券"), QStringLiteral("可信度"),
                      QStringLiteral("价格来源")}) << QStringLiteral("\r\n");

    int exportedPoints = 0;
    for (const ProductRecord& product : m_store->loadProducts())
    {
        const QVector<PricePoint> points = m_store->loadPriceHistory(product.id);
        for (const PricePoint& point : points)
        {
            stream << csvRow({QString::number(product.id), platformName(product.platform),
                              product.comparisonGroup, product.comparisonModel, product.shopName,
                              product.title, point.checkedAt.toString(Qt::ISODate),
                              QString::number(point.price, 'f', 2),
                              QString::number(point.coupon, 'f', 2),
                              confidenceName(point.confidence), point.source})
                   << QStringLiteral("\r\n");
            ++exportedPoints;
        }
    }
    stream.flush();
    if (stream.status() != QTextStream::Ok || !file.commit())
    {
        m_status->setText(QStringLiteral("导出 CSV 失败：%1").arg(file.errorString()));
        return;
    }
    m_status->setText(QStringLiteral("已导出 %1 条价格历史").arg(exportedPoints));
}

auto MainWindow::updateSelectedThreshold() -> void
{
    const ProductRecord selected = selectedProduct();
    if (selected.id <= 0)
    {
        m_status->setText(QStringLiteral("请先选择一个商品"));
        return;
    }

    try
    {
        m_store->updateTargetPrice(selected.id, m_targetPrice->value());
    }
    catch (const std::exception& error)
    {
        m_status->setText(QStringLiteral("更新阈值失败：%1").arg(QString::fromLocal8Bit(error.what())));
        return;
    }

    const QVector<ProductRecord> products = m_store->loadProducts();
    for (const ProductRecord& product : products)
    {
        if (product.id == selected.id)
        {
            m_model->update(product);
            updateHistory(product);
            m_status->setText(product.targetPrice > 0.0
                                  ? QStringLiteral("已更新阈值 ¥%1")
                                        .arg(product.targetPrice, 0, 'f', 2)
                                  : QStringLiteral("已关闭价格阈值"));
            if (product.priceConfidence >= PriceConfidence::Medium && product.targetPrice > 0.0 &&
                product.currentPrice >= 0.0 &&
                product.currentPrice <= product.targetPrice)
            {
                const QString message = QStringLiteral("%1 当前 ¥%2，阈值 ¥%3")
                                            .arg(product.title.isEmpty() ? product.canonicalUrl : product.title)
                                            .arg(product.currentPrice, 0, 'f', 2)
                                            .arg(product.targetPrice, 0, 'f', 2);
                m_store->addPriceAlert(product.id, QStringLiteral("固定目标价"), message,
                                       product.currentPrice, QDateTime::currentDateTime());
                m_tray->show();
                m_tray->showMessage(
                    QStringLiteral("价格已低于阈值"),
                    message,
                    QSystemTrayIcon::Information, 8000);
            }
            return;
        }
    }
}

auto MainWindow::openAccountBrowser(const ProductRecord& product, Platform platform, const QUrl& url,
                                   bool collectSearch) -> void
{
    m_fetcher->setPaused(true);
    AccountBrowserDialog dialog(
        m_browserProfile, product,
        [this](QVector<ProductRecord> products, QWidget* feedbackParent)
        { return addProductsToMonitor(std::move(products), feedbackParent); },
        this, platform, url, collectSearch);
    dialog.exec();
    m_fetcher->setPaused(false);
}

auto MainWindow::toggleSelectedProduct() -> void
{
    const ProductRecord selected = selectedProduct();
    if (selected.id <= 0)
    {
        m_status->setText(QStringLiteral("请先选择一个商品"));
        return;
    }
    try
    {
        m_store->setProductEnabled(selected.id, !selected.enabled);
        if (selected.enabled)
            m_fetcher->cancelProduct(selected.id);
        for (const ProductRecord& product : m_store->loadProducts())
        {
            if (product.id == selected.id)
            {
                m_model->update(product);
                m_status->setText(product.enabled ? QStringLiteral("已启用该商品监控")
                                                 : QStringLiteral("已暂停该商品监控"));
                return;
            }
        }
    }
    catch (const std::exception& error)
    {
        m_status->setText(QStringLiteral("更新商品状态失败：%1")
                              .arg(QString::fromLocal8Bit(error.what())));
    }
}

auto MainWindow::configureSelectedProduct() -> void
{
    const ProductRecord product = selectedProduct();
    if (product.id <= 0)
    {
        m_status->setText(QStringLiteral("请先选择一个商品"));
        return;
    }

    QDialog dialog(this);
    dialog.setWindowTitle(QStringLiteral("商品价格提醒"));
    auto* layout = new QVBoxLayout(&dialog);
    auto* note = new QLabel(
        QStringLiteral("提醒只使用可信度为一般或较可信的采样。30 天统计按商品独立计算。"),
        &dialog);
    note->setWordWrap(true);
    layout->addWidget(note);

    auto* fixedThreshold = new QDoubleSpinBox(&dialog);
    fixedThreshold->setRange(0.0, 100000000.0);
    fixedThreshold->setDecimals(2);
    fixedThreshold->setSpecialValueText(QStringLiteral("关闭"));
    fixedThreshold->setValue(product.targetPrice);
    auto* lowestCheck = new QCheckBox(QStringLiteral("达到近 30 天新低时提醒"), &dialog);
    lowestCheck->setChecked(product.alertOn30DayLow);
    auto* dropPercent = new QDoubleSpinBox(&dialog);
    dropPercent->setRange(0.0, 80.0);
    dropPercent->setDecimals(1);
    dropPercent->setSuffix(QStringLiteral("%"));
    dropPercent->setValue(product.alertDropPercent);
    auto* dropRow = new QHBoxLayout;
    dropRow->addWidget(new QLabel(QStringLiteral("低于 30 天均价"), &dialog));
    dropRow->addWidget(dropPercent);
    auto* description = new QLabel(
        QStringLiteral("百分比设为 0 可关闭该规则。30 天样本少于 2 条时不触发统计提醒。"),
        &dialog);
    description->setWordWrap(true);
    layout->addWidget(new QLabel(QStringLiteral("固定目标价（¥，0 表示关闭）"), &dialog));
    layout->addWidget(fixedThreshold);
    layout->addWidget(lowestCheck);
    layout->addLayout(dropRow);
    layout->addWidget(description);
    auto* buttons = new QDialogButtonBox(QDialogButtonBox::Save | QDialogButtonBox::Cancel,
                                         &dialog);
    buttons->button(QDialogButtonBox::Save)->setText(QStringLiteral("保存提醒规则"));
    layout->addWidget(buttons);
    connect(buttons, &QDialogButtonBox::accepted, &dialog, &QDialog::accept);
    connect(buttons, &QDialogButtonBox::rejected, &dialog, &QDialog::reject);
    if (dialog.exec() != QDialog::Accepted)
        return;

    try
    {
        m_store->updateTargetPrice(product.id, fixedThreshold->value());
        m_store->updateProductAlertSettings(product.id, lowestCheck->isChecked(),
                                             dropPercent->value());
        for (const ProductRecord& updated : m_store->loadProducts())
        {
            if (updated.id == product.id)
            {
                m_model->update(updated);
                if (selectedProduct().id == updated.id)
                    updateHistory(updated);
                m_status->setText(QStringLiteral("已保存该商品的价格提醒规则"));
                return;
            }
        }
    }
    catch (const std::exception& error)
    {
        QMessageBox::warning(&dialog, QStringLiteral("保存失败"),
                             QString::fromLocal8Bit(error.what()));
    }
}

auto MainWindow::showComparison() -> void
{
    const QVector<ProductRecord> products = m_store->loadProducts();
    QDialog dialog(this);
    dialog.setWindowTitle(QStringLiteral("系列与型号价格比较"));
    dialog.resize(1120, 620);
    auto* layout = new QVBoxLayout(&dialog);
    auto* note = new QLabel(
        QStringLiteral("按系列和具体型号分组。页面价与识别到的券额分列显示，减券参考不等同账号结算价。"),
        &dialog);
    note->setWordWrap(true);
    layout->addWidget(note);

    auto* table = new QTableWidget(&dialog);
    table->setColumnCount(10);
    table->setHorizontalHeaderLabels({QStringLiteral("系列"), QStringLiteral("具体型号"),
                                      QStringLiteral("平台"), QStringLiteral("店铺"),
                                      QStringLiteral("页面价"), QStringLiteral("优惠券"),
                                      QStringLiteral("页面减券参考"), QStringLiteral("30天可信低价"),
                                      QStringLiteral("检查时间"), QStringLiteral("可信度")});
    table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    table->setSelectionBehavior(QAbstractItemView::SelectRows);
    table->setAlternatingRowColors(true);
    QVector<ProductRecord> sortedProducts = products;
    std::sort(sortedProducts.begin(), sortedProducts.end(),
              [](const ProductRecord& left, const ProductRecord& right)
              {
                  const QString leftModel = left.comparisonModel.isEmpty()
                                                ? QStringLiteral("~")
                                                : left.comparisonModel.toCaseFolded();
                  const QString rightModel = right.comparisonModel.isEmpty()
                                                 ? QStringLiteral("~")
                                                 : right.comparisonModel.toCaseFolded();
                  const double leftAmount = left.currentPrice < 0.0
                                                ? std::numeric_limits<double>::max()
                                                : qMax(0.0, left.currentPrice - left.coupon);
                  const double rightAmount = right.currentPrice < 0.0
                                                 ? std::numeric_limits<double>::max()
                                                 : qMax(0.0, right.currentPrice - right.coupon);
                  return std::make_tuple(left.comparisonGroup.toCaseFolded(), leftModel, leftAmount) <
                         std::make_tuple(right.comparisonGroup.toCaseFolded(), rightModel, rightAmount);
              });
    for (const ProductRecord& product : sortedProducts)
    {
        if (product.currentPrice < 0.0 || product.priceConfidence < PriceConfidence::Medium)
            continue;
        double lowest = -1.0;
        const QDateTime since = QDateTime::currentDateTime().addDays(-30);
        for (const PricePoint& point : m_store->loadPriceHistory(product.id))
        {
            if (point.checkedAt >= since && point.confidence >= PriceConfidence::Medium &&
                (lowest < 0.0 || point.price < lowest))
                lowest = point.price;
        }

        const QStringList values = {
            product.comparisonGroup.isEmpty() ? QStringLiteral("未分组") : product.comparisonGroup,
            product.comparisonModel.isEmpty() ? QStringLiteral("未填写") : product.comparisonModel,
            platformName(product.platform),
            product.shopName.isEmpty() ? QStringLiteral("未填写") : product.shopName,
            QStringLiteral("¥%1").arg(product.currentPrice, 0, 'f', 2),
            product.coupon > 0.0 ? QStringLiteral("¥%1").arg(product.coupon, 0, 'f', 2)
                                 : QStringLiteral("—"),
            product.coupon > 0.0
                ? QStringLiteral("参考 ¥%1").arg(qMax(0.0, product.currentPrice - product.coupon), 0, 'f', 2)
                : QStringLiteral("待确认"),
            lowest >= 0.0 ? QStringLiteral("¥%1").arg(lowest, 0, 'f', 2) : QStringLiteral("样本不足"),
            product.checkedAt.isValid() ? product.checkedAt.toString(QStringLiteral("yyyy-MM-dd HH:mm"))
                                        : QStringLiteral("未检查"),
            product.priceConfidence == PriceConfidence::High ? QStringLiteral("较可信")
                                                               : QStringLiteral("一般可信")};
        const int row = table->rowCount();
        table->insertRow(row);
        for (int column = 0; column < values.size(); ++column)
        {
            auto* item = new QTableWidgetItem(values.at(column));
            item->setData(Qt::UserRole, product.id);
            table->setItem(row, column, item);
        }
    }
    table->horizontalHeader()->setSectionResizeMode(QHeaderView::ResizeToContents);
    table->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
    if (table->rowCount() == 0)
    {
        auto* empty = new QLabel(QStringLiteral("暂无可信价格。添加并检查商品后，这里会按系列和型号展示跨店比较。"),
                                 &dialog);
        empty->setWordWrap(true);
        layout->addWidget(empty);
    }
    layout->addWidget(table, 1);
    auto* closeButton = new QPushButton(QStringLiteral("关闭"), &dialog);
    layout->addWidget(closeButton, 0, Qt::AlignRight);
    connect(closeButton, &QPushButton::clicked, &dialog, &QDialog::accept);
    dialog.exec();
}

auto MainWindow::showAlertHistory() -> void
{
    QDialog dialog(this);
    dialog.setWindowTitle(QStringLiteral("价格提醒记录"));
    dialog.resize(900, 520);
    auto* layout = new QVBoxLayout(&dialog);
    auto* table = new QTableWidget(&dialog);
    table->setColumnCount(6);
    table->setHorizontalHeaderLabels({QStringLiteral("触发时间"), QStringLiteral("商品/型号"),
                                      QStringLiteral("店铺"), QStringLiteral("提醒类型"),
                                      QStringLiteral("价格"), QStringLiteral("触发原因")});
    table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    table->setAlternatingRowColors(true);
    const QVector<PriceAlert> alerts = m_store->loadPriceAlerts(500);
    for (const PriceAlert& alert : alerts)
    {
        const int row = table->rowCount();
        table->insertRow(row);
        const QString title = !alert.comparisonModel.isEmpty() ? alert.comparisonModel
                              : !alert.productTitle.isEmpty() ? alert.productTitle
                                                              : QString::number(alert.productId);
        const QStringList values = {alert.triggeredAt.toLocalTime().toString(QStringLiteral("yyyy-MM-dd HH:mm")),
                                    title,
                                    alert.shopName.isEmpty() ? QStringLiteral("未填写") : alert.shopName,
                                    alert.alertType,
                                    QStringLiteral("¥%1").arg(alert.observedPrice, 0, 'f', 2),
                                    alert.message};
        for (int column = 0; column < values.size(); ++column)
            table->setItem(row, column, new QTableWidgetItem(values.at(column)));
    }
    table->horizontalHeader()->setSectionResizeMode(QHeaderView::ResizeToContents);
    table->horizontalHeader()->setSectionResizeMode(5, QHeaderView::Stretch);
    if (alerts.isEmpty())
    {
        auto* note = new QLabel(QStringLiteral("还没有触发过价格提醒。"), &dialog);
        layout->addWidget(note);
    }
    layout->addWidget(table, 1);
    auto* closeButton = new QPushButton(QStringLiteral("关闭"), &dialog);
    layout->addWidget(closeButton, 0, Qt::AlignRight);
    connect(closeButton, &QPushButton::clicked, &dialog, &QDialog::accept);
    dialog.exec();
}

auto MainWindow::exportPortableBackup() -> void
{
    const QString path = QFileDialog::getSaveFileName(
        this, QStringLiteral("导出可合并迁移备份"),
        QStringLiteral("price-monitor-backup-%1.json")
            .arg(QDateTime::currentDateTime().toString(QStringLiteral("yyyyMMdd-HHmmss"))),
        QStringLiteral("价格监控迁移备份 (*.json)"));
    if (path.isEmpty())
        return;
    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly))
    {
        QMessageBox::warning(this, QStringLiteral("备份失败"), file.errorString());
        return;
    }
    const QByteArray contents = m_store->exportPortableBackup().toJson(QJsonDocument::Indented);
    if (file.write(contents) != contents.size() || !file.commit())
    {
        QMessageBox::warning(this, QStringLiteral("备份失败"), file.errorString());
        return;
    }
    m_status->setText(QStringLiteral("已导出包含商品、价格历史和提醒记录的迁移备份"));
}

auto MainWindow::mergePortableBackup() -> void
{
    const QString path = QFileDialog::getOpenFileName(
        this, QStringLiteral("选择价格监控迁移备份"), {},
        QStringLiteral("价格监控迁移备份 (*.json)"));
    if (path.isEmpty())
        return;
    if (QMessageBox::question(
            this, QStringLiteral("合并迁移备份"),
            QStringLiteral("将备份中本机缺少的商品、价格历史和提醒记录合并进当前数据库。相同商品按链接去重，操作可重复执行。继续吗？")) !=
        QMessageBox::Yes)
        return;
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly))
    {
        QMessageBox::warning(this, QStringLiteral("读取备份失败"), file.errorString());
        return;
    }
    QJsonParseError parseError;
    const QJsonDocument backup = QJsonDocument::fromJson(file.readAll(), &parseError);
    if (parseError.error != QJsonParseError::NoError)
    {
        QMessageBox::warning(this, QStringLiteral("备份格式错误"), parseError.errorString());
        return;
    }
    try
    {
        const BackupMergeResult result = m_store->mergePortableBackup(backup);
        m_model->setProducts(m_store->loadProducts());
        m_status->setText(QStringLiteral("已合并：新增 %1 个商品、%2 条价格历史、%3 条提醒")
                              .arg(result.addedProducts)
                              .arg(result.mergedHistoryPoints)
                              .arg(result.importedAlerts));
        if (m_model->rowCount() > 0)
        {
            m_table->selectRow(0);
            m_table->setCurrentIndex(m_proxyModel->index(0, 0));
        }
    }
    catch (const std::exception& error)
    {
        QMessageBox::warning(this, QStringLiteral("合并失败"),
                             QString::fromLocal8Bit(error.what()));
    }
}

auto MainWindow::setAutoStart(bool enabled) -> void
{
#ifdef Q_OS_WIN
    QSettings startupSettings(
        QStringLiteral("HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Run"),
        QSettings::NativeFormat);
    if (enabled)
    {
        startupSettings.setValue(QStringLiteral("PriceMonitor"),
                                 QStringLiteral("\"%1\"").arg(
                                     QDir::toNativeSeparators(QCoreApplication::applicationFilePath())));
    }
    else
    {
        startupSettings.remove(QStringLiteral("PriceMonitor"));
    }
    if (startupSettings.status() != QSettings::NoError)
    {
        m_autoStartAction->blockSignals(true);
        m_autoStartAction->setChecked(!enabled);
        m_autoStartAction->blockSignals(false);
        QMessageBox::warning(this, QStringLiteral("更新启动设置失败"),
                             QStringLiteral("Windows 未能保存当前用户的启动项。"));
        return;
    }
    if (enabled && !m_timer->isActive())
    {
        updateTimer();
        m_timer->start();
        m_monitorButton->setText(QStringLiteral("暂停定时监控"));
        updateTrayMonitorAction();
        QTimer::singleShot(0, this, [this] { checkAll(); });
    }
    m_status->setText(enabled ? QStringLiteral("已设置登录 Windows 后启动并开始监控")
                              : QStringLiteral("已取消登录 Windows 后自动启动"));
#else
    Q_UNUSED(enabled)
#endif
}

auto MainWindow::updateTrayMonitorAction() -> void
{
    if (m_monitorButton)
    {
        m_monitorButton->setProperty("monitoring", m_timer->isActive());
        m_monitorButton->style()->unpolish(m_monitorButton);
        m_monitorButton->style()->polish(m_monitorButton);
    }
    if (m_trayMonitorAction)
        m_trayMonitorAction->setText(m_timer->isActive() ? QStringLiteral("暂停定时监控")
                                                         : QStringLiteral("开始定时监控"));
}

auto MainWindow::updateDecorativeAnimations() -> void
{
    if (!m_decorationTimer || !m_monitorGlowAnimation)
        return;

    const bool animate = isVisible() && isActiveWindow() && !isMinimized();
    if (animate)
    {
        if (!m_decorationTimer->isActive())
            m_decorationTimer->start();
        if (m_monitorGlowAnimation->state() == QAbstractAnimation::Paused)
            m_monitorGlowAnimation->resume();
        else if (m_monitorGlowAnimation->state() == QAbstractAnimation::Stopped)
            m_monitorGlowAnimation->start();
    }
    else
    {
        m_decorationTimer->stop();
        if (m_monitorGlowAnimation->state() == QAbstractAnimation::Running)
            m_monitorGlowAnimation->pause();
    }
}

auto MainWindow::changeEvent(QEvent* event) -> void
{
    QMainWindow::changeEvent(event);
    if (event->type() == QEvent::ActivationChange || event->type() == QEvent::WindowStateChange)
        updateDecorativeAnimations();
}

auto MainWindow::showEvent(QShowEvent* event) -> void
{
    QMainWindow::showEvent(event);
    updateDecorativeAnimations();
}

auto MainWindow::hideEvent(QHideEvent* event) -> void
{
    QMainWindow::hideEvent(event);
    updateDecorativeAnimations();
}

auto MainWindow::closeEvent(QCloseEvent* event) -> void
{
    if (m_timer->isActive() && QSystemTrayIcon::isSystemTrayAvailable())
    {
        hide();
        m_status->setText(QStringLiteral("程序已缩到系统托盘，定时监控继续运行"));
        event->ignore();
        return;
    }
    QMainWindow::closeEvent(event);
}

auto MainWindow::selectedProduct() const -> ProductRecord
{
    const QModelIndex index = m_table->currentIndex();
    if (!index.isValid())
        return {};
    const QModelIndex sourceIndex = m_proxyModel->mapToSource(index);
    return sourceIndex.isValid() ? m_model->at(sourceIndex.row()) : ProductRecord{};
}

auto MainWindow::checkedVisibleProducts() const -> QVector<ProductRecord>
{
    QVector<ProductRecord> products;
    for (int row = 0; row < m_proxyModel->rowCount(); ++row)
    {
        const QModelIndex index = m_proxyModel->index(row, 0);
        if (index.data(Qt::CheckStateRole).toInt() == Qt::Checked)
            products.append(m_model->at(m_proxyModel->mapToSource(index).row()));
    }
    return products;
}

auto MainWindow::checkCheckedProducts() -> void
{
    const auto products = checkedVisibleProducts();
    if (products.isEmpty())
    {
        m_status->setText(QStringLiteral("请先勾选当前列表中要检查的商品"));
        return;
    }

    int queued = 0;
    int alreadyPending = 0;
    int paused = 0;
    for (const ProductRecord& product : products)
    {
        if (!product.enabled)
            ++paused;
        else if (m_fetcher->fetch(product))
            ++queued;
        else
            ++alreadyPending;
    }

    QString summary = QStringLiteral("已加入 %1 个商品，按队列逐个检查").arg(queued);
    if (alreadyPending > 0)
        summary += QStringLiteral(" · %1 个已在检查队列").arg(alreadyPending);
    if (paused > 0)
        summary += QStringLiteral(" · 跳过 %1 个已暂停商品").arg(paused);
    m_status->setText(summary);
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
    int enabledCount = 0;
    for (const ProductRecord& product : products)
    {
        if (product.enabled)
        {
            m_fetcher->fetch(product);
            ++enabledCount;
        }
    }
    m_status->setText(QStringLiteral("已排队检查 %1 个商品，逐个读取以减少页面限制")
                           .arg(enabledCount));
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

    if (result.success && previousProduct.currentPrice > 0.0 &&
        previousProduct.priceConfidence >= PriceConfidence::Medium &&
        result.confidence >= PriceConfidence::Medium)
    {
        const double changeRatio = result.price / previousProduct.currentPrice;
        if (changeRatio < 0.5 || changeRatio > 2.0)
        {
            result.confidence = PriceConfidence::Low;
            result.warning = QStringLiteral(
                "新价格与上次可信价格相差超过一倍，已记录但暂不触发阈值提醒，请复核页面");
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
        if (!product.enabled)
            continue;
        if (product.id != productId)
            continue;
        m_model->update(product);
        const ProductRecord selectedProduct = this->selectedProduct();
        if (selectedProduct.id > 0)
        {
            if (selectedProduct.id == productId ||
                (!selectedProduct.comparisonGroup.isEmpty() &&
                 selectedProduct.comparisonGroup.compare(product.comparisonGroup,
                                                         Qt::CaseInsensitive) == 0))
            {
                updateHistory(selectedProduct);
            }
        }
        if (result.success)
        {
            m_status->setText(
                result.confidence >= PriceConfidence::Medium
                    ? QStringLiteral("%1 当前价格 ¥%2")
                          .arg(platformName(product.platform))
                          .arg(result.price, 0, 'f', 2)
                    : QStringLiteral("价格 ¥%1 已记录，可信度低，未触发提醒")
                          .arg(result.price, 0, 'f', 2));
            const bool crossedTarget = previousProduct.currentPrice < 0.0 ||
                                       previousProduct.currentPrice > product.targetPrice;
            QStringList triggeredReasons;
            if (result.confidence >= PriceConfidence::Medium && product.targetPrice > 0.0 &&
                result.price <= product.targetPrice && crossedTarget)
            {
                const QString message = QStringLiteral("目标价 ¥%1，当前 ¥%2")
                                            .arg(product.targetPrice, 0, 'f', 2)
                                            .arg(result.price, 0, 'f', 2);
                m_store->addPriceAlert(product.id, QStringLiteral("固定目标价"), message,
                                       result.price, result.checkedAt);
                triggeredReasons.append(message);
            }

            if (result.confidence >= PriceConfidence::Medium &&
                (product.alertOn30DayLow || product.alertDropPercent > 0.0))
            {
                const QDateTime since = result.checkedAt.addDays(-30);
                QVector<PricePoint> previousPoints;
                for (const PricePoint& point : m_store->loadPriceHistory(product.id))
                {
                    if (point.checkedAt < result.checkedAt && point.checkedAt >= since &&
                        point.confidence >= PriceConfidence::Medium)
                        previousPoints.append(point);
                }
                double lowest = -1.0;
                double total = 0.0;
                for (const PricePoint& point : previousPoints)
                {
                    lowest = lowest < 0.0 ? point.price : qMin(lowest, point.price);
                    total += point.price;
                }
                if (product.alertOn30DayLow && lowest >= 0.0 &&
                    result.price < lowest - 0.005)
                {
                    const QString message = QStringLiteral("刷新近 30 天可信低价，之前低价 ¥%1")
                                                .arg(lowest, 0, 'f', 2);
                    m_store->addPriceAlert(product.id, QStringLiteral("30 天新低"), message,
                                           result.price, result.checkedAt);
                    triggeredReasons.append(message);
                }
                if (product.alertDropPercent > 0.0 && previousPoints.size() >= 2)
                {
                    const double average = total / previousPoints.size();
                    const double boundary = average * (1.0 - product.alertDropPercent / 100.0);
                    const bool crossedAverage = previousProduct.currentPrice < 0.0 ||
                                                previousProduct.currentPrice > boundary;
                    if (result.price <= boundary && crossedAverage)
                    {
                        const QString message = QStringLiteral(
                            "低于 30 天均价 ¥%1 的 %2%，均价 ¥%3")
                                                    .arg(product.alertDropPercent, 0, 'f', 1)
                                                    .arg(boundary, 0, 'f', 2)
                                                    .arg(average, 0, 'f', 2);
                        m_store->addPriceAlert(product.id, QStringLiteral("低于 30 天均价"),
                                               message, result.price, result.checkedAt);
                        triggeredReasons.append(message);
                    }
                }
            }
            if (!triggeredReasons.isEmpty())
            {
                m_tray->show();
                const QString itemName = !product.comparisonModel.isEmpty()
                                             ? product.comparisonModel
                                             : (result.title.isEmpty() ? product.canonicalUrl
                                                                       : result.title);
                m_tray->showMessage(QStringLiteral("商品价格提醒"),
                                    QStringLiteral("%1 · ¥%2\n%3")
                                        .arg(itemName)
                                        .arg(result.price, 0, 'f', 2)
                                        .arg(triggeredReasons.join(QStringLiteral("；"))),
                                    QSystemTrayIcon::Information, 10000);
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

auto MainWindow::updateHistory(const ProductRecord& selectedProduct, bool resetFilter) -> void
{
    const QVector<ProductRecord> products = m_store->loadProducts();
    const QVector<PricePoint> selectedPoints = m_store->loadPriceHistory(selectedProduct.id);
    const PriceForecast selectedForecast = forecastPrice(selectedPoints);
    if (selectedForecast.available)
    {
        m_forecastSummary->setText(
            QStringLiteral("7日趋势参考 ¥%1 · 波动带 ¥%2–%3 · %4 天样本")
                .arg(selectedForecast.expectedPrice, 0, 'f', 0)
                .arg(selectedForecast.lowerPrice, 0, 'f', 0)
                .arg(selectedForecast.upperPrice, 0, 'f', 0)
                .arg(selectedForecast.observedDays));
    }
    else
    {
        m_forecastSummary->setText(QStringLiteral("7日趋势参考 · 有效历史不足 7 天"));
    }

    QVector<ProductRecord> familyProducts;
    for (const ProductRecord& product : products)
    {
        const bool isSelected = product.id == selectedProduct.id;
        const bool sameFamily = !selectedProduct.comparisonGroup.isEmpty() &&
                                product.comparisonGroup.compare(selectedProduct.comparisonGroup,
                                                               Qt::CaseInsensitive) == 0;
        if (isSelected || sameFamily)
            familyProducts.append(product);
    }

    const QString previousFilter = m_historyModelFilter->currentData().toString();
    const QSignalBlocker blocker(m_historyModelFilter);
    m_historyModelFilter->clear();

    if (products.size() > 1)
    {
        int activeCount = 0;
        for (const ProductRecord& product : products)
            activeCount += product.enabled ? 1 : 0;
        m_historyModelFilter->addItem(
            QStringLiteral("全部商品当前价格（%1 件）").arg(activeCount),
            QStringLiteral("portfolio"));
        m_historyModelFilter->addItem(
            QStringLiteral("全部商品变化趋势（%1 件）").arg(activeCount),
            QStringLiteral("portfolio-trend"));
    }

    if (familyProducts.size() > 1 && !selectedProduct.comparisonGroup.isEmpty())
    {
        m_historyModelFilter->addItem(
            QStringLiteral("系列当前价格（%1 个链接）").arg(familyProducts.size()),
            QStringLiteral("all"));
        if (familyProducts.size() > 12)
        {
            m_historyModelFilter->addItem(
                QStringLiteral("系列变化趋势（%1 个链接）").arg(familyProducts.size()),
                QStringLiteral("all-trend"));
        }
        else
        {
            m_historyModelFilter->addItem(
                QStringLiteral("系列历史曲线（%1 个链接）").arg(familyProducts.size()),
                QStringLiteral("all-history"));
        }
    }

    QVector<QPair<QString, int>> modelCounts;
    for (const ProductRecord& product : familyProducts)
    {
        const QString modelName = product.comparisonModel.trimmed();
        if (modelName.isEmpty())
            continue;
        const QString normalizedName = modelName.toCaseFolded();
        auto found = std::find_if(modelCounts.begin(), modelCounts.end(),
                                  [&normalizedName](const QPair<QString, int>& entry)
                                  { return entry.first.toCaseFolded() == normalizedName; });
        if (found == modelCounts.end())
            modelCounts.append({modelName, 1});
        else
            ++found->second;
    }
    for (const auto& modelCount : modelCounts)
    {
        m_historyModelFilter->addItem(
            QStringLiteral("%1（%2 个店铺链接）").arg(modelCount.first).arg(modelCount.second),
            QStringLiteral("model:") + modelCount.first.toCaseFolded());
    }
    m_historyModelFilter->addItem(QStringLiteral("仅当前商品链接"),
                                  QStringLiteral("product:%1").arg(selectedProduct.id));

    QString preferredFilter;
    int activeProductCount = 0;
    for (const ProductRecord& product : products)
        activeProductCount += product.enabled ? 1 : 0;
    if (familyProducts.size() > 1 && !selectedProduct.comparisonGroup.isEmpty())
        preferredFilter = QStringLiteral("all");
    else if (activeProductCount > 12)
        preferredFilter = QStringLiteral("portfolio");
    else if (!selectedProduct.comparisonModel.trimmed().isEmpty())
        preferredFilter = QStringLiteral("model:") + selectedProduct.comparisonModel.trimmed().toCaseFolded();
    else
        preferredFilter = QStringLiteral("product:%1").arg(selectedProduct.id);
    const QString desiredFilter = resetFilter || previousFilter.isEmpty()
                                      ? preferredFilter
                                      : previousFilter;
    const int filterIndex = m_historyModelFilter->findData(desiredFilter);
    m_historyModelFilter->setCurrentIndex(filterIndex >= 0 ? filterIndex : 0);

    const QString activeFilter = m_historyModelFilter->currentData().toString();
    if (activeFilter == QLatin1String("portfolio") ||
        (activeFilter == QLatin1String("all") && familyProducts.size() > 1))
    {
        const QVector<ProductRecord>& rankedProducts = activeFilter == QLatin1String("all")
                                                           ? familyProducts : products;
        QVector<ProductRecord> ranking;
        for (const ProductRecord& product : rankedProducts)
        {
            if (activeFilter == QLatin1String("portfolio") && !product.enabled)
                continue;
            ranking.append(product);
        }
        m_forecastSummary->setText(QStringLiteral("当前价格排名 · %1 件商品")
                                       .arg(ranking.size()));
        m_forecastSummary->setToolTip(
            QStringLiteral("按页面最近一次可信价格从低到高排序。橙色表示价格可信度较低，虚线表示目标价。滚动图表查看完整列表。"));
        m_history->setPriceRanking(std::move(ranking));
        return;
    }
    if (activeFilter == QLatin1String("portfolio-trend") ||
        activeFilter == QLatin1String("all-trend"))
    {
        QVector<QVector<PricePoint>> histories;
        const QVector<ProductRecord>& summaryProducts = activeFilter == QLatin1String("all-trend")
                                                            ? familyProducts : products;
        histories.reserve(summaryProducts.size());
        for (const ProductRecord& product : summaryProducts)
        {
            if (activeFilter == QLatin1String("portfolio-trend") && !product.enabled)
                continue;
            histories.append(m_store->loadPriceHistory(product.id));
        }
        RelativePriceTrendSummary summary = buildRelativePriceTrendSummary(histories);
        m_forecastSummary->setText(
            QStringLiteral("30 日变化中位数 · %1 件有效商品").arg(summary.productCount));
        m_forecastSummary->setToolTip(
            QStringLiteral("每件商品以最近 30 天内首个可信日价为基准，再展示商品间每日价格变化的中位数和 25–75% 范围。悬停可查看每日覆盖数量。"));
        m_history->setTrendSummary(std::move(summary));
        return;
    }
    m_forecastSummary->setToolTip(
        QStringLiteral("按最近30天的每日中位价计算稳健趋势，至少需要7个不同日期且跨度达到6天。区间表示历史残差波动，不是统计置信区间。当前不纳入优惠券或外部市场数据。"));
    QVector<PriceSeries> series;
    for (const ProductRecord& product : familyProducts)
    {
        const bool isSelected = product.id == selectedProduct.id;
        if (activeFilter.startsWith(QStringLiteral("model:")) &&
            product.comparisonModel.trimmed().compare(activeFilter.mid(6), Qt::CaseInsensitive) != 0)
            continue;
        if (activeFilter.startsWith(QStringLiteral("product:")) && !isSelected)
            continue;

        QVector<PricePoint> points = m_store->loadPriceHistory(product.id);
        if (points.isEmpty())
            continue;
        const PriceForecast forecast = forecastPrice(points);
        QVector<PricePoint> trustedPoints;
        trustedPoints.reserve(points.size());
        for (const PricePoint& point : points)
        {
            if (point.confidence >= PriceConfidence::Medium)
                trustedPoints.append(point);
        }
        if (trustedPoints.isEmpty())
            continue;
        const QString itemName = !product.comparisonModel.trimmed().isEmpty()
                                     ? product.comparisonModel.trimmed()
                                     : (product.title.isEmpty() ? product.productId : product.title);
        const QString seller = product.shopName.trimmed().isEmpty()
                                   ? platformName(product.platform)
                                   : QStringLiteral("%1 · %2")
                                         .arg(product.shopName.trimmed(), platformName(product.platform));
        const QString label = QStringLiteral("%1 · %2").arg(itemName, seller);
        series.append({label, product.targetPrice, isSelected, std::move(trustedPoints), forecast});
    }
    if (series.size() > 12)
    {
        QVector<ProductRecord> ranking;
        for (const ProductRecord& product : familyProducts)
        {
            if (activeFilter.startsWith(QLatin1String("model:")) &&
                product.comparisonModel.trimmed().compare(activeFilter.mid(6), Qt::CaseInsensitive) != 0)
                continue;
            ranking.append(product);
        }
        m_forecastSummary->setText(QStringLiteral("当前价格排名 · %1 件商品")
                                       .arg(ranking.size()));
        m_history->setPriceRanking(std::move(ranking));
        return;
    }
    m_history->setSeries(std::move(series));
}

} // namespace price_monitor
