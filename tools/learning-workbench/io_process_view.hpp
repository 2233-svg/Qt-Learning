#pragma once

#include <QJsonObject>
#include <QWidget>
#include <functional>

class QLabel;
class QTreeWidget;
class FileTransferView;

class IoProcessView final : public QWidget {
public:
    explicit IoProcessView(std::function<void(int)> selectEvent, QWidget* parent = nullptr);
    void clear();
    void append(const QJsonObject& frame);
    void showEvent(int index, const QJsonObject& frame);

private:
    QTreeWidget* events_;
    QLabel* bytes_;
    FileTransferView* transfer_;
};
