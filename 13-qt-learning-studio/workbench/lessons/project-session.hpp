#pragma once

#include <QString>
#include <QStringList>

class StudioSession {
public:
    bool send(QString input);
    void finish(int request);
    void cancel();
    bool save(const QString& path) const;
    bool load(const QString& path);

    QStringList messages;
    int generation = 0;
    bool pending = false;
};
