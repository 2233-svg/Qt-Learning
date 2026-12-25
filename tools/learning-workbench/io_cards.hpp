#pragma once

#include <QJsonObject>
#include <QScrollArea>

#include <optional>

class QVBoxLayout;

struct IoFilePreview {
    QString path;
    qint64 bytes = 0;
    QByteArray prefix;
};

struct IoFileReport {
    QList<IoFilePreview> files;
    bool limited = false;
};

IoFileReport readIoOutputs(const QString& workPath);

class IoCards final : public QScrollArea {
public:
    explicit IoCards(QWidget* parent = nullptr);

    void prepend(QWidget* overview);
    void clear(const QString& message = {});
    void showStep(const QJsonObject& frame, const QJsonObject& previous);
    void showFiles(const IoFileReport& report, const std::optional<IoFileReport>& previous);
    void hideStep(bool hidden);

private:
    void addFile(const IoFilePreview& file, const IoFilePreview* previous,
                 bool comparing, bool expanded, bool removed = false);

    QVBoxLayout* cards_ = nullptr;
    QVBoxLayout* files_ = nullptr;
    QWidget* stepArea_ = nullptr;
    QWidget* fileArea_ = nullptr;
};
