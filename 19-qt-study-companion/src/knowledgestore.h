#pragma once

#include "documentimport.h"

#include <QDateTime>
#include <QSqlDatabase>
#include <QStringList>
#include <QVariantList>
#include <QVector>
#include <optional>

class QIODevice;

struct KnowledgeBlock {
    qint64 id = 0;
    QString document;
    QString heading;
    QString text;
    QString summary;
    QStringList keywords;
    int firstLine = 0;
    int lastLine = 0;
    int confidence = 0;
    double score = 0;
    int page = 0;
    qint64 documentId = 0;
    QString created;
};

struct KnowledgeImport {
    bool saved = false;
    bool duplicate = false;
    int blocks = 0;
    int conflicts = 0;
    QStringList topics;
    qint64 documentId = 0;
};

struct QuizReviewGap { KnowledgeBlock block; QString terms; bool missed = true; };
struct QuizReviewCard { KnowledgeBlock block; QString term; QString due; bool missed = false; };

enum class RelationshipResult { Unavailable, AlreadyKnown, Saved, NeedsConfirmation, Suppressed };

class KnowledgeStore final
{
public:
    ~KnowledgeStore();
    bool open(const QString &path, bool readOnly = false);
    bool ready() const;
    QVariantList documents(const QString &filter, int offset, bool includeDisabled = true,
                           const QString &source = {}, const QString &type = {}, const QString &status = {}) const;
    QVariantMap documentPage(qint64 id, int page) const;
    int documentPageForLine(qint64 id, int line) const;
    bool setDocumentEnabled(qint64 id, bool enabled);
    bool setDocumentBlockActive(qint64 document, qint64 block, bool active);
    bool setDocumentRemoteAllowed(qint64 id, bool allowed);
    bool setBlockRemoteAllowed(qint64 document, qint64 block, bool allowed);
    bool mayShareDocument(qint64 id) const;
    bool mayShareBlocks(const QList<qint64> &ids) const;
    QVariantMap libraryCapacity() const;
    QVariantList libraryHistory(int offset) const;
    bool rebuildLibraryIndex(qint64 document = 0);
    void refreshSearchIndex();
    std::optional<QString> deleteDocument(qint64 id);
    QVariantList keywordDocuments(const QString &filter) const;
    std::optional<qsizetype> documentLength(qint64 id) const;
    QVariantMap keywordDocument(qint64 id) const;
    qint64 documentSourceId(const QString &name, const QString &sha256, bool pdfImagesChecked = false) const;
    std::optional<QList<DocumentImport::Review>> documentReviews() const;
    bool addDocumentReview(const DocumentImport::Review &review);
    bool hasDocumentReview(const QString &name, const QString &hash) const;
    bool saveDocumentReviewEdits(qint64 id, const QHash<int, DocumentImport::ReviewEdit> &edits);
    bool setDocumentReviewSource(qint64 id, const QString &path);
    bool confirmDocumentReviewPage(qint64 id, int page, const QString &text);
    bool confirmDocumentReviewPages(qint64 id, const QHash<int, QString> &pages);
    bool discardDocumentReview(qint64 id);
    KnowledgeImport learn(const QString &name, const QString &text, int pages = 0,
                          const QString &sourceHash = {}, bool pdfImagesChecked = false, qint64 replaces = 0);
    KnowledgeImport learnReviewedDocument(const DocumentImport::Review &review);
    KnowledgeImport learnChatSummary(const QString &title, const QString &summary);
    QList<KnowledgeBlock> search(const QString &question, int limit,
                                 const QString &model = {}, const QVector<float> &embedding = {},
                                 const QList<qint64> &documentIds = {}, double minimumEvidence = 0.0) const;
    QList<KnowledgeBlock> activeBlocks(const QList<qint64> &ids) const;
    QList<KnowledgeBlock> documentOverviewBlocks(const QList<qint64> &documentIds, int limit = 4) const;
    QVariantList conflicts(const QList<KnowledgeBlock> &related = {}) const;
    int pendingConflictCount() const;
    QList<KnowledgeBlock> recentBlocks(int limit) const;
    QList<KnowledgeBlock> blocksForTopic(const QString &topic, int limit = 24) const;
    QVariantMap topicGraph() const;
    QList<KnowledgeBlock> reviewBlocks(const QDateTime &before) const;
    QList<KnowledgeBlock> unreviewedBlocks(const QDateTime &before) const;
    QList<QuizReviewGap> quizReviewGaps() const;
    QList<QuizReviewCard> quizReviewCards(bool missedOnly, int limit, qint64 document = 0) const;
    int dueQuizReviewCount() const;
    int completedDueReviews(const QDate &date) const;
    bool updateQuizReviewGap(qint64 block, const QString &term, bool needsReview);
    bool scheduleQuizReview(qint64 block, const QString &term, bool recalled);
    bool discardQuizReview(qint64 block, const QString &term);
    bool quizTermAvailable(qint64 block, const QString &term) const;
    QVariantList studyPlan(bool todayOnly, int offset, bool courseSchedule = false) const;
    bool saveStudyTask(qint64 id, const QString &kind, const QString &title, const QDate &date,
                       const QTime &time = {}, bool weekly = false);
    bool completeStudyTask(qint64 id, bool complete);
    bool deleteStudyTask(qint64 id);
    QVariantMap pendingStudyReminder(const QDateTime &localTime) const;
    bool markStudyReminder(qint64 id, const QString &scheduled);
    QVariantList studyNotes(int offset) const;
    bool saveStudyNote(qint64 block, bool highlighted, const QString &note);
    bool recordStudyFocus(int seconds);
    QVariantMap studyReport(const QDate &from, const QDate &through) const;
    bool idleReviewDue() const;
    bool idleReviewContextAvailable(const QString &context) const;
    bool reserveIdleReview(const QString &context, const QString &source);
    QVariantMap correctionFor(const QString &question) const;
    QVariantMap factFor(const QString &question) const;
    bool recordAttention(const QString &topic);
    bool resolveConflict(qint64 id, bool useNew);
    RelationshipResult proposeRelationship(const QString &kind, const QString &content,
                                           const QString &source, bool explicitPreference);
    bool observeRelationship(const QString &signal, const QString &kind, const QString &candidate,
                             const QString &context);
    QVariantList relationshipChanges() const;
    QVariantList memoryPatches(int limit = 20) const;
    bool resolveRelationship(qint64 id, bool accept);
    bool offerInteraction(const QString &kind, const QString &context, int cooldownHours);
    bool recordInteractionFeedback(const QString &kind, bool accepted, int cooldownHours);
    bool correct(const QString &question, const QString &answer, const QList<KnowledgeBlock> &blocks);
    bool reinforce(const QList<KnowledgeBlock> &blocks, const QString &source);
    bool remember(const QString &layer, const QString &type, const QString &text,
                  const QString &source, int confidence, bool confirmed = false);
    QStringList memories(const QString &layer, const QString &type = {}, int limit = 6) const;
    QVariantList memoryEntries(const QString &layer, const QString &filter, int state, int offset) const;
    QVariantList memoryVersions(qint64 id) const;
    QVariantList memoryEvents(int offset) const;
    bool editMemoryEntry(qint64 id, const QString &expected, const QString &replacement);
    bool setMemoryEntryActive(qint64 id, const QString &expected, bool active);
    bool restoreMemoryVersion(qint64 id, const QString &expected, qint64 version);
    bool deleteMemoryEntry(qint64 id, const QString &expected);
    bool writeMemoryExport(QIODevice &file, const QString &character, const QVariantList &preferences) const;
    bool logEvent(const QString &kind, const QString &detail);
    bool adjustConfidence(qint64 block, int delta, const QString &reason);
    void markUsed(const QList<KnowledgeBlock> &blocks);
    bool consolidate();
    QVariantMap growth() const;
    QString setting(const QString &key) const;
    bool setSetting(const QString &key, const QString &value);
    std::optional<QList<KnowledgeBlock>> needsEmbedding(const QString &model) const;
    bool writeEmbeddings(const QList<KnowledgeBlock> &blocks, const QString &model,
                         const QList<QVector<float>> &vectors);

private:
    bool saveDocumentReviewPages(qint64 id, const QHash<int, QString> &pages, bool firstOnly);
    void close();
    bool removeDocumentReview(qint64 id, bool confirmedOnly);
    KnowledgeImport learnDocument(const QString &name, const QString &text, int pages,
                                 const QString &sourceHash, bool pdfImagesChecked, qint64 reviewId, qint64 replaces,
                                 const QString &origin = {});
    bool addMemoryPatch(const QString &layer, const QString &type, const QString &before,
                        const QString &after, const QString &reason);
    bool changeMemoryEntry(qint64 id, const QString &expected, const QString &replacement,
                           std::optional<bool> active, bool hold, const QString &reason);
    bool archiveRelationshipEntries(const QString &kind, qint64 except = 0);
    QSqlDatabase m_db;
    QString m_connection;
    bool m_ready = false;
    bool m_ftsReady = false;
};
