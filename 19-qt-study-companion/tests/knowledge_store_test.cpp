#include "knowledgestore.h"
#include "reviewschedule.h"
#include "studyquery.h"

#include <QBuffer>
#include <QElapsedTimer>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSqlError>
#include <QSqlQuery>
#include <QTemporaryDir>
#include <QTest>
#include <QUuid>
#include <algorithm>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#include <psapi.h>
#endif

namespace
{
class FixtureDatabase
{
public:
    explicit FixtureDatabase(const QString &path)
        : connection(QUuid::createUuid().toString()), db(QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), connection))
    {
        db.setDatabaseName(path);
    }

    ~FixtureDatabase()
    {
        db = {};
        QSqlDatabase::removeDatabase(connection);
    }

    const QString connection;
    QSqlDatabase db;
};
}

class KnowledgeStoreTest : public QObject
{
    Q_OBJECT

private slots:
    void resumesOcrAfterReopenAndRecoversFromWriteFailure();
    void confirmsOcrBatchesOutOfOrderAndRollsBackOnFailure();
    void savesPendingOcrEditsAndSourceWithoutConfirming();
    void searchFindsShortTermsAndSemanticMatches();
    void savesChatSummariesForSearchWithoutCreatingReviewItems();
    void excludesWeakAndTitleOnlyEvidence();
    void synchronizesFullTextIndexWithImportedSources();
    void filtersLibraryAndRebuildsIndexesWithoutLosingReferences();
    void enforcesAndInheritsDocumentAndFragmentSharingRules();
    void managesMemoryVersionsAndExportsAConsistentSnapshot();
    void conflictLookupUsesOnlyReturnedBlocks();
    void replacesOnlyAfterSuccessfulCommit();
    void deletesDocumentsWithoutReusingCitationIds();
    void rotatesIdleReviewAndTracksQuizGaps();
    void schedulesQuizReviewsFromAnswerHistory();
    void storesStudyPlanNotesAndReviewProgress();
    void schedulesCoursesAndDeduplicatesCalendarReminders();
    void searchWithLargeCollection();
    void buildsBoundedTopicGraphAndTopicReviewSources();
    void overviewBlocksSampleScopedDocumentsWithoutKeywords();
    void recognizesLibraryAndOverviewRequests();
};

void KnowledgeStoreTest::enforcesAndInheritsDocumentAndFragmentSharingRules()
{
    QTemporaryDir directory;
    const auto path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    const auto first = store.learn(QStringLiteral("课程笔记"), QStringLiteral("Observer signal subscribers disconnect when destroyed."));
    const auto second = store.learn(QStringLiteral("附录"), QStringLiteral("An IPv6 address represents a 128-bit network interface address."));
    QVERIFY(first.saved && second.saved);
    const auto blockId = [&](qint64 id) {
        return store.documentPage(id, 1).value(QStringLiteral("blocks")).toList().value(0).toMap()
            .value(QStringLiteral("id")).toLongLong();
    };
    const auto primary = blockId(first.documentId);
    const auto appendix = blockId(second.documentId);
    QVERIFY(primary > 0 && appendix > 0);
    QVERIFY(store.mayShareBlocks({primary, appendix}));
    QVERIFY(!store.setBlockRemoteAllowed(second.documentId, primary, false));
    QVERIFY(store.setBlockRemoteAllowed(first.documentId, primary, false));
    QVERIFY(!store.mayShareBlocks({primary, appendix}));
    QVERIFY(store.mayShareBlocks({appendix}));
    QVERIFY(!store.mayShareDocument(first.documentId));
    const auto local = store.search(QStringLiteral("Observer signal subscribers"), 4, {}, {}, {first.documentId});
    QVERIFY(!local.isEmpty() && local.first().id == primary);
    QVERIFY(store.setDocumentRemoteAllowed(second.documentId, false));
    QVERIFY(!store.mayShareBlocks({appendix}));
    QVERIFY(store.setDocumentRemoteAllowed(second.documentId, true));
    QVERIFY(store.mayShareBlocks({appendix}));
    const auto replacement = store.learn(QStringLiteral("课程笔记"), QStringLiteral("Observer subscribers disconnect automatically on destruction."),
        0, {}, false, first.documentId);
    QVERIFY(replacement.saved);
    QVERIFY(!store.documentPage(replacement.documentId, 1).value(QStringLiteral("remoteAllowed")).toBool());
    QVERIFY(!store.mayShareBlocks({blockId(replacement.documentId)}));
    KnowledgeStore reopened;
    QVERIFY(reopened.open(path));
    QVERIFY(!reopened.mayShareDocument(replacement.documentId));
}

void KnowledgeStoreTest::schedulesCoursesAndDeduplicatesCalendarReminders()
{
    QTemporaryDir dir;
    const auto path = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    const auto today = QDate::currentDate();
    const auto time = QDateTime(today, QTime(10, 30));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    QVERIFY(store.saveStudyTask(0, QStringLiteral("task"), QStringLiteral("Submit lab notes"), today, QTime(9, 0)));
    QVERIFY(store.saveStudyTask(0, QStringLiteral("class"), QStringLiteral("Circuits lab"), today.addDays(-14), QTime(10, 0), true));
    QVERIFY(store.saveStudyTask(0, QStringLiteral("class"), QStringLiteral("Tomorrow's class"), today.addDays(1), QTime(9, 0)));
    QVERIFY(store.saveStudyTask(0, QStringLiteral("task"), QStringLiteral("Undated hour"), today));
    QCOMPARE(store.studyPlan(false, 0, true).size(), 2);

    const auto task = store.pendingStudyReminder(time);
    QCOMPARE(task.value(QStringLiteral("title")).toString(), QStringLiteral("Submit lab notes"));
    QVERIFY(store.markStudyReminder(task.value(QStringLiteral("id")).toLongLong(), task.value(QStringLiteral("scheduled")).toString()));
    QVERIFY(store.open(path));
    const auto course = store.pendingStudyReminder(time);
    QCOMPARE(course.value(QStringLiteral("title")).toString(), QStringLiteral("Circuits lab"));
    const auto courseId = course.value(QStringLiteral("id")).toLongLong();
    const auto occurrence = course.value(QStringLiteral("scheduled")).toString();
    QCOMPARE(occurrence, today.toString(Qt::ISODate) + QStringLiteral("T10:00"));
    QVERIFY(store.markStudyReminder(courseId, occurrence));
    QVERIFY(store.pendingStudyReminder(time).isEmpty());

    QVERIFY(store.completeStudyTask(courseId, true));
    const auto courseList = store.studyPlan(false, 0, true);
    QCOMPARE(courseList.last().toMap().value(QStringLiteral("date")).toString(), today.addDays(7).toString(Qt::ISODate));
    QVERIFY(courseList.last().toMap().value(QStringLiteral("canUndo")).toBool());
    QCOMPARE(store.studyReport(today, today).value(QStringLiteral("tasksDone")).toInt(), 1);
    QVERIFY(!store.completeStudyTask(courseId, true));
    QVERIFY(store.completeStudyTask(courseId, false));
    QCOMPARE(store.studyReport(today, today).value(QStringLiteral("tasksDone")).toInt(), 0);
    QVERIFY(store.pendingStudyReminder(time).isEmpty());
}

