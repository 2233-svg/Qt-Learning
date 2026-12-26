#include "project_qt.hpp"
#include "arena_window.hpp"

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    if (app.arguments().contains("--play")) {
        ArenaWindow playable(false);
        playable.show();
        return app.exec();
    }
    game::Arena scenario;
    if (app.arguments().contains("--round"))
        scenario.elapsed = 59.95;
    ArenaWindow window(true, scenario);
    window.resize(880, 605);
    lesson::widget("当前项目画面：推进固定步之前", window);

    if (app.arguments().contains("--round")) {
        window.advance(7);
        const bool won = window.arena().state == game::RoundState::won;
        lesson::widget("真实关卡画面：到达生存条件后显示结算", window);
        QKeyEvent restart(QEvent::KeyPress, Qt::Key_R, Qt::NoModifier);
        QApplication::sendEvent(&window, &restart);
        const bool reset = window.arena().state == game::RoundState::playing && window.arena().elapsed == 0
            && window.arena().fighter.hp == 100;
        lesson::projectCheck("round", won && reset, "固定步触发胜利，R 键重置整个世界",
            {{"达到结算", lesson::yes(won)}, {"回到新回合", lesson::yes(reset)}});
        lesson::widget("重开画面：结算层移除，生命值与时间归位", window);
    } else if (app.arguments().contains("--combat")) {
        for (int ticks = 0; ticks < 540; ticks += 180) {
            window.demoFrame(180, ticks);
            lesson::widget(QStringLiteral("实际战斗画面 · 第 %1 秒").arg((ticks + 180) / 60).toStdString(), window);
        }
        lesson::projectCheck("combat", window.arena().kills > 0 && window.arena().elapsed > 0,
            "脚本输入走真实射击、追击和碰撞规则",
            {{"击败数", lesson::number(window.arena().kills)},
             {"经过秒数", std::to_string(window.arena().elapsed)}});
    } else {
        const auto before = window.arena().player;
        QKeyEvent press(QEvent::KeyPress, Qt::Key_W, Qt::NoModifier);
        QApplication::sendEvent(&window, &press);
        const int ticks = 30;
        for (int completed = 0; completed < ticks; completed += 10) {
            window.advance(10);
            lesson::widget(QStringLiteral("W 键按住 · 推进 %1 步后的实际画面").arg(completed + 10).toStdString(), window);
        }
        QKeyEvent release(QEvent::KeyRelease, Qt::Key_W, Qt::NoModifier);
        QApplication::sendEvent(&window, &release);
        const auto moved = window.arena().player;
        window.advance(3);
        lesson::projectCheck("movement", game::almostEqual(before.y - moved.y, 110)
            && game::almostEqual(window.arena().player.y, moved.y),
            "真实键盘事件经固定步移动，松开后停止",
            {{"纵向位移", std::to_string(before.y - moved.y)}, {"推进步数", lesson::number(ticks)}});
        lesson::widget("原项目移动画面：角色已移动，计时仍由固定步推进", window);
    }
}
