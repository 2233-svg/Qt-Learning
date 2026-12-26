#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QEvent>
#include <QPointer>
#include <QTimer>

namespace {
bool previewWindow(const QWidget* widget)
{
    return widget && widget->isWindow() && widget->isVisible()
        && widget->windowType() != Qt::Popup && widget->windowType() != Qt::ToolTip;
}

class WidgetObserver final : public QObject {
public:
    explicit WidgetObserver(QApplication& app) : QObject(&app), app_(app)
    {
        refresh_.setInterval(100);
        refresh_.setSingleShot(true);
        connect(&refresh_, &QTimer::timeout, this, &WidgetObserver::capture);
        app_.installEventFilter(this);
        capture();
    }

protected:
    bool eventFilter(QObject* object, QEvent* event) override
    {
        if (capturing_)
            return false;
        switch (event->type()) {
        case QEvent::Show:
        case QEvent::WindowActivate:
        case QEvent::Hide:
        case QEvent::Resize:
        case QEvent::Move:
        case QEvent::EnabledChange:
        case QEvent::LayoutRequest:
        case QEvent::UpdateRequest:
        case QEvent::Paint:
            break;
        default:
            return false;
        }
        if (auto* widget = qobject_cast<QWidget*>(object)) {
            auto* window = widget->window();
            if (previewWindow(window)
                && (!previewWindow(window_) || event->type() == QEvent::WindowActivate))
                window_ = window;
            if ((window == window_ || previewWindow(window)) && !refresh_.isActive())
                refresh_.start();
        }
        return false;
    }

private:
    void capture()
    {
        if (!previewWindow(window_)) {
            window_ = app_.activeWindow();
            if (!previewWindow(window_)) {
                for (auto* candidate : app_.topLevelWidgets()) {
                    if (previewWindow(candidate)) {
                        window_ = candidate;
                        break;
                    }
                }
            }
        }
        if (!previewWindow(window_))
            return;

        capturing_ = true;
        auto frame = lesson::detail::widgetFrame(*window_, QStringLiteral("运行中的窗口"));
        capturing_ = false;
        if (frame.isEmpty())
            return;
        frame["kind"] = "live-widget";
        const auto encoded = QJsonDocument(frame).toJson(QJsonDocument::Compact);
        if (encoded != previous_) {
            previous_ = encoded;
            trace::writeFrame(encoded.toStdString());
        }
    }

    QApplication& app_;
    QPointer<QWidget> window_;
    QTimer refresh_;
    QByteArray previous_;
    bool capturing_ = false;
};

void observeWidgets()
{
    auto* app = QCoreApplication::instance();
    QTimer::singleShot(0, app, [app] {
        if (auto* widgets = qobject_cast<QApplication*>(app))
            new WidgetObserver(*widgets);
    });
}
Q_COREAPP_STARTUP_FUNCTION(observeWidgets)
}
