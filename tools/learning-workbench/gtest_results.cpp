#include "gtest_results.hpp"

#include <QDir>
#include <QFile>
#include <QJsonArray>
#include <QLabel>
#include <QPushButton>
#include <QRegularExpression>
#include <QScrollArea>
#include <QScrollBar>
#include <QVBoxLayout>
#include <QXmlStreamReader>

#include <algorithm>
#include <array>
#include <utility>

namespace {
using Outcome = GtestCase::Outcome;

QString outcomeText(Outcome outcome)
{
    switch (outcome) {
    case Outcome::Passed: return QStringLiteral("通过");
    case Outcome::Failed: return QStringLiteral("失败");
    case Outcome::Skipped: return QStringLiteral("跳过");
    }
    return {};
}

QString outcomeName(Outcome outcome)
{
    switch (outcome) {
    case Outcome::Passed: return QStringLiteral("passed");
    case Outcome::Failed: return QStringLiteral("failed");
    case Outcome::Skipped: return QStringLiteral("skipped");
    }
    return {};
}

bool isRunSource(QString path, const QString& sourcePath)
{
    path = QDir::cleanPath(QDir::fromNativeSeparators(path));
#ifdef Q_OS_WIN
    constexpr auto sensitivity = Qt::CaseInsensitive;
#else
    constexpr auto sensitivity = Qt::CaseSensitive;
#endif
    return path.compare(sourcePath, sensitivity) == 0;
}

GtestCase::Diagnostic readDiagnostic(QXmlStreamReader& xml, const QString& sourcePath)
{
    const auto summary = xml.attributes().value(u"message").toString();
    QString detail = xml.readElementText(QXmlStreamReader::IncludeChildElements).trimmed();
    if (detail.isEmpty())
        detail = summary.trimmed();

    static const QRegularExpression location(QStringLiteral(R"(^(.+):(\d+)$)"));
    const auto match = location.match(detail.section(QLatin1Char('\n'), 0, 0).trimmed());
    if (!match.hasMatch() || !isRunSource(match.captured(1), sourcePath))
        return {detail, 0};

    const int line = match.captured(2).toInt();
    detail = detail.section(QLatin1Char('\n'), 1).trimmed();
    return {detail, line};
}

QLabel* textLabel(const QString& text, const char* role)
{
    auto* label = new QLabel(text);
    label->setObjectName(QString::fromLatin1(role));
    label->setTextFormat(Qt::PlainText);
    label->setWordWrap(true);
    label->setTextInteractionFlags(Qt::TextSelectableByMouse);
    auto policy = label->sizePolicy();
    policy.setHorizontalPolicy(QSizePolicy::Ignored);
    label->setSizePolicy(policy);
    return label;
}

void clearLayout(QLayout* layout)
{
    while (auto* item = layout->takeAt(0)) {
        delete item->widget();
        delete item;
    }
}
} // namespace

std::optional<GtestReport> readGtestReport(
    const QString& reportPath, const QString& sourcePath,
    const QHash<QString, QList<QJsonObject>>& observations)
{
    QFile report(reportPath);
    if (!report.open(QIODevice::ReadOnly))
        return std::nullopt;

    const auto source = QDir::cleanPath(QDir::fromNativeSeparators(sourcePath));
    QXmlStreamReader xml(&report);
    if (!xml.readNextStartElement() || xml.name() != u"testsuites")
        return std::nullopt;

    GtestReport tests;
    while (!xml.atEnd()) {
        if (xml.readNext() != QXmlStreamReader::StartElement || xml.name() != u"testcase")
            continue;

        const auto attributes = xml.attributes();
        if (attributes.value(u"status") != u"run") {
            xml.skipCurrentElement();
            continue;
        }
        GtestCase test;
        const auto suite = attributes.value(u"classname").toString();
        const auto name = attributes.value(u"name").toString();
        test.name = name.isEmpty() ? QStringLiteral("测试环境") : suite + QLatin1Char('.') + name;
        test.parameter = attributes.value(u"value_param").toString();
        bool validTime = false;
        const auto seconds = attributes.value(u"time").toDouble(&validTime);
        if (validTime && seconds >= 0)
            test.durationMs = seconds * 1000;
        if (test.parameter.isEmpty())
            test.parameter = attributes.value(u"type_param").toString();
        test.observations = observations.value(test.name);
        if (isRunSource(attributes.value(u"file").toString(), source))
            test.definitionLine = attributes.value(u"line").toInt();
        if (attributes.value(u"result") == u"skipped")
            test.outcome = Outcome::Skipped;

        while (xml.readNextStartElement()) {
            if (xml.name() == u"failure" || xml.name() == u"error") {
                test.outcome = Outcome::Failed;
                test.diagnostics.append(readDiagnostic(xml, source));
            } else if (xml.name() == u"skipped") {
                if (test.outcome != Outcome::Failed)
                    test.outcome = Outcome::Skipped;
                test.diagnostics.append(readDiagnostic(xml, source));
            } else {
                xml.skipCurrentElement();
            }
        }
        tests.append(std::move(test));
    }
    if (xml.hasError())
        return std::nullopt;
    return tests;
}

