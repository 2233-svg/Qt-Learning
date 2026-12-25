#pragma once

#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QProcess>
#include <QProcessEnvironment>
#include <QTemporaryDir>
#include <stdexcept>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

class GitSandbox {
public:
    GitSandbox()
    {
        if (!directory_.isValid())
            throw std::runtime_error("cannot create Git lab directory");
        git({"init", "--quiet", "--template="});
        QFile config(directory_.filePath(".git/learning-global.config"));
        if (!config.open(QIODevice::WriteOnly))
            throw std::runtime_error("cannot isolate Git config");
        config.close();
        git({"config", "user.name", "Qt Learning"});
        git({"config", "user.email", "learning@example.invalid"});
    }

    std::string git(const QStringList& arguments) const
    {
        QProcess process;
        auto environment = QProcessEnvironment::systemEnvironment();
        for (const auto& key : environment.keys()) {
            if (key.startsWith("GIT_", Qt::CaseInsensitive))
                environment.remove(key);
        }
        environment.insert("GIT_CONFIG_NOSYSTEM", "1");
        environment.insert("GIT_CONFIG_GLOBAL", directory_.filePath(".git/learning-global.config"));
        environment.insert("LC_ALL", "C");
        environment.insert("LANGUAGE", "C");
        process.setProcessEnvironment(environment);
        process.setWorkingDirectory(directory_.path());
#ifdef Q_OS_WIN
        process.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* options) {
            options->flags |= CREATE_NO_WINDOW;
        });
#endif
        process.start("git", arguments);
        if (!process.waitForFinished(5000) || process.exitCode() != 0)
            throw std::runtime_error((process.readAllStandardError() + process.errorString().toUtf8()).toStdString());
        auto output = process.readAllStandardOutput();
        // status --short 的首列空格有含义；只去掉结尾换行。
        while (output.endsWith('\n') || output.endsWith('\r'))
            output.chop(1);
        return output.toStdString();
    }

    void write(const char* content)
    {
        writeFile("note.txt", content);
    }

    QString path(const QString& relative) const { return directory_.filePath(relative); }

    void writeFile(const QString& relative, const char* content)
    {
        QFile note(directory_.filePath(relative));
        const QByteArray bytes(content);
        if (!QDir().mkpath(QFileInfo(note).absolutePath()))
            throw std::runtime_error("cannot create Git lab directory");
        if (!note.open(QIODevice::WriteOnly) || note.write(bytes) != bytes.size() || !note.flush())
            throw std::runtime_error("cannot write Git lab file");
    }

private:
    QTemporaryDir directory_;
};
