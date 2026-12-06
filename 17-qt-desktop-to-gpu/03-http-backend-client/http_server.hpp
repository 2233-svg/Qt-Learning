#pragma once
#include "store.hpp"
#include <QByteArray>
#include <QMap>
#include <QObject>
#include <QTcpServer>
#include <QTcpSocket>

struct Request {
    QByteArray method, path, body;
    QMap<QByteArray, QByteArray> headers;
};
enum class ParseState { incomplete, ready, invalid, too_large };
ParseState parse_request(const QByteArray& bytes, Request& result);
class LocalBackend : public QObject {
public:
    explicit LocalBackend(TaskStore& store, QObject* parent = nullptr);
    bool listen(quint16 port = 0);
    quint16 port() const { return listener_.serverPort(); }
private:
    void accept();
    void dispatch(QTcpSocket* socket, const Request& request);
    void reply(QTcpSocket* socket, int status, const QByteArray& json);
    QTcpServer listener_;
    TaskStore& store_;
    int active_ = 0;
};