void KnowledgeStoreTest::managesMemoryVersionsAndExportsAConsistentSnapshot()
{
    QTemporaryDir dir;
    const auto path = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    const auto structured = QStringLiteral("structured");
    const auto fact = QStringLiteral("fact");
    const auto original = QStringLiteral("Mutex A protects the queue.");
    const auto retired = QStringLiteral("The old answer used mutex B.");
    const auto source = QStringLiteral("Local lesson");
    QVERIFY(store.remember(structured, fact, original, source, 1));
    const auto list = store.memoryEntries(structured, source, 1, 0);
    QCOMPARE(list.size(), 1);
    const auto id = list.first().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(!store.editMemoryEntry(id, QStringLiteral("stale"), retired));
    QVERIFY(store.editMemoryEntry(id, original, retired));
    QCOMPARE(store.memories(structured, fact), QStringList{retired});
    QVERIFY(store.setMemoryEntryActive(id, retired, false));
    QVERIFY(store.remember(structured, fact, retired, source, 2));
    QVERIFY(store.memories(structured, fact).isEmpty());
    QCOMPARE(store.memoryEntries(structured, {}, 0, 0).size(), 1);
    const auto versions = store.memoryVersions(id);
    QCOMPARE(versions.size(), 2);
    const auto first = versions.last().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(store.restoreMemoryVersion(id, retired, first));
    QCOMPARE(store.memories(structured, fact), QStringList{original});

    const auto relation = QStringLiteral("relation");
    const auto tone = QStringLiteral("tone");
    const auto shortReplies = QStringLiteral("Keep answers brief.");
    const auto detailedReplies = QStringLiteral("Explain the details.");
    QCOMPARE(store.proposeRelationship(tone, shortReplies, source, true), RelationshipResult::Saved);
    const auto old = store.memoryEntries(relation, {}, 1, 0).first().toMap().value(QStringLiteral("id")).toLongLong();
    QCOMPARE(store.proposeRelationship(tone, detailedReplies, source, true), RelationshipResult::NeedsConfirmation);
    const auto proposal = store.relationshipChanges().first().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(store.resolveRelationship(proposal, true));
    QCOMPARE(store.memories(relation, tone), QStringList{detailedReplies});
    const auto archived = store.memoryVersions(old).first().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(!store.restoreMemoryVersion(id, original, archived));
    QVERIFY(store.restoreMemoryVersion(old, shortReplies, archived));
    QCOMPARE(store.memories(relation, tone), QStringList{shortReplies});
    QCOMPARE(store.memoryEntries(relation, {}, 0, 0).size(), 1);

    QVERIFY(store.logEvent(QStringLiteral("focus"), QStringLiteral("Completed a focus session.")));
    QVERIFY(store.logEvent(QStringLiteral("library_delete"), QStringLiteral("Library trace")));
    QCOMPARE(store.memoryEvents(0).size(), 2);
    QCOMPARE(store.memoryEvents(0).first().toMap().value(QStringLiteral("kind")).toString(), QStringLiteral("focus"));
    QVERIFY(store.deleteMemoryEntry(id, original));
    QVERIFY(store.memoryVersions(id).isEmpty());
    QVERIFY(store.remember(structured, fact, QStringLiteral("A semaphore counts permits."), source, 1));
    QVERIFY(store.memoryEntries(structured, {}, 1, 0).first().toMap().value(QStringLiteral("id")).toLongLong() > id);
    QVERIFY(store.open(path));
    QCOMPARE(store.memories(relation, tone), QStringList{shortReplies});

    KnowledgeStore reader;
    QVERIFY(reader.open(path, true));
    QBuffer buffer;
    QVERIFY(buffer.open(QIODevice::WriteOnly));
    QVERIFY(reader.writeMemoryExport(buffer, QStringLiteral("fixture-role"), {QStringLiteral("Use examples.")}));
    const auto archive = QJsonDocument::fromJson(buffer.data()).object();
    QCOMPARE(archive.value(QStringLiteral("events")).toArray().size(), 2);
    QCOMPARE(archive.value(QStringLiteral("memories")).toArray().size(), 3);
    QCOMPARE(archive.value(QStringLiteral("overview")).toObject().value(QStringLiteral("character")).toString(), QStringLiteral("fixture-role"));
    QVERIFY(!buffer.data().contains(original.toUtf8()));
    QVERIFY(!buffer.data().contains(retired.toUtf8()));
    QVERIFY(!buffer.data().contains("Library trace"));
}

void KnowledgeStoreTest::storesStudyPlanNotesAndReviewProgress()
{
    QTemporaryDir dir;
    const auto path = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    const auto today = QDate::currentDate();
    KnowledgeStore store;
    QVERIFY(store.open(path));
    QVERIFY(!store.saveStudyTask(0, QStringLiteral("class"), QStringLiteral("Invalid"), {}));
    QVERIFY(store.saveStudyTask(0, QStringLiteral("goal"), QStringLiteral("Review electrical circuits"), today));
    QVERIFY(store.saveStudyTask(0, QStringLiteral("class"), QStringLiteral("Lab"), today.addDays(1)));
    QCOMPARE(store.studyPlan(false, 0).size(), 2);
    const auto tasks = store.studyPlan(true, 0);
    QCOMPARE(tasks.size(), 1);
    const auto task = tasks.first().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(store.saveStudyTask(task, QStringLiteral("goal"), QStringLiteral("Review series circuits"), today));
    QVERIFY(store.completeStudyTask(task, true));

    const auto document = store.learn(QStringLiteral("Circuits"), QStringLiteral("In a series circuit, current is shared by every component."));
    QVERIFY(document.saved);
    const auto blocks = store.search(QStringLiteral("series circuit"), 1);
    QCOMPARE(blocks.size(), 1);
    const auto block = blocks.first().id;
    const auto term = QStringLiteral("current");
    QVERIFY(!store.saveStudyNote(block + 1, true, QStringLiteral("Missing")));
    QVERIFY(store.saveStudyNote(block, true, QStringLiteral("Compare with parallel circuits")));
    const auto page = store.documentPage(document.documentId, 1);
    const auto annotated = page.value(QStringLiteral("blocks")).toList().first().toMap();
    QCOMPARE(annotated.value(QStringLiteral("id")).toLongLong(), block);
    QVERIFY(annotated.value(QStringLiteral("highlighted")).toBool());
    QCOMPARE(annotated.value(QStringLiteral("note")).toString(), QStringLiteral("Compare with parallel circuits"));

    QVERIFY(store.updateQuizReviewGap(block, term, true));
    QVERIFY(store.reserveIdleReview(QStringLiteral("quiz:%1").arg(block), QStringLiteral("fixture")));
    QVERIFY(store.quizReviewGaps().isEmpty());
    QCOMPARE(store.dueQuizReviewCount(), 1);
    QCOMPARE(store.quizReviewCards(false, 3, document.documentId).first().term, term);
    QVERIFY(store.quizReviewCards(false, 3, document.documentId + 1).isEmpty());
    QVERIFY(store.scheduleQuizReview(block, term, false));
    QCOMPARE(store.dueQuizReviewCount(), 0);
    QCOMPARE(store.quizReviewCards(true, 3).size(), 1);
    QVERIFY(store.scheduleQuizReview(block, term, true));
    QVERIFY(store.quizReviewCards(true, 3).isEmpty());
    QVERIFY(store.recordStudyFocus(1500));

    QVERIFY(store.open(path));
    QVERIFY(store.studyPlan(true, 0).first().toMap().value(QStringLiteral("done")).toBool());
    QCOMPARE(store.studyNotes(0).size(), 1);
    const auto report = store.studyReport(today.addDays(-6), today);
    QCOMPARE(report.value(QStringLiteral("focusSeconds")).toInt(), 1500);
    QCOMPARE(report.value(QStringLiteral("focusSessions")).toInt(), 1);
    QCOMPARE(report.value(QStringLiteral("tasksDone")).toInt(), 1);
    QCOMPARE(report.value(QStringLiteral("reviews")).toInt(), 2);
    QCOMPARE(report.value(QStringLiteral("recalled")).toInt(), 1);
    QCOMPARE(report.value(QStringLiteral("dueReviewed")).toInt(), 1);
    QVERIFY(store.deleteDocument(document.documentId).has_value());
    QVERIFY(store.studyNotes(0).isEmpty());
    QVERIFY(store.completeStudyTask(task, false));
    QVERIFY(!store.studyPlan(true, 0).first().toMap().value(QStringLiteral("done")).toBool());
    QVERIFY(store.deleteStudyTask(task));
    QVERIFY(store.studyPlan(true, 0).isEmpty());
}

