#pragma once
#include <QByteArray>
#include <QString>
#include <QVector>
#include <QtGlobal>
namespace orbit {
struct Reading { qint64 timestampMs = 0; double value = 0.0; bool anomaly = false; };
class FrameDecoder {
public:
    static constexpr quint32 MaximumFrameBytes = 4096;
    static constexpr qsizetype MaximumBufferedBytes = 1024 * 1024;
    bool feed(const QByteArray& chunk, QVector<QByteArray>* completed, QString* error = nullptr);
    void reset();
private: QByteArray m_buffer;
};
QByteArray encodeFrame(const QByteArray& payload);
bool parseReading(const QByteArray& payload, double* value);
bool isAnomaly(const QVector<double>& recent, double current);
}
