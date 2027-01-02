#pragma once

#include <QPixmap>
#include <QString>
#include <QVector>
#include <QWidget>

struct StartupPoster
{
    QString id;
    QString character;
    QString name;
    QString file;
    QString path;
};

// Frameless editorial cover shown while the local data, character catalog and
// QML scene are prepared. Painting is done directly with QPainter so startup
// does not depend on fonts installed on the user's machine or on QML loading.
class StartupScreen : public QWidget
{
    Q_OBJECT
public:
    explicit StartupScreen(QWidget *parent = nullptr);
    StartupScreen(const QVector<StartupPoster> &posters, int selectedIndex,
                  QWidget *parent = nullptr);
    ~StartupScreen() override;

    static QVector<StartupPoster> readPosterManifest(const QString &manifestPath,
                                                      const QString &basePath);
    static QVector<StartupPoster> availablePosters();

    void setProgress(int percent, const QString &stage);
    int progress() const { return m_progress; }
    QString stageText() const { return m_stage; }
    QString posterId() const { return m_posterId; }
    bool hasPoster() const { return !m_poster.isNull(); }

    // Holds the completed cover briefly, then fades it away after the QML main
    // window has started painting underneath.
    void finish();

protected:
    void paintEvent(QPaintEvent *event) override;

private:
    void initializeWindow();
    void choosePoster(const QVector<StartupPoster> &posters, int selectedIndex);
    void paintLoadingInterface(QPainter &painter) const;

    QPixmap m_poster;
    QString m_posterId;
    int m_progress = 2;
    QString m_stage;
    bool m_finishing = false;
};
