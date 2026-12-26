#include "arena_window.hpp"
#include <QDir>
#include <QFileInfo>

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
