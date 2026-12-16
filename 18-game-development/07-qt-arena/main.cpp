#include "game/arena.hpp"
#include "game/check.hpp"
#include "game/fixed_step.hpp"
#include <QApplication>
#include <QDir>
#include <QElapsedTimer>
#include <QFileInfo>
#include <QFocusEvent>
#include <QKeyEvent>
#include <QMouseEvent>
#include <QPainter>
#include <QSet>
#include <QTimer>
#include <QWidget>

class ArenaWindow final : public QWidget {
public:
    explicit ArenaWindow(bool automated) {
        setWindowTitle("Orbit Arena | C++ Game Practice 07");
        resize(1100, 735); setMinimumSize(720, 480);
        setMouseTracking(true); setFocusPolicy(Qt::StrongFocus);
        clock_.start();
        connect(&timer_, &QTimer::timeout, this, [this] {
            const double dt = double(clock_.nsecsElapsed()) / 1e9; clock_.restart();
            if (!paused_) loop_.advance(dt, [this](double fixed) { world_.tick(input(), fixed); });
            update();
        });
        if (!automated) timer_.start(8);
    }
    void checkWindow() {
        QKeyEvent press(QEvent::KeyPress, Qt::Key_W, Qt::NoModifier);
        QApplication::sendEvent(this, &press);
        for (int i = 0; i < 30; ++i) world_.tick(input(), game::FixedStep::dt);
        game::check(game::almostEqual(world_.player.y, 240), "W key movement");
        QKeyEvent release(QEvent::KeyRelease, Qt::Key_W, Qt::NoModifier);
        QApplication::sendEvent(this, &release);
        game::check(game::almostEqual(game::length(input().movement), 0), "key release");
        QKeyEvent pause(QEvent::KeyPress, Qt::Key_Space, Qt::NoModifier);
        QApplication::sendEvent(this, &pause);
        game::check(paused_, "pause key");
        QKeyEvent restart(QEvent::KeyPress, Qt::Key_R, Qt::NoModifier);
        QApplication::sendEvent(this, &restart);
        game::check(!paused_ && world_.elapsed == 0 && world_.fighter.hp == 100, "restart key");
        game::check(!grab().isNull(), "window rendering");
    }
    void demoFrame() {
        for (int i = 0; i < 540; ++i) {
            game::Input scripted;
            scripted.movement = {std::cos(i * 0.012), std::sin(i * 0.012)};
            scripted.aim = world_.enemies.empty() ? game::Vec2{480, 160} : world_.enemies.front().position;
            scripted.firing = true;
            world_.tick(scripted, game::FixedStep::dt);
        }
        update();
    }
protected:
    void keyPressEvent(QKeyEvent* e) override {
        if (e->isAutoRepeat()) return;
        if (e->key() == Qt::Key_R) {
            world_ = {}; loop_.reset(); paused_ = false; keys_.clear(); firing_ = false;
        } else if (e->key() == Qt::Key_Space) { paused_ = !paused_; loop_.reset(); }
        else keys_.insert(e->key());
        update();
    }
    void keyReleaseEvent(QKeyEvent* e) override { if (!e->isAutoRepeat()) keys_.remove(e->key()); }
    void mouseMoveEvent(QMouseEvent* e) override {
        const QRectF view = viewport();
        aim_ = {(e->position().x() - view.x()) / view.width() * game::Arena::width,
                (e->position().y() - view.y()) / view.height() * game::Arena::height};
    }
    void mousePressEvent(QMouseEvent* e) override {
        mouseMoveEvent(e); if (e->button() == Qt::LeftButton) firing_ = true;
    }
    void mouseReleaseEvent(QMouseEvent* e) override { if (e->button() == Qt::LeftButton) firing_ = false; }
    void focusOutEvent(QFocusEvent*) override {
        keys_.clear(); firing_ = false; paused_ = true; loop_.reset(); update();
    }
    void paintEvent(QPaintEvent*) override {
        QPainter p(this); p.setRenderHint(QPainter::Antialiasing);
        p.fillRect(rect(), QColor("#080e1b"));
        const auto view = viewport();
        p.translate(view.topLeft()); p.scale(view.width() / 960, view.height() / 640);
        p.fillRect(QRectF(0, 0, 960, 640), QColor("#0e182b"));
        p.setPen(QPen(QColor("#1b2a41"), 1));
        for (int x = 24; x < 960; x += 32) p.drawLine(x, 96, x, 616);
        for (int y = 104; y < 640; y += 32) p.drawLine(24, y, 936, y);
        p.setPen(QPen(QColor("#35516f"), 2)); p.drawRoundedRect(QRectF(20, 96, 920, 524), 16, 16);
        p.fillRect(QRectF(0, 0, 960, 85), QColor("#121e33"));
        p.setFont(QFont("Segoe UI", 20, QFont::Bold)); p.setPen(QColor("#f1f6ff"));
        p.drawText(QPointF(25, 37), "ORBIT / ARENA");
        p.setFont(QFont("Segoe UI", 9)); p.setPen(QColor("#96acc9"));
        p.drawText(QPointF(26, 60), "07   GAMEPLAY LAB     /     SURVIVE FOR 60 SECONDS");
        p.setFont(QFont("Segoe UI", 11, QFont::Bold)); p.setPen(QColor("#e9f4ff"));
        p.drawText(QPointF(430, 34), QString("KILLS   %1").arg(world_.kills, 2, 10, QChar('0')));
        p.drawText(QPointF(600, 34), QString("TIME   %1 / 60").arg(int(world_.elapsed), 2, 10, QChar('0')));
        p.drawText(QPointF(800, 34), QString("HP   %1").arg(world_.fighter.hp));
        p.fillRect(QRectF(800, 49, 124, 6), QColor("#31415a"));
        p.fillRect(QRectF(800, 49, 124 * world_.fighter.hp / 100.0, 6), QColor("#55e0bd"));
        p.setPen(Qt::NoPen);
        for (const auto& b : world_.bullets) {
            p.setBrush(QColor("#fbd977")); p.drawEllipse(QPointF(b.position.x, b.position.y), 4, 4);
        }
        for (const auto& e : world_.enemies) {
            p.setBrush(e.hp == 2 ? QColor("#f27383") : QColor("#ffbd8b"));
            const QPointF center(e.position.x, e.position.y);
            QPolygonF diamond; diamond << center + QPointF(0, -17) << center + QPointF(17, 0)
                                      << center + QPointF(0, 17) << center + QPointF(-17, 0);
            p.drawPolygon(diamond);
        }
        const QPointF player(world_.player.x, world_.player.y);
        p.setPen(QPen(QColor("#80fae3"), 2)); p.setBrush(QColor("#174c51"));
        p.drawEllipse(player, 16, 16);
        if (world_.invulnerability > 0) { p.setBrush(Qt::NoBrush); p.drawEllipse(player, 22, 22); }
        const game::Vec2 direction = game::normalized(aim_ - world_.player);
        p.setPen(QPen(QColor("#b8fff3"), 6, Qt::SolidLine, Qt::RoundCap));
        p.drawLine(player, player + QPointF(direction.x * 25, direction.y * 25));
        p.setFont(QFont("Segoe UI", 9)); p.setPen(QColor("#9eb3d0"));
        p.drawText(QRectF(25, 617, 910, 22), Qt::AlignCenter,
                   "WASD / ARROWS  move     |     MOUSE + LEFT CLICK  fire     |     SPACE  pause     |     R  restart");
        if (paused_ || world_.state != game::RoundState::playing) {
            p.fillRect(QRectF(20, 96, 920, 518), QColor(5, 10, 20, 200));
            p.setFont(QFont("Segoe UI", 32, QFont::Bold)); p.setPen(QColor("#ffffff"));
            const QString title = world_.state == game::RoundState::won ? "ROUND COMPLETE"
                : world_.state == game::RoundState::lost ? "SIGNAL LOST" : "PAUSED";
            p.drawText(QRectF(20, 265, 920, 70), Qt::AlignCenter, title);
            p.setFont(QFont("Segoe UI", 12)); p.setPen(QColor("#a6c5de"));
            p.drawText(QRectF(20, 345, 920, 40), Qt::AlignCenter,
                       world_.state == game::RoundState::playing ? "SPACE to resume  /  R to restart" : "Press R to start a new round");
        }
    }
private:
    QRectF viewport() const {
        const double scale = std::min(width() / 960.0, height() / 640.0);
        return {(width() - 960 * scale) / 2, (height() - 640 * scale) / 2, 960 * scale, 640 * scale};
    }
    game::Input input() const {
        return {{double(keys_.contains(Qt::Key_D) || keys_.contains(Qt::Key_Right)) - double(keys_.contains(Qt::Key_A) || keys_.contains(Qt::Key_Left)),
                 double(keys_.contains(Qt::Key_S) || keys_.contains(Qt::Key_Down)) - double(keys_.contains(Qt::Key_W) || keys_.contains(Qt::Key_Up))}, aim_, firing_};
    }
    game::Arena world_;
    game::FixedStep loop_;
    game::Vec2 aim_{480, 160};
    QSet<int> keys_;
    bool firing_ = false, paused_ = false;
    QElapsedTimer clock_;
    QTimer timer_;
};

int main(int argc, char** argv) {
    QApplication app(argc, argv);
    const auto args = app.arguments();
    const bool smoke = args.contains("--smoke"), snapshot = args.contains("--snapshot");
    ArenaWindow window(smoke || snapshot); window.show();
    if (smoke || snapshot) QTimer::singleShot(80, &window, [&] {
        const int result = game::run("Qt window input and paint", [&] {
            window.checkWindow();
            if (snapshot) {
                const int index = args.indexOf("--snapshot");
                game::check(index + 1 < args.size(), "--snapshot requires a path");
                const QString path = args[index + 1];
                game::check(QDir().mkpath(QFileInfo(path).absolutePath()), "snapshot directory");
                window.demoFrame(); window.repaint();
                game::check(window.grab().save(path), "snapshot save");
            }
        });
        app.exit(result);
    });
    return app.exec();
}
