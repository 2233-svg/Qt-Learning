#include "lesson_trace.hpp"
#include <QDir>
#include <QFile>
#include <QProcess>
#include <QTemporaryDir>
#include <stdexcept>

int main()
{
    QTemporaryDir sandbox;
    if (!sandbox.isValid() || !QDir(sandbox.path()).mkdir("repo")) return 1;
    const QDir repo(sandbox.filePath("repo"));
    const QString configPath = sandbox.filePath("config");
    QFile config(configPath);
    if (!config.open(QIODevice::WriteOnly)) return 1;
    config.close();
    auto git = [&](const QStringList& args) {
        QProcess process;
        auto environment = QProcessEnvironment::systemEnvironment();
        for (const auto& key : environment.keys()) {
            if (key.startsWith("GIT_", Qt::CaseInsensitive))
                environment.remove(key);
        }
        environment.insert("GIT_CONFIG_NOSYSTEM", "1");
        environment.insert("GIT_CONFIG_GLOBAL", configPath);
        process.setProcessEnvironment(environment);
#ifdef Q_OS_WIN
        process.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* options) {
            options->flags |= CREATE_NO_WINDOW;
        });
#endif
        process.setWorkingDirectory(repo.path());
        process.start("git", args);
        if (!process.waitForFinished(5000) || process.exitCode() != 0)
            throw std::runtime_error(process.readAllStandardError().toStdString());
        return process.readAllStandardOutput().trimmed().toStdString();
    };
    try {
        git({"init", "--quiet", "--template="});
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 2;
    }
    QFile file(repo.filePath("note.txt"));
    if (!file.open(QIODevice::WriteOnly) || file.write("first\n") != 6) return 2;
    file.close();
    try {
        lesson::step("新文件", {{"git status", git({"status", "--short"})}});
        git({"add", "note.txt"});
        lesson::step("加入暂存区", {{"git status", git({"status", "--short"})}});
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 3;
    }
}