void KnowledgeStoreTest::savesChatSummariesForSearchWithoutCreatingReviewItems()
{
    QTemporaryDir dir;
    KnowledgeStore store;
    QVERIFY(store.open(dir.filePath(QStringLiteral("knowledge.sqlite3"))));
    const auto title = QStringLiteral("Sketch solver degrees of freedom");
    const auto text = QStringLiteral("A sketch solver leaves one degree of freedom when a fixed-size circle can slide along a line.");
    const auto learned = store.learnChatSummary(title, text);
    QVERIFY(learned.saved);
    QVERIFY(!learned.duplicate);
    const auto results = store.search(QStringLiteral("sketch solver degrees of freedom"), 4);
    QCOMPARE(results.size(), 1);
    QCOMPARE(results.first().documentId, learned.documentId);
    QCOMPARE(results.first().text, text);
    QVERIFY(store.learnChatSummary(title, text).duplicate);
    QVERIFY(store.learnChatSummary(title, QStringLiteral(
        "A sketch solver leaves zero degrees of freedom when a fixed-size circle can no longer slide along a line.")).saved);
    QCOMPARE(store.pendingConflictCount(), 0);
}

void KnowledgeStoreTest::excludesWeakAndTitleOnlyEvidence()
{
    QTemporaryDir dir;
    KnowledgeStore store;
    QVERIFY(store.open(dir.filePath(QStringLiteral("knowledge.sqlite3"))));
    const auto irrelevant = store.learn(QStringLiteral("Mars transit duration notes.pdf"),
        QStringLiteral("Calibration requires inventory and a completed checklist."));
    const auto relevant = store.learn(QStringLiteral("Mission.pdf"),
        QStringLiteral("Instrument check.\fMars transit duration was seven months."), 2, QString(64, u'a'));
    QVERIFY(irrelevant.saved);
    QVERIFY(relevant.saved);
    const QString question = QStringLiteral("Mars transit duration");
    QVERIFY(!store.search(question, 4, {}, {}, {irrelevant.documentId}).isEmpty());
    QVERIFY(store.search(question, 4, {}, {}, {irrelevant.documentId}, 0.35).isEmpty());
    const auto results = store.search(question, 4, {}, {}, {}, 0.35);
    QCOMPARE(results.size(), 1);
    QCOMPARE(results.first().documentId, relevant.documentId);
    QCOMPARE(results.first().page, 2);

    const auto attachment = store.learn(QStringLiteral("flight.html"),
        QStringLiteral("FLIGHT873 belongs to the planet Venus in this document."));
    QVERIFY(attachment.saved);
    const auto passages = store.search(QStringLiteral("查找 FLIGHT873 对应的行星"), 4, {}, {}, {attachment.documentId}, 0.20);
    QCOMPARE(passages.size(), 1);
    QVERIFY(passages.first().text.contains(QStringLiteral("Venus")));

    const QString weakQuestion = QStringLiteral("calibration frequency voltage tolerances expected values");
    const auto candidates = store.search(weakQuestion, 4);
    QVERIFY(!candidates.isEmpty());
    QVERIFY(store.adjustConfidence(candidates.first().id, 2, QStringLiteral("fixture")));
    QVERIFY(store.search(weakQuestion, 4, {}, {}, {}, 0.35).isEmpty());
}

void KnowledgeStoreTest::schedulesQuizReviewsFromAnswerHistory()
{
    // Reference: py-fsrs 6.3.5, default weights and no learning steps or fuzz.
    ReviewSchedule::Card state;
    state = ReviewSchedule::review(state, 0, true);
    QCOMPARE(ReviewSchedule::interval(state), 2);
    state = ReviewSchedule::review(state, 2, true);
    QVERIFY(qAbs(state.stability - 10.964332335820698) < 1e-9);
    state = ReviewSchedule::review(state, 7, false);
    QCOMPARE(ReviewSchedule::interval(state), 1);
    state = ReviewSchedule::review(state, 1, true);
    QVERIFY(qAbs(state.stability - 3.479415532166818) < 1e-9);

    QTemporaryDir dir;
    const auto path = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    QVERIFY(store.learn(QStringLiteral("review.md"), QStringLiteral("Checkpointing copies transactions.")).saved);
    const auto block = store.recentBlocks(1).first();
    const auto term = QStringLiteral("Checkpointing");
    QVERIFY(store.updateQuizReviewGap(block.id, term, true));
    QCOMPARE(store.quizReviewGaps().size(), 1);
    QVERIFY(store.scheduleQuizReview(block.id, term, false));
    QVERIFY(!store.quizTermAvailable(block.id, term));
    QVERIFY(store.quizReviewGaps().isEmpty());

    FixtureDatabase fixture(path);
    QVERIFY(fixture.db.open());
    QSqlQuery query(fixture.db);
    QVERIFY(query.exec(QStringLiteral("UPDATE quiz_schedule SET due='2000-01-01T00:00:00.000Z'")));
    KnowledgeStore reopened;
    QVERIFY(reopened.open(path, true));
    QVERIFY(reopened.quizTermAvailable(block.id, term));
    const auto reviews = reopened.quizReviewGaps();
    QCOMPARE(reviews.size(), 1);
    QVERIFY(reviews.first().missed);
    QVERIFY(store.scheduleQuizReview(block.id, term, true));
    QVERIFY(!reopened.quizTermAvailable(block.id, term));
    QVERIFY(store.deleteDocument(block.documentId).has_value());
    QVERIFY(query.exec(QStringLiteral("SELECT count(*) FROM quiz_schedule")));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toInt(), 0);
}

void KnowledgeStoreTest::synchronizesFullTextIndexWithImportedSources()
{
    QTemporaryDir dir;
    const auto path = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    QVERIFY(store.learn(QStringLiteral("first.cpp"), QStringLiteral("int replayCursor = 17;")).saved);
    QVERIFY(store.learn(QStringLiteral("second.cpp"), QStringLiteral("int replayCursor = 49;")).saved);
    const auto docs = store.recentBlocks(2);
    QCOMPARE(docs.size(), 2);
    const auto scope = docs.first().documentId;
    const auto token = QStringLiteral("replayCursor");
    auto result = store.search(token, 4, {}, {}, {scope});
    QCOMPARE(result.size(), 1);
    QCOMPARE(result.first().documentId, scope);
    QCOMPARE(result.first().text, QStringLiteral("int replayCursor = 49;"));

    FixtureDatabase fixture(path);
    QVERIFY(fixture.db.open());
    QSqlQuery query(fixture.db);
    if (query.exec(QStringLiteral("SELECT count(*) FROM knowledge_fts_v1 WHERE knowledge_fts_v1 MATCH 'replaycursor'"))) {
        QVERIFY(query.next());
        QCOMPARE(query.value(0).toInt(), 2);
    }
    query.finish();
    QVERIFY(store.deleteDocument(scope).has_value());
    KnowledgeStore reader;
    QVERIFY(reader.open(path, true));
    QVERIFY(reader.search(token, 4, {}, {}, {scope}).isEmpty());
    QCOMPARE(reader.search(token, 4).size(), 1);
}

