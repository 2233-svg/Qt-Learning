#pragma once

#include <QObject>
#include <QProcess>
#include <QTemporaryDir>
#include <QTimer>
#include <QUrl>
#include <QtQml/qqmlregistration.h>
#include <memory>

class PracticeIde : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(bool supported READ supported CONSTANT)
    Q_PROPERTY(bool starting READ starting NOTIFY changed)
    Q_PROPERTY(QString status READ status NOTIFY changed)
    Q_PROPERTY(QUrl url READ url NOTIFY changed)

public:
    explicit PracticeIde(QObject *parent = nullptr);
    ~PracticeIde() override;
    bool supported() const;
    bool starting() const { return m_starting; }
    QString status() const { return m_status; }
    QUrl url() const { return m_url; }

    Q_INVOKABLE void start(bool confirmed);
    Q_INVOKABLE void stop();
    Q_INVOKABLE bool allowsNavigation(const QUrl &url) const;
    Q_INVOKABLE QString loginScript(const QUrl &url);
    Q_INVOKABLE bool openWorkspaceFolder();
    Q_INVOKABLE void reportWebError();

signals:
    void changed();

private:
    bool prepareWorkspace();
    void attachProcessJob();
    void readServerOutput();
    void setFailure(const QString &reason);
    void shutdownServer();

    QProcess m_server;
    QTimer m_startTimeout;
    std::unique_ptr<QTemporaryDir> m_serverFiles;
    QByteArray m_output;
    QString m_workspace;
    QString m_password;
    QString m_status;
    QUrl m_url;
    bool m_starting = false;
    bool m_loginAttempted = false;
    void *m_processJob = nullptr;
};
