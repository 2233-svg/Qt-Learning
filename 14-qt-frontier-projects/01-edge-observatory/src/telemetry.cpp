#include "telemetry.h"
#include <cmath>
namespace orbit {
bool FrameDecoder::feed(const QByteArray& chunk, QVector<QByteArray>* completed, QString* error)
{
    if (!completed) { if (error) *error = QStringLiteral("Missing output collection"); return false; }
    if (chunk.size() > MaximumBufferedBytes - m_buffer.size()) {
        reset(); if (error) *error = QStringLiteral("Buffered input limit exceeded"); return false;
    }
    m_buffer.append(chunk);
    while (m_buffer.size() >= 4) {
        const auto* bytes = reinterpret_cast<const unsigned char*>(m_buffer.constData());
        const quint32 length = (quint32(bytes[0]) << 24) | (quint32(bytes[1]) << 16)
            | (quint32(bytes[2]) << 8) | quint32(bytes[3]);
        if (length == 0 || length > MaximumFrameBytes) {
            reset(); if (error) *error = QStringLiteral("Invalid frame length"); return false;
        }
        const qsizetype frameSize = 4 + qsizetype(length);
        if (m_buffer.size() < frameSize) break;
        completed->append(m_buffer.mid(4, qsizetype(length)));
        m_buffer.remove(0, frameSize);
    }
    return true;
}
void FrameDecoder::reset() { m_buffer.clear(); }
QByteArray encodeFrame(const QByteArray& payload)
{
    if (payload.isEmpty() || quint64(payload.size()) > FrameDecoder::MaximumFrameBytes) return {};
    const quint32 length = quint32(payload.size());
    QByteArray result;
    result.reserve(4 + payload.size());
    result.append(char((length >> 24) & 0xff)); result.append(char((length >> 16) & 0xff));
    result.append(char((length >> 8) & 0xff)); result.append(char(length & 0xff));
    result.append(payload);
    return result;
}
bool parseReading(const QByteArray& payload, double* value)
{
    if (!value || payload.isEmpty() || payload.size() > 64) return false;
    bool ok = false;
    const double parsed = QString::fromLatin1(payload).toDouble(&ok);
    if (!ok || !std::isfinite(parsed)) return false;
    *value = parsed; return true;
}
bool isAnomaly(const QVector<double>& recent, double current)
{
    if (!std::isfinite(current) || recent.size() < 8) return false;
    double mean = 0.0;
    for (double value : recent) { if (!std::isfinite(value)) return false; mean += value; }
    mean /= double(recent.size());
    double variance = 0.0;
    for (double value : recent) { const double delta = value - mean; variance += delta * delta; }
    const double deviation = std::sqrt(variance / double(recent.size()));
    if (deviation < 1e-9) return std::abs(current - mean) > 0.5;
    return std::abs(current - mean) > 3.0 * deviation;
}
}