GtestResults::GtestResults(std::function<void(int)> locate, QWidget* parent)
    : QWidget(parent), locate_(std::move(locate))
{
    setObjectName(QStringLiteral("gtestResults"));
    auto* layout = new QVBoxLayout(this);
    layout->setContentsMargins(0, 0, 0, 0);
    layout->setSpacing(0);

    distribution_ = new QWidget;
    auto* bar = new QHBoxLayout(distribution_);
    bar->setContentsMargins(10, 10, 10, 0);
    bar->setSpacing(2);
    layout->addWidget(distribution_);

    scroll_ = new QScrollArea;
    scroll_->setWidgetResizable(true);
    scroll_->setFrameShape(QFrame::NoFrame);
    scroll_->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    auto* content = new QWidget;
    content->setObjectName(QStringLiteral("gtestCards"));
    cards_ = new QVBoxLayout(content);
    cards_->setContentsMargins(10, 10, 10, 10);
    cards_->setSpacing(8);
    cards_->setAlignment(Qt::AlignTop);
    cards_->setSizeConstraint(QLayout::SetMinAndMaxSize);
    scroll_->setWidget(content);
    layout->addWidget(scroll_, 1);
    clear(QStringLiteral("运行本节后可查看测试结果。"));
}

void GtestResults::clear(const QString& message)
{
    clearLayout(cards_);
    clearLayout(distribution_->layout());
    distribution_->hide();
    if (!message.isEmpty())
        cards_->addWidget(textLabel(message, "gtestMeta"));
    scroll_->verticalScrollBar()->setValue(0);
}

QString GtestResults::showReport(const GtestReport& report, const std::optional<GtestReport>& previous)
{
    if (report.isEmpty()) {
        const QString message = QStringLiteral("没有运行任何测试");
        clear(QStringLiteral("没有可显示的用例。可以添加 TEST、TEST_F 或已实例化的 TEST_P。"));
        return message;
    }

    clear({});
    QHash<QString, const GtestCase*> earlier;
    if (previous) {
        for (const auto& test : *previous)
            earlier.insert(test.name, &test);
    }

    const auto firstFailure = std::find_if(report.cbegin(), report.cend(), [](const auto& test) {
        return test.outcome == Outcome::Failed;
    });
    const auto expanded = firstFailure == report.cend() ? report.cbegin() : firstFailure;
    for (auto at = report.cbegin(); at != report.cend(); ++at)
        addCase(*at, earlier.value(at->name), at == expanded);

    const auto passed = std::ranges::count(report, Outcome::Passed, &GtestCase::outcome);
    const auto failed = std::ranges::count(report, Outcome::Failed, &GtestCase::outcome);
    const auto skipped = report.size() - passed - failed;
    const std::array segments{
        std::pair{Outcome::Passed, passed}, std::pair{Outcome::Failed, failed},
        std::pair{Outcome::Skipped, skipped}};
    auto* bar = static_cast<QHBoxLayout*>(distribution_->layout());
    for (const auto& [outcome, count] : segments) {
        if (count == 0)
            continue;
        auto* segment = new QWidget;
        segment->setObjectName(QStringLiteral("gtestSegment"));
        segment->setProperty("outcome", outcomeName(outcome));
        segment->setFixedHeight(6);
        segment->setToolTip(QStringLiteral("%1 %2").arg(outcomeText(outcome)).arg(count));
        bar->addWidget(segment, static_cast<int>(count));
    }
    distribution_->show();

    if (expanded != report.cbegin()) {
        auto* card = cards_->itemAt(expanded - report.cbegin())->widget();
        // Scroll after the new cards have been laid out.
        QMetaObject::invokeMethod(card, [this, card] { scroll_->ensureWidgetVisible(card, 0, 10); },
                                  Qt::QueuedConnection);
    }
    return QStringLiteral("%1 个用例 · 通过 %2 · 失败 %3 · 跳过 %4")
        .arg(report.size()).arg(passed).arg(failed).arg(skipped);
}