void KnowledgeStoreTest::filtersLibraryAndRebuildsIndexesWithoutLosingReferences()
{
    QTemporaryDir dir;
    const auto database = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(database));
    const QString token = QStringLiteral("replayCursor");
    const auto hash = QString(64, u'a');
    const auto text = QStringLiteral("A replayCursor marks the next event to process.");
    const auto file = store.learn(QStringLiteral("first.pdf"), text, 1, hash);
    const auto summary = store.learnChatSummary(QStringLiteral("Chat summary"), QStringLiteral("FIFO queues preserve arrival order."));
    const auto archived = store.learn(QStringLiteral("notes.zip!/article.txt"), QStringLiteral("A mailbox holds messages."), 0, hash);
    const auto pasted = store.learn(QStringLiteral("Bench notes"), QStringLiteral("A mutex protects an invariant."));
    QVERIFY(file.saved && summary.saved && archived.saved && pasted.saved);
    QVERIFY(store.learn(QStringLiteral("first.pdf"), text, 1, hash).duplicate);
    QCOMPARE(store.libraryHistory(0).first().toMap().value(QStringLiteral("kind")).toString(), QStringLiteral("library_duplicate"));
    QCOMPARE(store.documents({}, 0, true, QStringLiteral("file"), QStringLiteral("pdf")).size(), 1);
    QCOMPARE(store.documents({}, 0, true, QStringLiteral("chat"), QStringLiteral("text")).size(), 1);
    QCOMPARE(store.documents({}, 0, true, QStringLiteral("archive")).size(), 1);
    QCOMPARE(store.documents({}, 0, true, QStringLiteral("text")).size(), 1);
    QVERIFY(store.setDocumentEnabled(archived.documentId, false));
    QCOMPARE(store.documents({}, 0, true, {}, {}, QStringLiteral("disabled")).size(), 1);
    QCOMPARE(store.libraryCapacity().value(QStringLiteral("documents")).toInt(), 4);
    QCOMPARE(store.libraryCapacity().value(QStringLiteral("enabled")).toInt(), 3);

    const auto before = store.search(token, 1);
    QCOMPARE(before.size(), 1);
    const auto id = before.first().id;
    QVERIFY(store.saveStudyNote(id, true, QStringLiteral("Preserve this note.")));
    QVERIFY(!store.setDocumentBlockActive(summary.documentId, id, false));
    QVERIFY(store.setDocumentBlockActive(file.documentId, id, false));
    QVERIFY(store.search(token, 1).isEmpty());
    QCOMPARE(store.documentPage(file.documentId, 1).value(QStringLiteral("blocks")).toList().first().toMap()
        .value(QStringLiteral("excerpt")).toString(), text);
    QVERIFY(store.setDocumentBlockActive(file.documentId, id, true));

    FixtureDatabase fixture(database);
    QVERIFY(fixture.db.open());
    QSqlQuery query(fixture.db);
    if (!query.exec(QStringLiteral("SELECT rowid FROM knowledge_fts_v1 LIMIT 0")))
        QSKIP("The installed SQLite plugin does not support FTS5");
    query.finish();
    QVERIFY(query.exec(QStringLiteral("UPDATE blocks SET embedding=X'0000803F',embedding_model='fixture'")));
    QVERIFY(query.exec(QStringLiteral("DELETE FROM knowledge_fts_v1 WHERE rowid=%1").arg(id)));
    QVERIFY(store.search(token, 1).isEmpty());
    QVERIFY(store.rebuildLibraryIndex(file.documentId));
    const auto repaired = store.search(token, 1);
    QCOMPARE(repaired.size(), 1);
    QCOMPARE(repaired.first().id, id);
    QCOMPARE(store.studyNotes(0).first().toMap().value(QStringLiteral("note")).toString(), QStringLiteral("Preserve this note."));
    QVERIFY(query.exec(QStringLiteral("SELECT count(*) FROM blocks WHERE embedding_model='fixture'")));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toInt(), 3);
    query.finish();

    QVERIFY(query.exec(QStringLiteral("CREATE TRIGGER refuse_index_clear BEFORE UPDATE OF embedding ON blocks "
                                     "BEGIN SELECT raise(ABORT,'fixture'); END")));
    QVERIFY(!store.rebuildLibraryIndex());
    QCOMPARE(store.search(token, 1).size(), 1);
    QVERIFY(query.exec(QStringLiteral("DROP TRIGGER refuse_index_clear")));
    QVERIFY(store.rebuildLibraryIndex());
    QVERIFY(query.exec(QStringLiteral("SELECT count(*) FROM blocks WHERE embedding_model='fixture'")));
    QVERIFY(query.next());
    QCOMPARE(query.value(0).toInt(), 0);
    query.finish();
    QVERIFY(store.deleteDocument(file.documentId).has_value());
    QCOMPARE(store.libraryHistory(0).first().toMap().value(QStringLiteral("kind")).toString(), QStringLiteral("library_delete"));
}

void KnowledgeStoreTest::resumesOcrAfterReopenAndRecoversFromWriteFailure()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const QString path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    const QString name = QStringLiteral("扫描件.pdf");
    const QString hash(64, u'c');
    const DocumentImport::Review initial{name, hash,
        {QStringLiteral("待核对第一段"), QStringLiteral("待核对第二段")}, {0, 1}, 2,
        {{0, QStringLiteral("第一段原文字层")}, {1, QStringLiteral("第二段原文字层")}}, true};
    qint64 id = 0;
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        QVERIFY(store.addDocumentReview(initial));
        const auto drafts = store.documentReviews();
        QVERIFY(drafts && drafts->size() == 1);
        id = drafts->first().id;
        QVERIFY(id > 0);
        QVERIFY(!store.learnReviewedDocument(drafts->first()).saved);
        QVERIFY(!store.confirmDocumentReviewPage(id, 1, QStringLiteral("跳过前页")));
        QVERIFY(store.confirmDocumentReviewPage(id, 0, QStringLiteral("已核对第一段")));
        QVERIFY(!store.confirmDocumentReviewPage(id, 0, QStringLiteral("过期的编辑内容")));
        QVERIFY(store.search(QStringLiteral("已核对第一段"), 4).isEmpty());
    }
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        const auto drafts = store.documentReviews();
        QVERIFY(drafts && drafts->size() == 1);
        QCOMPARE(drafts->first().id, id);
        QCOMPARE(drafts->first().checks, QList<int>{1});
        QCOMPARE(drafts->first().pages.first(), QStringLiteral("已核对第一段"));
        QCOMPARE(drafts->first().selectableText.value(1), QStringLiteral("第二段原文字层"));
        QVERIFY(store.confirmDocumentReviewPage(id, 1, QStringLiteral("已核对第二段")));
    }
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        const auto drafts = store.documentReviews();
        QVERIFY(drafts && drafts->size() == 1 && drafts->first().checks.isEmpty());
        FixtureDatabase writer(path);
        QVERIFY(writer.db.open());
        QSqlQuery query(writer.db);
        QVERIFY(query.exec(QStringLiteral("CREATE TRIGGER reject_import BEFORE INSERT ON blocks "
                                           "BEGIN SELECT RAISE(ABORT,'fixture'); END")));
        QVERIFY(!store.learnReviewedDocument(drafts->first()).saved);
        const auto afterFailure = store.documentReviews();
        QVERIFY(afterFailure && afterFailure->size() == 1);
        QCOMPARE(afterFailure->first().pages.last(), QStringLiteral("已核对第二段"));
        QCOMPARE(store.documentSourceId(name, hash, true), 0);
        QVERIFY(query.exec(QStringLiteral("DROP TRIGGER reject_import")));
        QVERIFY(store.learnReviewedDocument(afterFailure->first()).saved);
        const auto afterSuccess = store.documentReviews();
        QVERIFY(afterSuccess && afterSuccess->isEmpty());
        QVERIFY(store.documentSourceId(name, hash, true) > 0);
        const auto results = store.search(QStringLiteral("已核对第二段"), 4);
        QVERIFY(!results.isEmpty());
        QCOMPARE(results.first().page, 2);
        QVERIFY(!store.learnReviewedDocument(afterFailure->first()).saved);
        QVERIFY(store.addDocumentReview(initial));
        const auto next = store.documentReviews();
        QVERIFY(next && next->size() == 1 && next->first().id > id);
        QVERIFY(store.discardDocumentReview(next->first().id));
        QVERIFY(store.addDocumentReview(initial));
        const auto duplicate = store.documentReviews();
        QVERIFY(duplicate && duplicate->size() == 1);
        const auto duplicateId = duplicate->first().id;
        QVERIFY(store.confirmDocumentReviewPage(duplicateId, 0, QStringLiteral("已核对第一段")));
        QVERIFY(store.confirmDocumentReviewPage(duplicateId, 1, QStringLiteral("已核对第二段")));
        const auto approved = store.documentReviews();
        QVERIFY(approved && approved->size() == 1);
        QVERIFY(store.learnReviewedDocument(approved->first()).duplicate);
        QVERIFY(query.exec(QStringLiteral("SELECT count(*) FROM document_review_pages")));
        QVERIFY(query.next());
        QCOMPARE(query.value(0).toInt(), 0);
    }
}

