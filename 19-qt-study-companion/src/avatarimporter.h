#pragma once

#include <QObject>
#include <QProcess>
#include <QTemporaryDir>
#include <QTimer>
#include <QUrl>
#include <memory>

class AvatarImporter final : public QObject
{
    Q_OBJECT

public:
    explicit AvatarImporter(QObject *parent = nullptr);
    ~AvatarImporter() override;
    bool busy() const;
    QString start(const QUrl &file);
    void finishLoad(bool ready);

    static QString storagePath();

signals:
    void busyChanged();
    void prepared(const QUrl &rig);
    void failed(const QString &message);

private:
    void fail(const QString &message);

    QProcess m_process;
    QTimer m_timeout;
    std::unique_ptr<QTemporaryDir> m_output;
};
