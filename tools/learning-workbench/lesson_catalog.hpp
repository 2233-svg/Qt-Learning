#pragma once

#include <QList>
#include <QStringList>

struct LessonEntry {
    QString id;
    QString section;
    QString title;
    QString goal;
    QString exercise;
    QString expected;
    QString prediction;
    QString inputLabel;
    int inputDefault = 5;
    QString source;
    QStringList modules;
    QStringList extraSources;
    QStringList includes;
    QStringList arguments;
    QStringList supersededStarterHashes;
    int standard = 20;
    bool googleTest = false;
    bool sockets = false;
    bool runnable = false;
};

struct LearningCourse {
    QString id;
    QString title;
    QStringList view;
    QList<LessonEntry> lessons;
};

QString repositoryPath();
QString courseFile(const QString& relativePath);
QList<LearningCourse> loadCourses(QString* error, const QString& onlyCourse = {});
QString lessonSource(const LessonEntry& lesson);
