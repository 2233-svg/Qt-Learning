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
}

bool LocalCredentials::available() { return true; }

QString LocalCredentials::read(const QUrl &endpoint)
{
    if (endpoint.isEmpty())
        return {};
    const auto target = targetName(endpoint);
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

bool LocalCredentials::write(const QUrl &endpoint, const QString &key)
{
    auto bytes = key.toUtf8();
    if (endpoint.isEmpty() || bytes.isEmpty() || bytes.size() > CRED_MAX_CREDENTIAL_BLOB_SIZE) {
        SecureZeroMemory(bytes.data(), bytes.size());
        return false;
    }

    auto target = targetName(endpoint);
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
#endif
