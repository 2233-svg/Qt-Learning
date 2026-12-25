#pragma once

#include <QHash>
#include <QJsonObject>
#include <QWidget>

#include <functional>
#include <optional>

class QLabel;
class QScrollArea;
class QVBoxLayout;

struct GtestCase {
    enum class Outcome { Passed, Failed, Skipped };

    struct Diagnostic {
        QString text;
        int line = 0;
    };

    QString name;
    QString parameter;
    std::optional<double> durationMs;
    Outcome outcome = Outcome::Passed;
    int definitionLine = 0;
    QList<QJsonObject> observations;
    QList<Diagnostic> diagnostics;
};

using GtestReport = QList<GtestCase>;

std::optional<GtestReport> readGtestReport(
    const QString& reportPath, const QString& sourcePath,
    const QHash<QString, QList<QJsonObject>>& observations);

class GtestResults final : public QWidget {
public:
    explicit GtestResults(std::function<void(int)> locate, QWidget* parent = nullptr);

    void clear(const QString& message);
    QString showReport(const GtestReport& report, const std::optional<GtestReport>& previous);
    void setSourceCurrent(bool current);

private:
    void addCase(const GtestCase& test, const GtestCase* previous, bool expanded);
    void addDetails(QVBoxLayout* details, const GtestCase& test, const GtestCase* previous);
    void addSourceButton(QVBoxLayout* layout, int line);

    QScrollArea* scroll_ = nullptr;
    QVBoxLayout* cards_ = nullptr;
    QWidget* distribution_ = nullptr;
    bool sourceCurrent_ = false;
    std::function<void(int)> locate_;
};
