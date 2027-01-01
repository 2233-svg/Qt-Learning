#include "localcredentials.h"

#ifdef Q_OS_WIN
#include <QCryptographicHash>
#include <qt_windows.h>
#include <wincred.h>

namespace
{
std::wstring targetName(const QUrl &endpoint)
{
    const auto digest = QCryptographicHash::hash(endpoint.toEncoded(), QCryptographicHash::Sha256).toHex();
    return (QStringLiteral("QtLearning.StudyCompanion.ApiKey/") + QString::fromLatin1(digest)).toStdWString();
}

QString readSecret(const std::wstring &target)
{
    PCREDENTIALW credential = nullptr;
    if (!CredReadW(target.c_str(), CRED_TYPE_GENERIC, 0, &credential))
        return {};

    const auto key = QString::fromUtf8(reinterpret_cast<const char *>(credential->CredentialBlob),
                                       credential->CredentialBlobSize);
    if (credential->CredentialBlobSize > 0)
        SecureZeroMemory(credential->CredentialBlob, credential->CredentialBlobSize);
    CredFree(credential);
    return key;
}

bool writeSecret(std::wstring target, const QString &key)
{
    auto bytes = key.toUtf8();
    if (target.empty() || bytes.isEmpty() || bytes.size() > CRED_MAX_CREDENTIAL_BLOB_SIZE) {
        SecureZeroMemory(bytes.data(), bytes.size());
        return false;
    }

    CREDENTIALW credential{};
    credential.Type = CRED_TYPE_GENERIC;
    credential.TargetName = target.data();
    credential.CredentialBlobSize = static_cast<DWORD>(bytes.size());
    credential.CredentialBlob = reinterpret_cast<LPBYTE>(bytes.data());
    credential.Persist = CRED_PERSIST_LOCAL_MACHINE;
    const bool saved = CredWriteW(&credential, 0);
    SecureZeroMemory(bytes.data(), bytes.size());
    return saved;
}

std::wstring backupName(const QString &profile)
{
    return (QStringLiteral("QtLearning.StudyCompanion.Backup/") + profile).toStdWString();
}
}

bool LocalCredentials::available() { return true; }
QString LocalCredentials::read(const QUrl &endpoint) { return endpoint.isEmpty() ? QString() : readSecret(targetName(endpoint)); }
bool LocalCredentials::write(const QUrl &endpoint, const QString &key) { return !endpoint.isEmpty() && writeSecret(targetName(endpoint), key); }
QString LocalCredentials::backupPassword(const QString &profile) { return profile.isEmpty() ? QString() : readSecret(backupName(profile)); }
bool LocalCredentials::saveBackupPassword(const QString &profile, const QString &password)
{
    return !profile.isEmpty() && writeSecret(backupName(profile), password);
}

bool LocalCredentials::remove(const QUrl &endpoint)
{
    const auto target = targetName(endpoint);
    return CredDeleteW(target.c_str(), CRED_TYPE_GENERIC, 0) || GetLastError() == ERROR_NOT_FOUND;
}
#else
bool LocalCredentials::available() { return false; }
QString LocalCredentials::read(const QUrl &) { return {}; }
bool LocalCredentials::write(const QUrl &, const QString &) { return false; }
bool LocalCredentials::remove(const QUrl &) { return false; }
QString LocalCredentials::backupPassword(const QString &) { return {}; }
bool LocalCredentials::saveBackupPassword(const QString &, const QString &) { return false; }
#endif
