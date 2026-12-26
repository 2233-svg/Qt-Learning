#pragma once

#include <QList>
#include <QStringList>

struct LessonEntry;

struct PracticeTarget {
    QString source;
    QStringList arguments;
    bool matches(const LessonEntry& lesson) const;
};

struct ProjectOutcome {
    QString id;
    QString label;
};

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
    QStringList editableSources;
    QStringList shaders;
    QList<ProjectOutcome> outcomes;
    QStringList includes;
    QStringList arguments;
    QStringList supersededStarterHashes;
    QString priorDraftId;
    QList<PracticeTarget> practiceTargets;
    int standard = 20;
    bool googleTest = false;
    bool sockets = false;
    bool automoc = false;
    bool nativeGraphics = false;
    bool interactive = false;
    bool runnable = false;
    bool projectTask = false;
};

struct LearningCourse {
    QString id;
    QString title;
    QStringList view;
    QList<LessonEntry> lessons;
    bool chapterNavigation = false;
    int editorShare = 52;
    bool showPlayback = false;
    QString feedbackTitle;
};

QString repositoryPath();
QString courseFile(const QString& relativePath);
QList<LearningCourse> loadCourses(QString* error, const QString& onlyCourse = {});
QString lessonSource(const LessonEntry& lesson);