void KnowledgeStoreTest::searchFindsShortTermsAndSemanticMatches()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    KnowledgeStore store;
    QVERIFY(store.open(directory.filePath(QStringLiteral("knowledge.sqlite3"))));
    QVERIFY(store.learn(QStringLiteral("服务指南.pdf"), QStringLiteral("先运行 PREFIXFIX42。\f完成备份后恢复数据库。"),
                        2, QString(64, u'a'), true).saved);
    QVERIFY(store.learn(QStringLiteral("迁移手册.txt"), QStringLiteral("准备新的环境和访问凭据。")).saved);
    QCOMPARE(store.keywordDocuments({}).size(), 2);
    const auto documents = store.keywordDocuments(QStringLiteral("服务指南"));
    QCOMPARE(documents.size(), 1);
    const qint64 documentId = documents.first().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(documentId > 0);
    const auto document = store.keywordDocument(documentId);
    QVERIFY(document.value(QStringLiteral("paged")).toBool());
    QCOMPARE(document.value(QStringLiteral("text")).toString(), QStringLiteral("先运行 PREFIXFIX42。\f完成备份后恢复数据库。"));
    QCOMPARE(store.documentLength(documentId).value_or(-1), document.value(QStringLiteral("text")).toString().size());
    QVERIFY(store.keywordDocuments(QStringLiteral("不存在的标题")).isEmpty());

    auto results = store.search(QStringLiteral("数据库"), 4);
    QVERIFY(!results.isEmpty());
    QCOMPARE(results.first().document, QStringLiteral("服务指南.pdf"));
    QCOMPARE(results.first().page, 2);
    QCOMPARE(results.first().firstLine, 1);
    QVERIFY(results.first().text.contains(QStringLiteral("备份")));

    results = store.search(QStringLiteral("fix42"), 4);
    QVERIFY(!results.isEmpty());
    QCOMPARE(results.first().page, 1);
    QVERIFY(results.first().text.contains(QStringLiteral("PREFIXFIX42")));

    const auto blocks = store.recentBlocks(1);
    const QVector<float> embedding{1.0f, 0.0f};
    QVERIFY(store.writeEmbeddings(blocks, QStringLiteral("fixture"), {embedding}));
    results = store.search(QStringLiteral("unrelatedterm"), 4, QStringLiteral("fixture"), embedding);
    QCOMPARE(results.size(), 1);
    QCOMPARE(results.first().document, QStringLiteral("迁移手册.txt"));
    QVERIFY(store.search(QStringLiteral("unrelatedterm"), 4, QStringLiteral("other"), embedding).isEmpty());
}

void KnowledgeStoreTest::confirmsOcrBatchesOutOfOrderAndRollsBackOnFailure()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const auto path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    const DocumentImport::Review initial{QStringLiteral("batch.pdf"), QString(64, u'e'),
        {QStringLiteral("draft one"), QStringLiteral("draft two"), {},
         QStringLiteral("draft four"), QStringLiteral("draft five")},
        {0, 1, 3, 4}, 5, {{3, QStringLiteral("PDF reference")}}, true};
    const QHash<int, QString> later{{3, QStringLiteral("verified FOURPAGE817")},
                                   {4, QStringLiteral("verified FIVEPAGE193")}};
    qint64 id = 0;
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        QVERIFY(store.addDocumentReview(initial));
        const auto drafts = store.documentReviews();
        QVERIFY(drafts && drafts->size() == 1);
        id = drafts->first().id;
        QVERIFY(store.confirmDocumentReviewPage(id, 0, QStringLiteral("previously verified one")));
        QVERIFY(!store.confirmDocumentReviewPages(id, {{0, QStringLiteral("stale one")}, {4, later.value(4)}}));

        FixtureDatabase writer(path);
        QVERIFY(writer.db.open());
        QSqlQuery query(writer.db);
        QVERIFY(query.exec(QStringLiteral("CREATE TRIGGER fail_second_confirmation AFTER UPDATE ON document_review_pages "
            "WHEN (SELECT COUNT(*) FROM document_review_pages WHERE review_id=NEW.review_id AND needs_review=1)=1 "
            "BEGIN SELECT RAISE(ABORT,'second page'); END")));
        QVERIFY(!store.confirmDocumentReviewPages(id, later));
        const auto unchanged = store.documentReviews();
        QVERIFY(unchanged && unchanged->size() == 1);
        QCOMPARE(unchanged->first().checks, (QList<int>{1, 3, 4}));
        QCOMPARE(unchanged->first().pages.first(), QStringLiteral("previously verified one"));
        QCOMPARE(unchanged->first().pages.at(3), initial.pages.at(3));
        QCOMPARE(unchanged->first().pages.at(4), initial.pages.at(4));
        QCOMPARE(unchanged->first().selectableText.value(3), QStringLiteral("PDF reference"));
        QVERIFY(query.exec(QStringLiteral("DROP TRIGGER fail_second_confirmation")));
        QVERIFY(store.confirmDocumentReviewPages(id, later));
        QVERIFY(store.keywordDocuments({}).isEmpty());
    }
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        const auto pending = store.documentReviews();
        QVERIFY(pending && pending->size() == 1);
        QCOMPARE(pending->first().checks, QList<int>{1});
        QVERIFY(pending->first().selectableText.isEmpty());
        QVERIFY(store.confirmDocumentReviewPages(id, {{1, QStringLiteral("verified two")}}));
        const auto approved = store.documentReviews();
        QVERIFY(approved && approved->size() == 1 && approved->first().checks.isEmpty());
        QVERIFY(store.learnReviewedDocument(approved->first()).saved);
        const auto blocks = store.search(QStringLiteral("FIVEPAGE193"), 4);
        QVERIFY(!blocks.isEmpty());
        QCOMPARE(blocks.first().page, 5);
    }
}

void KnowledgeStoreTest::savesPendingOcrEditsAndSourceWithoutConfirming()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const auto path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    const auto source = directory.filePath(QStringLiteral("原文件.pdf"));
    const DocumentImport::Review first{QStringLiteral("one.pdf"), QString(64, u'f'),
        {QStringLiteral("first draft"), QStringLiteral("second draft")}, {0, 1}, 2, {}, true, 0, source};
    const DocumentImport::Review other{QStringLiteral("two.pdf"), QString(64, u'c'),
        {QStringLiteral("another review")}, {0}, 1, {}, true};
    qint64 id = 0;
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        QVERIFY(store.addDocumentReview(first));
        QVERIFY(store.addDocumentReview(other));
        QVERIFY(store.hasDocumentReview(first.label, first.hash));
        QVERIFY(!store.hasDocumentReview(first.label, other.hash));
        const auto reviews = store.documentReviews();
        QVERIFY(reviews && reviews->size() == 2);
        id = reviews->first().id;
        QVERIFY(store.saveDocumentReviewEdits(id, {{0, {QStringLiteral("still editing"), true}}, {1, {{}, false}}}));
        QVERIFY(!store.saveDocumentReviewEdits(id, {{0, {QStringLiteral("must roll back"), false}}, {5, {{}, false}}}));
    }
    {
        KnowledgeStore store;
        QVERIFY(store.open(path));
        const auto reviews = store.documentReviews();
        QVERIFY(reviews && reviews->size() == 2);
        const auto &draft = reviews->first();
        QCOMPARE(draft.sourcePath, source);
        QCOMPARE(draft.checks, (QList<int>{0, 1}));
        QCOMPARE(draft.pages, first.pages);
        QCOMPARE(draft.edits.value(0).text, QStringLiteral("still editing"));
        QVERIFY(draft.edits.value(0).deferred);
        QVERIFY(draft.edits.contains(1) && draft.edits.value(1).text.isEmpty());
        QVERIFY(reviews->last().edits.isEmpty());
        QVERIFY(store.confirmDocumentReviewPages(id, {{0, QStringLiteral("verified first")}}));
        const auto confirmed = store.documentReviews();
        QVERIFY(confirmed && !confirmed->first().edits.contains(0) && confirmed->first().edits.contains(1));
        QVERIFY(store.discardDocumentReview(id));
        QVERIFY(store.hasDocumentReview(other.label, other.hash));
        QVERIFY(!store.hasDocumentReview(first.label, first.hash));
        FixtureDatabase reader(path);
        QVERIFY(reader.db.open());
        for (const auto &table : {QStringLiteral("document_review_sources"), QStringLiteral("document_review_edits")}) {
            QSqlQuery query(reader.db);
            QVERIFY(query.exec(QStringLiteral("SELECT COUNT(*) FROM ") + table));
            QVERIFY(query.next());
            QCOMPARE(query.value(0).toInt(), 0);
        }
    }
}

