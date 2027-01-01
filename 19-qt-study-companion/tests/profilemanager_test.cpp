#include "profilemanager.h"
#include "projectdata.h"

#include <QDir>
#include <QFile>
#include <QTemporaryDir>
#include <QTest>

class ProfileManagerTest : public QObject
{
    Q_OBJECT

private slots:
    void validatesNamesAndRejectsTraversalOrReservedNames();
    void createsListsAndPersistsTheLastProfile();
    void profileEnvironmentSelectsAnIsolatedDataDirectory();
};

void ProfileManagerTest::validatesNamesAndRejectsTraversalOrReservedNames()
{
    QCOMPARE(ProfileManager::validate(QStringLiteral("alice_2")), QStringLiteral("alice_2"));
    QCOMPARE(ProfileManager::validate(QStringLiteral(" family-a ")), QStringLiteral("family-a"));
    QVERIFY(ProfileManager::validate(QStringLiteral("../escape")).isEmpty());
    QVERIFY(ProfileManager::validate(QStringLiteral("CON")).isEmpty());
    QVERIFY(ProfileManager::validate(QStringLiteral("aux")).isEmpty());
    QVERIFY(ProfileManager::validate(QStringLiteral("-leading")).isEmpty());
    QVERIFY(ProfileManager::validate(QString(33, u'a')).isEmpty());
    QVERIFY(ProfileManager::validate(QString()).isEmpty());
}

void ProfileManagerTest::createsListsAndPersistsTheLastProfile()
{
    QTemporaryDir temporary;
    QVERIFY(temporary.isValid());
    const QString root = temporary.path();
    QVERIFY(ProfileManager::exists(root, QStringLiteral("default")));
    QVERIFY(ProfileManager::create(root, QStringLiteral("family")).isEmpty());
    QVERIFY(!ProfileManager::create(root, QStringLiteral("family")).isEmpty());
    QVERIFY(!ProfileManager::create(root, QStringLiteral("../outside")).isEmpty());
    QVERIFY(ProfileManager::exists(root, QStringLiteral("family")));
    const QStringList entries = ProfileManager::list(root);
    QCOMPARE(entries.size(), 2);
    QVERIFY(entries.contains(QStringLiteral("family")));

    const QString family = ProfileManager::directory(root, QStringLiteral("family"));
    const QString defaultPath = ProfileManager::directory(root, QStringLiteral("default"));
    QCOMPARE(defaultPath, root);
    QVERIFY(family != defaultPath);
    QVERIFY(family.endsWith(QStringLiteral("profiles/family")));
    {
        QFile settings(QDir(family).filePath(QStringLiteral("studycompanion.ini")));
        QVERIFY(settings.open(QIODevice::WriteOnly));
        QCOMPARE(settings.write("isolated=1"), 10);
    }
    QVERIFY(!QFile::exists(QDir(root).filePath(QStringLiteral("studycompanion.ini"))));

    QVERIFY(ProfileManager::setLast(root, QStringLiteral("family")));
    QCOMPARE(ProjectData::lastProfile(root), QStringLiteral("family"));
    QCOMPARE(ProfileManager::last(root), QStringLiteral("family"));
    const auto rows = ProfileManager::rows(root, QStringLiteral("family"));
    QCOMPARE(rows.size(), 2);
    bool foundActive = false;
    for (const auto &row : rows) {
        const auto value = row.toMap();
        if (value.value(QStringLiteral("id")).toString() == QStringLiteral("family"))
            foundActive = value.value(QStringLiteral("active")).toBool();
    }
    QVERIFY(foundActive);
}

void ProfileManagerTest::profileEnvironmentSelectsAnIsolatedDataDirectory()
{
    const QByteArray previous = qgetenv("STUDY_COMPANION_PROFILE");
    qputenv("STUDY_COMPANION_PROFILE", "test_profile");
    const QString path = ProjectData::persistentDataDirectory();
    const QString defaultPath = ProjectData::baseDataDirectory();
    if (!defaultPath.isEmpty()) {
        QVERIFY(path != defaultPath);
        QVERIFY(path.endsWith(QStringLiteral("profiles/test_profile"), Qt::CaseInsensitive));
        QVERIFY(ProjectData::settingsFile().startsWith(path));
    }
    if (previous.isEmpty())
        qunsetenv("STUDY_COMPANION_PROFILE");
    else
        qputenv("STUDY_COMPANION_PROFILE", previous);
}

QTEST_GUILESS_MAIN(ProfileManagerTest)
#include "profilemanager_test.moc"