void GtestResults::addCase(const GtestCase& test, const GtestCase* previous, bool expanded)
{
    auto* card = new QWidget;
    card->setObjectName(QStringLiteral("gtestCase"));
    card->setProperty("outcome", outcomeName(test.outcome));
    auto* layout = new QVBoxLayout(card);
    layout->setContentsMargins(11, 8, 9, 9);
    layout->setSpacing(5);

    auto* heading = new QHBoxLayout;
    heading->addWidget(textLabel(test.name, "gtestName"), 1);
    auto* state = new QLabel(outcomeText(test.outcome));
    state->setObjectName(QStringLiteral("gtestBadge"));
    heading->addWidget(state);
    auto* toggle = new QPushButton;
    toggle->setObjectName(QStringLiteral("gtestToggle"));
    toggle->setCheckable(true);
    toggle->setAccessibleName(QStringLiteral("详情 · %1").arg(test.name));
    heading->addWidget(toggle);
    layout->addLayout(heading);

    if (!test.parameter.isEmpty())
        layout->addWidget(textLabel(QStringLiteral("参数  %1").arg(test.parameter), "gtestParameter"));
    if (test.durationMs) {
        auto duration = QStringLiteral("耗时 %1 ms").arg(*test.durationMs, 0, 'f', 1);
        if (previous && previous->durationMs)
            duration += QStringLiteral("  ·  上次 %1 ms").arg(*previous->durationMs, 0, 'f', 1);
        layout->addWidget(textLabel(duration, "gtestMeta"));
    }
    if (previous && previous->outcome != test.outcome) {
        layout->addWidget(textLabel(QStringLiteral("上次 %1 → 本次 %2")
            .arg(outcomeText(previous->outcome), outcomeText(test.outcome)), "gtestChanged"));
    }

    auto* details = new QWidget;
    auto* content = new QVBoxLayout(details);
    content->setContentsMargins(0, 3, 0, 0);
    content->setSpacing(7);
    layout->addWidget(details);
    const auto earlier = previous ? std::optional{*previous} : std::nullopt;
    const auto setExpanded = [this, toggle, details, content, test, earlier](bool visible) {
        if (visible && content->count() == 0)
            addDetails(content, test, earlier ? &*earlier : nullptr);
        details->setVisible(visible);
        toggle->setText(visible ? QStringLiteral("收起") : QStringLiteral("展开"));
    };
    connect(toggle, &QPushButton::toggled, card, setExpanded);
    toggle->setChecked(expanded);
    if (!expanded)
        setExpanded(false);
    cards_->addWidget(card);
}

void GtestResults::addDetails(QVBoxLayout* details, const GtestCase& test, const GtestCase* previous)
{
    for (const auto& diagnostic : test.diagnostics) {
        auto* label = textLabel(diagnostic.text.isEmpty() ? outcomeText(test.outcome) : diagnostic.text,
                                "gtestDiagnostic");
        details->addWidget(label);
        addSourceButton(details, diagnostic.line);
    }

    for (qsizetype index = 0; index < test.observations.size(); ++index) {
        const auto& observation = test.observations.at(index);
        auto* panel = new QWidget;
        panel->setObjectName(QStringLiteral("gtestObservation"));
        auto* content = new QVBoxLayout(panel);
        content->setContentsMargins(9, 6, 9, 6);
        content->setSpacing(4);
        content->addWidget(textLabel(observation.value("message").toString(), "gtestObservationTitle"));

        const auto rows = observation.value("rows").toArray();
        QJsonArray oldRows;
        if (previous && index < previous->observations.size()) {
            const auto& old = previous->observations.at(index);
            if (old.value("message") == observation.value("message"))
                oldRows = old.value("rows").toArray();
        }
        for (qsizetype row = 0; row < rows.size(); ++row) {
            const auto field = rows.at(row).toArray();
            if (field.size() != 2)
                continue;
            const auto name = field.at(0).toString();
            const auto value = field.at(1).toString();
            const auto old = row < oldRows.size() ? oldRows.at(row).toArray() : QJsonArray{};
            QString line = name + QStringLiteral("  ") + value;
            const bool changed = old.size() == 2 && old.at(0) == field.at(0) && old.at(1) != field.at(1);
            if (changed)
                line += QStringLiteral("  · 上次 %1").arg(old.at(1).toString());
            content->addWidget(textLabel(line, changed ? "gtestChanged" : "gtestValue"));
        }
        addSourceButton(content, observation.value("line").toInt());
        details->addWidget(panel);
    }

    if (details->count() == 0) {
        addSourceButton(details, test.definitionLine);
        if (details->count() == 0)
            details->addWidget(textLabel(outcomeText(test.outcome), "gtestMeta"));
    }
}

void GtestResults::addSourceButton(QVBoxLayout* layout, int line)
{
    if (line <= 0)
        return;
    auto* button = new QPushButton(QStringLiteral("定位第 %1 行").arg(line));
    button->setObjectName(QStringLiteral("gtestSource"));
    button->setEnabled(sourceCurrent_);
    button->setToolTip(QStringLiteral("定位本次运行的源码行。编辑后请重新运行。"));
    connect(button, &QPushButton::clicked, this, [this, line] { locate_(line); });
    layout->addWidget(button, 0, Qt::AlignLeft);
}

void GtestResults::setSourceCurrent(bool current)
{
    if (current == sourceCurrent_)
        return;
    sourceCurrent_ = current;
    for (auto* button : findChildren<QPushButton*>(QStringLiteral("gtestSource")))
        button->setEnabled(current);
}