void KnowledgeStoreTest::searchWithLargeCollection()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const QString path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    bool benchmark = false;
    const int sampleSize = qEnvironmentVariableIntValue("STUDY_BENCHMARK_BLOCKS", &benchmark);
    const int count = benchmark ? qBound(100, sampleSize, 250000) : 6000;
    FixtureDatabase writer(path);
    QVERIFY(writer.db.open());
    QSqlQuery query(writer.db);
    QVERIFY(query.exec(QStringLiteral("INSERT INTO documents(id,name,digest,original,created) VALUES (1,'fixture.md','original','content','fixture')")));
    QVERIFY(query.prepare(QStringLiteral(
        "WITH RECURSIVE ids(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM ids WHERE i<?) "
        "INSERT INTO blocks(id,document_id,heading,excerpt,summary,keywords,first_line,last_line,digest,lexical,created) "
        "SELECT i,1,'manual', CASE WHEN i=? THEN '唯一锚点 RECALL89531' ELSE ? END,?, 'keywords',1,1,'digest',"
        "zeroblob(1024),'fixture' FROM ids")));
    query.addBindValue(count);
    query.addBindValue(count);
    query.addBindValue(QStringLiteral("Record %1 common text about the rest of the collection.").repeated(12));
    query.addBindValue(QString(220, u's'));
    QElapsedTimer timer;
    timer.start();
    QVERIFY2(query.exec(), qPrintable(query.lastError().text()));
    const auto importMs = timer.elapsed();
    query.finish();
    if (benchmark) {
        timer.restart();
        QVERIFY(store.rebuildLibraryIndex());
        qInfo("%d blocks: seed+index %lld ms, full-text rebuild %lld ms", count, importMs, timer.elapsed());
    }

    struct SearchCase { const char *label; QString term; qsizetype matches; qint64 firstId; };
    const SearchCase searches[]{ {"rare", QStringLiteral("recall89531"), 1, count},
                                 {"common", QStringLiteral("common"), 6, count - 1} };
    const int runs = benchmark ? 40 : 5;
    for (const auto &search : searches) {
        QCOMPARE(store.search(search.term, 6).size(), search.matches);
        QList<qint64> elapsed;
        elapsed.reserve(runs);
        for (int run = 0; run < runs; ++run) {
            timer.restart();
            const auto result = store.search(search.term, 6);
            elapsed.append(timer.nsecsElapsed());
            QCOMPARE(result.size(), search.matches);
            QCOMPARE(result.first().id, search.firstId);
        }
        std::sort(elapsed.begin(), elapsed.end());
        qInfo("%d blocks, %s: p50 %.3f ms, p95 %.3f ms (%d queries)", count, search.label,
              elapsed.at((runs + 1) / 2 - 1) / 1e6, elapsed.at((19 * runs + 19) / 20 - 1) / 1e6, runs);
    }
    if (benchmark) {
        timer.restart();
        const auto graph = store.topicGraph();
        QVERIFY(!graph.value(QStringLiteral("nodes")).toList().isEmpty());
        qInfo("%d blocks, topic graph (%d displayed nodes bound): %lld ms", count,
              graph.value(QStringLiteral("nodes")).toList().size(), timer.elapsed());
    }
#ifdef Q_OS_WIN
    if (benchmark) {
        PROCESS_MEMORY_COUNTERS memory{};
        memory.cb = sizeof(memory);
        if (GetProcessMemoryInfo(GetCurrentProcess(), &memory, memory.cb))
            qInfo("Process working set: %.1f MiB, peak %.1f MiB", memory.WorkingSetSize / 1048576.0, memory.PeakWorkingSetSize / 1048576.0);
    }
#endif
}

void KnowledgeStoreTest::conflictLookupUsesOnlyReturnedBlocks()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const QString path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore writer;
    QVERIFY(writer.open(path));
    FixtureDatabase fixtures(path);
    QVERIFY(fixtures.db.open());
    QSqlQuery query(fixtures.db);
    QVERIFY(query.exec(QStringLiteral("INSERT INTO documents(id,name,digest,original,created) VALUES(1,'first','digest','fixture','now')")));
    QVERIFY(query.exec(QStringLiteral("INSERT INTO blocks(id,document_id,excerpt,created) "
        "VALUES(1,1,'red','now'),(2,1,'blue','now'),(3,1,'green','now'),(4,1,'purple','now')")));
    QVERIFY(query.exec(QStringLiteral("INSERT INTO conflicts(id,old_block,new_block,preferred) "
        "VALUES(1,1,2,NULL),(2,1,3,1),(3,3,4,NULL)")));
    KnowledgeStore reader;
    QVERIFY(reader.open(path, true));
    QVERIFY(!reader.learn(QStringLiteral("read-only"), QStringLiteral("read-only fixture text")).saved);
    QCOMPARE(reader.pendingConflictCount(), 2);
    const auto matches = reader.search(QStringLiteral("blue"), 4);
    QCOMPARE(matches.size(), 1);
    QCOMPARE(matches.first().id, qint64(2));
    const auto conflicts = reader.conflicts(matches);
    QCOMPARE(conflicts.size(), 1);
    QCOMPARE(conflicts.first().toMap().value(QStringLiteral("id")).toLongLong(), qint64(1));
}

void KnowledgeStoreTest::replacesOnlyAfterSuccessfulCommit()
{
    QTemporaryDir directory;
    KnowledgeStore store;
    QVERIFY(store.open(directory.filePath(QStringLiteral("knowledge.sqlite3"))));
    const auto old = QStringLiteral("Versionoriginal101 documents the original deployment procedure.");
    const auto revised = QStringLiteral("Versionrevised905 provides the amended validation procedure.");
    QVERIFY(store.learn(QStringLiteral("manual-v1.md"), old).saved);
    const auto original = store.documents({}, 0).first().toMap().value(QStringLiteral("id")).toLongLong();
    QVERIFY(!store.search(QStringLiteral("versionoriginal101"), 3).isEmpty());
    QVERIFY(store.setDocumentEnabled(original, false));
    QVERIFY(store.search(QStringLiteral("versionoriginal101"), 3).isEmpty());
    QVERIFY(store.keywordDocuments({}).isEmpty());
    QCOMPARE(store.documentPage(original, 1).value(QStringLiteral("text")).toString(), old);
    QVERIFY(store.setDocumentEnabled(original, true));
    QVERIFY(!store.learn(QStringLiteral("manual-v1.md"), old, 0, {}, false, original).saved);
    QVERIFY(!store.search(QStringLiteral("versionoriginal101"), 3).isEmpty());

    QVERIFY(store.addDocumentReview({QStringLiteral("manual-v2.pdf"), QString(64, u'a'), {revised}, {0}, 1,
                                   {}, true, 0, {}, {}, original}));
    const auto pending = store.documentReviews();
    QVERIFY(pending && pending->size() == 1);
    QCOMPARE(pending->first().replaces, original);
    QVERIFY(!store.learnReviewedDocument(pending->first()).saved);
    QVERIFY(!store.search(QStringLiteral("versionoriginal101"), 3).isEmpty());
    QVERIFY(store.confirmDocumentReviewPages(pending->first().id, {{0, revised}}));
    const auto approved = store.documentReviews();
    QVERIFY(approved && approved->size() == 1);
    QVERIFY(store.learnReviewedDocument(approved->first()).saved);
    QVERIFY(store.search(QStringLiteral("versionoriginal101"), 3).isEmpty());
    QVERIFY(!store.search(QStringLiteral("versionrevised905"), 3).isEmpty());
    QCOMPARE(store.documents({}, 0).size(), 2);
    QCOMPARE(store.documentPage(original, 1).value(QStringLiteral("text")).toString(), old);
}

void KnowledgeStoreTest::deletesDocumentsWithoutReusingCitationIds()
{
    QTemporaryDir directory;
    QVERIFY(directory.isValid());
    const QString path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    const QString body = QStringLiteral("Independent source. This keeps the fixture separate.");
    const QString hash(64, u'a');
    QVERIFY(store.learn(QStringLiteral("Keep.txt"), body).saved);
    QVERIFY(store.learn(QStringLiteral("Remove.pdf"), QStringLiteral("A quasar emits radiation."), 1, hash).saved);
    const auto blocks = store.recentBlocks(1);
    QCOMPARE(blocks.size(), 1);
    const auto removed = blocks.first();
    // Older versions kept import events even after removing their documents.
    QVERIFY(store.logEvent(QStringLiteral("learn"), QStringLiteral("Already-deleted.txt")));
    const QList<QString> currentDocuments{QStringLiteral("Remove.pdf"), QStringLiteral("Keep.txt")};
    const QList<QString> remainingDocuments{QStringLiteral("Keep.txt")};
    const auto recent = [&] { return store.growth().value(QStringLiteral("recent")).toStringList(); };
    QCOMPARE(recent(), currentDocuments);
    QVERIFY(store.setDocumentEnabled(removed.documentId, false));
    QCOMPARE(recent(), remainingDocuments);
    QVERIFY(store.setDocumentEnabled(removed.documentId, true));
    QVERIFY(store.updateQuizReviewGap(removed.id, QStringLiteral("quasar"), true));
    QVERIFY(store.reserveIdleReview(QStringLiteral("document:%1").arg(removed.documentId), QStringLiteral("document")));
    DocumentImport::Review draft{QStringLiteral("Replacement.pdf"), hash, {body}, {0}, 1, {}, true};
    draft.replaces = removed.documentId;
    QVERIFY(store.addDocumentReview(draft));

    FixtureDatabase writer(path);
    QVERIFY(writer.db.open());
    QSqlQuery query(writer.db);
    QVERIFY(query.exec(QStringLiteral("CREATE TRIGGER reject_delete BEFORE DELETE ON documents "
                                     "BEGIN SELECT RAISE(ABORT,'fixture'); END")));
    QVERIFY(!store.deleteDocument(removed.documentId));
    QVERIFY(!store.documentPage(removed.documentId, 1).isEmpty());
    QCOMPARE(recent(), currentDocuments);
    QCOMPARE(store.quizReviewGaps().size(), 1);
    QCOMPARE(store.documentReviews()->first().replaces, removed.documentId);
    QVERIFY(query.exec(QStringLiteral("DROP TRIGGER reject_delete")));

    const auto deleted = store.deleteDocument(removed.documentId);
    QVERIFY(deleted);
    QVERIFY(deleted->isEmpty()); // The OCR draft still shares the PDF.
    QVERIFY(!store.deleteDocument(removed.documentId));
    QVERIFY(store.documentPage(removed.documentId, 1).isEmpty());
    QCOMPARE(recent(), remainingDocuments);
    QVERIFY(store.quizReviewGaps().isEmpty());
    QCOMPARE(store.documentReviews()->size(), 1);
    QCOMPARE(store.documentReviews()->first().replaces, 0);
    QCOMPARE(store.documents({}, 0).size(), 1);
    QVERIFY(query.exec(QStringLiteral("PRAGMA foreign_key_check")));
    QVERIFY(!query.next());

    const QString nextHash(64, u'b');
    QVERIFY(store.learn(QStringLiteral("Next.pdf"), QStringLiteral("Saturn has a system of rings."), 1, nextHash).saved);
    const auto next = store.recentBlocks(1).first();
    QVERIFY(next.documentId > removed.documentId);
    QVERIFY(next.id > removed.id);
    const auto unusedPdf = store.deleteDocument(next.documentId);
    QVERIFY(unusedPdf);
    QCOMPARE(*unusedPdf, nextHash);
}

void KnowledgeStoreTest::rotatesIdleReviewAndTracksQuizGaps()
{
    QTemporaryDir dir;
    const auto path = dir.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    QVERIFY(store.learn(QStringLiteral("memory.md"), QStringLiteral("Checkpointing transfers changes from the log.")).saved);
    const auto block = store.recentBlocks(1).first();
    const auto term = QStringLiteral("Checkpointing");
    const auto now = QDateTime::currentDateTimeUtc();
    const auto before = now.addDays(-7);
    QVERIFY(store.reviewBlocks(before).isEmpty());
    QVERIFY(store.updateQuizReviewGap(block.id, term, true));
    auto gaps = store.quizReviewGaps();
    QCOMPARE(gaps.size(), 1);
    QCOMPARE(gaps.first().terms, term);
    QVERIFY(store.updateQuizReviewGap(block.id, QStringLiteral("log"), true));
    const auto grouped = store.quizReviewGaps();
    QCOMPARE(grouped.size(), 1);
    QVERIFY(grouped.first().terms.contains(QStringLiteral("log")));
    QVERIFY(store.setDocumentEnabled(block.documentId, false));
    QVERIFY(store.quizReviewGaps().isEmpty());
    QVERIFY(store.setDocumentEnabled(block.documentId, true));

    const auto key = QStringLiteral("quiz:%1").arg(block.id);
    QVERIFY(store.idleReviewDue());
    KnowledgeStore reader;
    QVERIFY(reader.open(path, true));
    QVERIFY(reader.idleReviewContextAvailable(key));
    QVERIFY(store.idleReviewDue());
    QVERIFY(store.reserveIdleReview(key, QStringLiteral("quiz")));
    QVERIFY(!reader.idleReviewContextAvailable(key));
    QVERIFY(!store.idleReviewDue());
    QVERIFY(store.quizReviewGaps().isEmpty());
    const auto document = QStringLiteral("document:%1").arg(block.documentId);
    QVERIFY(!store.reserveIdleReview(document, QStringLiteral("document")));
    QCOMPARE(store.setting(QStringLiteral("idleReviewSource")), QStringLiteral("quiz"));
    QVERIFY(store.recordInteractionFeedback(QStringLiteral("idle-review"), false, 12));

    FixtureDatabase fixtures(path);
    QVERIFY(fixtures.db.open());
    QSqlQuery query(fixtures.db);
    QVERIFY(query.exec(QStringLiteral("UPDATE blocks SET created='2020-01-01T00:00:00.000Z'")));
    QVERIFY(query.exec(QStringLiteral("UPDATE interaction_policy SET next_allowed='2020-01-01' WHERE kind='idle-review'")));
    QVERIFY(store.idleReviewDue());
    QVERIFY(reader.idleReviewContextAvailable(document));
    QVERIFY(!store.reserveIdleReview(key, QStringLiteral("quiz")));
    QCOMPARE(store.reviewBlocks(before).first().documentId, block.documentId);
    QVERIFY(store.reserveIdleReview(document, QStringLiteral("document")));
    QVERIFY(store.reviewBlocks(before).isEmpty());
    QVERIFY(store.updateQuizReviewGap(block.id, term, false));
    QVERIFY(store.updateQuizReviewGap(block.id, QStringLiteral("log"), false));
    QVERIFY(query.exec(QStringLiteral("UPDATE idle_review_history SET next_allowed='2020-01-01'")));
    QVERIFY(store.quizReviewGaps().isEmpty());
    store.markUsed({block});
    QVERIFY(store.reviewBlocks(before).isEmpty());

    QVERIFY(store.learn(QStringLiteral("two-pages.pdf"),
        QStringLiteral("Checkpoint review covers durable writes.\fA read version supplies a consistent snapshot."),
        2, QString(64, u'b'), true).saved);
    const auto firstPage = store.search(QStringLiteral("durable writes"), 1);
    QVERIFY(!firstPage.isEmpty() && firstPage.first().page == 1);
    QVERIFY(query.exec(QStringLiteral("UPDATE blocks SET created='2020-01-01T00:00:00.000Z'")));
    QVERIFY(store.unreviewedBlocks(before).isEmpty());
    store.markUsed(firstPage);
    const auto unseen = store.unreviewedBlocks(before);
    QCOMPARE(unseen.size(), 1);
    QCOMPARE(unseen.first().documentId, firstPage.first().documentId);
    QCOMPARE(unseen.first().page, 2);
    store.markUsed(unseen);
    QVERIFY(store.unreviewedBlocks(before).isEmpty());
}

void KnowledgeStoreTest::buildsBoundedTopicGraphAndTopicReviewSources()
{
    QTemporaryDir directory;
    const QString path = directory.filePath(QStringLiteral("knowledge.sqlite3"));
    KnowledgeStore store;
    QVERIFY(store.open(path));
    const auto learned = store.learn(QStringLiteral("电路讲义"), QStringLiteral(
        "# 串联电路\nSeries circuits share one current through each component.\n\n"
        "# 并联电路\nParallel branches divide current between alternative paths.\n\n"
        "# 欧姆定律\nVoltage equals current multiplied by resistance."));
    QVERIFY(learned.saved);
    const auto blocks = store.recentBlocks(20);
    QVERIFY(blocks.size() >= 2);
    FixtureDatabase fixtures(path);
    QVERIFY(fixtures.db.open());
    QSqlQuery query(fixtures.db);
    QVERIFY(query.exec(QStringLiteral("UPDATE blocks SET heading='串联电路' WHERE id=")
                       + QString::number(blocks.at(0).id)));
    QVERIFY(query.exec(QStringLiteral("UPDATE blocks SET heading='并联电路' WHERE id=")
                       + QString::number(blocks.at(1).id)));
    if (blocks.size() > 2)
        QVERIFY(query.exec(QStringLiteral("UPDATE blocks SET heading='欧姆定律' WHERE id=")
                           + QString::number(blocks.at(2).id)));
    const auto topicBlocks = store.blocksForTopic(QStringLiteral("串联电路"), 10);
    QCOMPARE(topicBlocks.size(), 1);
    QCOMPARE(topicBlocks.first().heading, QStringLiteral("串联电路"));
    QVERIFY(store.blocksForTopic(QStringLiteral("不存在"), 10).isEmpty());

    const auto graph = store.topicGraph();
    const auto nodes = graph.value(QStringLiteral("nodes")).toList();
    QVERIFY(nodes.size() >= 2);
    QCOMPARE(nodes.size(), graph.value(QStringLiteral("nodes")).toList().size());
    QVERIFY(!graph.value(QStringLiteral("paths")).toList().isEmpty());
    const auto edges = graph.value(QStringLiteral("edges")).toList();
    if (blocks.size() >= 2) {
        QVERIFY(edges.size() >= 1);
        bool sawPair = false;
        for (const auto &edge : edges) {
            const auto map = edge.toMap();
            sawPair = sawPair || (map.value(QStringLiteral("source")).toString() == QStringLiteral("串联电路")
                && map.value(QStringLiteral("target")).toString() == QStringLiteral("并联电路")
                && map.value(QStringLiteral("weight")).toInt() == 1);
        }
        QVERIFY(sawPair);
    }

    const auto firstId = blocks.first().id;
    QVERIFY(store.updateQuizReviewGap(firstId, QStringLiteral("series"), true));
    for (int i = 0; i < 3; ++i)
        QVERIFY(store.adjustConfidence(firstId, -1, QStringLiteral("graph fixture")));
    const auto weak = store.topicGraph().value(QStringLiteral("weakTopics")).toList();
    QVERIFY(!weak.isEmpty());
    QCOMPARE(weak.first().toMap().value(QStringLiteral("name")).toString(), QStringLiteral("串联电路"));
    QVERIFY(weak.first().toMap().value(QStringLiteral("weakness")).toInt() >= 6);
}

void KnowledgeStoreTest::overviewBlocksSampleScopedDocumentsWithoutKeywords()
{
    QTemporaryDir directory;
    KnowledgeStore store;
    QVERIFY(store.open(directory.filePath(QStringLiteral("knowledge.sqlite3"))));
    const QStringList markers{QStringLiteral("ALPHA"), QStringLiteral("BRAVO"), QStringLiteral("CHARLIE"),
                              QStringLiteral("DELTA"), QStringLiteral("ECHO"), QStringLiteral("FOXTROT"),
                              QStringLiteral("GOLF"), QStringLiteral("HOTEL")};
    QStringList paragraphs;
    for (const auto &marker : markers) {
        paragraphs.append(marker + QStringLiteral("：这一段说明约束求解器的一个独立主题，用来验证资料概览能抽到开头、中间和结尾。"));
    }
    const auto html = store.learn(QStringLiteral("约束求解与测试工艺-统一入口.html"),
                                  paragraphs.join(QStringLiteral("\n\n")), 0, QString(64, u'b'));
    QVERIFY(html.saved);
    const auto second = store.learn(QStringLiteral("第二份资料.md"), QStringLiteral("SECOND901 是另一份资料的独立段落。"));
    QVERIFY(second.saved);
    QVERIFY(store.search(QStringLiteral("你读一下"), 4, {}, {}, {html.documentId}).isEmpty());

    const auto overview = store.documentOverviewBlocks({html.documentId}, 4);
    QCOMPARE(overview.size(), 4);
    QVERIFY(overview.at(0).text.contains(QStringLiteral("ALPHA")));
    QVERIFY(overview.at(1).text.contains(QStringLiteral("CHARLIE")));
    QVERIFY(overview.at(2).text.contains(QStringLiteral("FOXTROT")));
    QVERIFY(overview.at(3).text.contains(QStringLiteral("HOTEL")));
    for (const auto &block : overview)
        QCOMPARE(block.documentId, html.documentId);

    const auto pair = store.documentOverviewBlocks({html.documentId, second.documentId}, 4);
    QCOMPARE(pair.size(), 3);
    QVERIFY(std::any_of(pair.cbegin(), pair.cend(), [&](const KnowledgeBlock &block) {
        return block.documentId == html.documentId;
    }));
    QVERIFY(std::any_of(pair.cbegin(), pair.cend(), [&](const KnowledgeBlock &block) {
        return block.documentId == second.documentId;
    }));
    const auto rows = store.documents(QStringLiteral("统一入口"), 0, false);
    QCOMPARE(rows.size(), 1);
    QCOMPARE(rows.first().toMap().value(QStringLiteral("blocks")).toInt(), 8);

    QVERIFY(store.setDocumentBlockActive(html.documentId, overview.first().id, false));
    const auto afterDeactivation = store.documentOverviewBlocks({html.documentId}, 4);
    QVERIFY(std::none_of(afterDeactivation.cbegin(), afterDeactivation.cend(), [&](const KnowledgeBlock &block) {
        return block.id == overview.first().id;
    }));
    QVERIFY(store.setDocumentEnabled(html.documentId, false));
    QVERIFY(store.documentOverviewBlocks({html.documentId}, 4).isEmpty());
}

void KnowledgeStoreTest::recognizesLibraryAndOverviewRequests()
{
    QVERIFY(StudyQuery::isLibraryCatalogRequest(QStringLiteral("你能看到我资料库里的html吗")));
    QVERIFY(StudyQuery::isLibraryCatalogRequest(QStringLiteral("我资料库里有什么文档")));
    QVERIFY(StudyQuery::isLibraryCatalogRequest(QStringLiteral("已入库的pdf你能读到吗")));
    QVERIFY(!StudyQuery::isLibraryCatalogRequest(QStringLiteral("资料库里的html讲了什么")));
    QVERIFY(!StudyQuery::isLibraryCatalogRequest(QStringLiteral("知识库里 Observer 订阅机制是什么")));
    QVERIFY(!StudyQuery::isLibraryCatalogRequest(QStringLiteral("今天天气怎么样")));

    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("你读一下")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("读一下")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("帮我看看这份文档讲了什么")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("总结一下")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("它讲了什么")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("这份资料主要讲什么")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("概括一下要点")));
    QVERIFY(StudyQuery::isDocumentOverviewRequest(QStringLiteral("你能读一下这个文档吗")));
    QVERIFY(!StudyQuery::isDocumentOverviewRequest(QStringLiteral("解释一下 Observer 模式怎么实现")));
    QVERIFY(!StudyQuery::isDocumentOverviewRequest(QStringLiteral("第3页写了什么")));
    QVERIFY(!StudyQuery::isDocumentOverviewRequest(QStringLiteral("看看有没有提到依赖注入")));
    QVERIFY(!StudyQuery::isDocumentOverviewRequest(QStringLiteral("把结论发给我")));

    QCOMPARE(StudyQuery::requestedDocumentSuffixes(QStringLiteral("你能看到我资料库里的 HTML 吗")),
             QStringList({QStringLiteral(".html"), QStringLiteral(".htm")}));
    QCOMPARE(StudyQuery::documentFormatLabel(QStringLiteral("你能看到我资料库里的 HTML 吗")), QStringLiteral("HTML"));
    QVERIFY(StudyQuery::requestedDocumentSuffixes(QStringLiteral("总结一下")).isEmpty());
}

QTEST_GUILESS_MAIN(KnowledgeStoreTest)

#include "knowledge_store_test.moc"
