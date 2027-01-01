#include "documentarchive.h"

#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QLibrary>
#include <QSaveFile>
#include <QSet>
#include <QThread>
#include <memory>

namespace
{
struct Archive;
struct Header;

QString tr(const char *message) { return QCoreApplication::translate("DocumentArchive", message); }

class ReaderApi
{
public:
    ReaderApi()
    {
#ifdef Q_OS_WIN
        const QString windows = qEnvironmentVariable("SystemRoot");
        if (windows.isEmpty())
            return;
        library.setFileName(QDir(windows).absoluteFilePath(QStringLiteral("System32/archiveint.dll")));
#else
        library.setFileName(QStringLiteral("archive"));
#endif
        library.setLoadHints(QLibrary::PreventUnloadHint);
        if (!library.load())
            return;
        bind(create, "archive_read_new");
        bind(free, "archive_read_free");
        bind(filters, "archive_read_support_filter_all");
        bind(zip, "archive_read_support_format_zip");
        bind(zipSeekable, "archive_read_support_format_zip_seekable");
        bind(rar, "archive_read_support_format_rar");
        bind(rar5, "archive_read_support_format_rar5");
        bind(sevenZip, "archive_read_support_format_7zip");
        bind(tar, "archive_read_support_format_tar");
#ifdef Q_OS_WIN
        bind(open, "archive_read_open_filename_w");
        bind(path, "archive_entry_pathname_w");
#else
        bind(open, "archive_read_open_filename");
        bind(path, "archive_entry_pathname_utf8");
#endif
        bind(next, "archive_read_next_header");
        bind(data, "archive_read_data");
        bind(skip, "archive_read_data_skip");
        bind(filetype, "archive_entry_filetype");
        bind(size, "archive_entry_size");
        bind(hasSize, "archive_entry_size_is_set");
        bind(hardlink, "archive_entry_hardlink");
        bind(encrypted, "archive_entry_is_encrypted");
        bind(passphrase, "archive_read_add_passphrase");
    }

    bool ready() const
    {
        return create && free && filters && zip && rar && rar5 && sevenZip && tar && open && path
            && next && data && skip && filetype && size && hasSize && hardlink && encrypted;
    }

    Archive *(*create)() = nullptr;
    int (*free)(Archive *) = nullptr;
    int (*filters)(Archive *) = nullptr;
    int (*zip)(Archive *) = nullptr;
    int (*zipSeekable)(Archive *) = nullptr;
    int (*rar)(Archive *) = nullptr;
    int (*rar5)(Archive *) = nullptr;
    int (*sevenZip)(Archive *) = nullptr;
    int (*tar)(Archive *) = nullptr;
#ifdef Q_OS_WIN
    int (*open)(Archive *, const wchar_t *, size_t) = nullptr;
    const wchar_t *(*path)(Header *) = nullptr;
#else
    int (*open)(Archive *, const char *, size_t) = nullptr;
    const char *(*path)(Header *) = nullptr;
#endif
    int (*next)(Archive *, Header **) = nullptr;
    qintptr (*data)(Archive *, void *, size_t) = nullptr;
    int (*skip)(Archive *) = nullptr;
    unsigned int (*filetype)(Header *) = nullptr;
    qint64 (*size)(Header *) = nullptr;
    int (*hasSize)(Header *) = nullptr;
    const char *(*hardlink)(Header *) = nullptr;
    int (*encrypted)(Header *) = nullptr;
    int (*passphrase)(Archive *, const char *) = nullptr;

private:
    template<typename Function>
    void bind(Function &function, const char *name)
    {
        function = reinterpret_cast<Function>(library.resolve(name));
    }
    QLibrary library;
};

QString visitArchive(const QString &filename, const QString &password, const DocumentArchive::Visit &visitor)
{
    static const ReaderApi api;
    const bool encryptedZip = !password.isEmpty();
    if (!api.ready())
        return tr("当前系统缺少可用的本地压缩包读取组件。");
    Archive *archive = api.create();
    if (!archive)
        return tr("无法初始化压缩包解析器。");
    const auto finish = [archive](const QString &message) {
        const int closed = api.free(archive);
        return message.isEmpty() && closed != 0 ? tr("压缩包未能正常读完。") : message;
    };
    const bool enabled = encryptedZip
        ? api.zipSeekable && api.passphrase && api.zipSeekable(archive) == 0 && api.passphrase(archive, password.toUtf8().constData()) == 0
        : api.zip(archive) == 0 && api.filters(archive) >= -20 && api.rar(archive) == 0
            && api.rar5(archive) == 0 && api.sevenZip(archive) == 0 && api.tar(archive) == 0;
    if (!enabled)
        return finish(tr("无法启用压缩包读取格式。"));
#ifdef Q_OS_WIN
    const auto native = QDir::toNativeSeparators(filename).toStdWString();
#else
    const auto native = QFile::encodeName(filename);
#endif
    if (api.open(archive, native.data(), 256 * 1024) != 0)
        return finish(tr("压缩包无法打开，可能损坏或加密。"));

    QSet<QString> seen;
    const int limit = encryptedZip ? 200000 : 12000;
    for (int count = 0; count < limit && !QThread::currentThread()->isInterruptionRequested(); ++count) {
        Header *entry = nullptr;
        const int state = api.next(archive, &entry);
        if (state == 1) // ARCHIVE_EOF
            return finish({});
        if (state != 0 || !entry || (!encryptedZip && api.encrypted(entry) > 0) || (encryptedZip && api.encrypted(entry) <= 0))
            return finish(tr("压缩包含加密项、损坏记录或无法确认的文件名。"));
        const auto name = api.path(entry);
#ifdef Q_OS_WIN
        QString path = name ? QString::fromWCharArray(name) : QString();
#else
        QString path = name ? QString::fromUtf8(name) : QString();
#endif
        path.replace(u'\\', u'/');
        if (path.isEmpty() || path.startsWith(u'/') || path.contains(u':') || path.contains(QChar::ReplacementCharacter)
            || path.split(u'/').contains(QStringLiteral("..")))
            return finish(tr("压缩包含不能安全使用的成员路径。"));
        path = QDir::cleanPath(path);
        constexpr unsigned int regularFile = 0100000;
        constexpr unsigned int directory = 0040000;
        const auto type = api.filetype(entry);
        if (type == directory || path == QStringLiteral(".")) {
            if (api.skip(archive) != 0)
                return finish(tr("无法跳过压缩包目录项。"));
            continue;
        }
        if (type != regularFile || api.hardlink(entry))
            return finish(tr("压缩包含链接或非普通文件。"));
        if (seen.contains(path.toCaseFolded()))
            return finish(tr("压缩包含重名文件，无法区分来源。"));
        seen.insert(path.toCaseFolded());
        const qint64 length = api.hasSize(entry) ? api.size(entry) : -1;
        bool error = false;
        const DocumentArchive::Read read = [&] (char *buffer, qint64 capacity) {
            if (QThread::currentThread()->isInterruptionRequested() || capacity < 0)
                return qint64(-1);
            const qint64 result = api.data(archive, buffer, size_t(capacity));
            error |= result < 0;
            return result;
        };
        if (!visitor({path, length}, read) || error || api.skip(archive) != 0)
            return finish(tr("压缩包读取不完整、已取消或超出解压上限。"));
    }
    return finish(tr("压缩包成员过多或已取消。"));
}

class ZipWriterApi
{
public:
    ZipWriterApi()
    {
#ifdef Q_OS_WIN
        const QString windows = qEnvironmentVariable("SystemRoot");
        if (windows.isEmpty())
            return;
        library.setFileName(QDir(windows).absoluteFilePath(QStringLiteral("System32/archiveint.dll")));
#else
        library.setFileName(QStringLiteral("archive"));
#endif
        library.setLoadHints(QLibrary::PreventUnloadHint);
        bind(create, "archive_write_new");
        bind(free, "archive_write_free");
        bind(close, "archive_write_close");
        bind(zip, "archive_write_set_format_zip");
        bind(option, "archive_write_set_format_option");
        bind(lastBlock, "archive_write_set_bytes_in_last_block");
        bind(passphrase, "archive_write_set_passphrase");
        bind(open, "archive_write_open");
        bind(header, "archive_write_header");
        bind(data, "archive_write_data");
        bind(createEntry, "archive_entry_new");
        bind(freeEntry, "archive_entry_free");
        bind(path, "archive_entry_set_pathname_utf8");
        bind(size, "archive_entry_set_size");
        bind(type, "archive_entry_set_filetype");
        bind(perm, "archive_entry_set_perm");
    }
    bool ready() const
    {
        return create && free && close && zip && option && lastBlock && passphrase && open && header && data
            && createEntry && freeEntry && path && size && type && perm;
    }

    Archive *(*create)() = nullptr;
    int (*free)(Archive *) = nullptr;
    int (*close)(Archive *) = nullptr;
    int (*zip)(Archive *) = nullptr;
    int (*option)(Archive *, const char *, const char *, const char *) = nullptr;
    int (*lastBlock)(Archive *, int) = nullptr;
    int (*passphrase)(Archive *, const char *) = nullptr;
    int (*open)(Archive *, void *, int (*)(Archive *, void *), qintptr (*)(Archive *, void *, const void *, size_t),
                int (*)(Archive *, void *)) = nullptr;
    int (*header)(Archive *, Header *) = nullptr;
    qintptr (*data)(Archive *, const void *, size_t) = nullptr;
    Header *(*createEntry)() = nullptr;
    void (*freeEntry)(Header *) = nullptr;
    void (*path)(Header *, const char *) = nullptr;
    void (*size)(Header *, qint64) = nullptr;
    void (*type)(Header *, unsigned int) = nullptr;
    void (*perm)(Header *, unsigned short) = nullptr;

private:
    template<typename Function>
    void bind(Function &function, const char *name)
    {
        function = reinterpret_cast<Function>(library.resolve(name));
    }
    QLibrary library;
};

const ZipWriterApi &zipWriter()
{
    static const ZipWriterApi api;
    return api;
}
}

QString DocumentArchive::visit(const QString &filename, const Visit &visitor) { return visitArchive(filename, {}, visitor); }

bool DocumentArchive::encryptedZipAvailable() { return zipWriter().ready(); }

QString DocumentArchive::writeEncryptedZip(const QString &filename, const QString &password, const QList<File> &files)
{
    const auto &api = zipWriter();
    if (!api.ready() || password.isEmpty())
        return tr("当前系统缺少支持 AES 加密的 ZIP 组件。");
    QSaveFile output(filename);
    if (!output.open(QIODevice::WriteOnly))
        return tr("无法写入加密备份。");
    const std::unique_ptr<Archive, decltype(api.free)> archive(api.create(), api.free);
    if (!archive || api.zip(archive.get()) != 0 || api.option(archive.get(), "zip", "encryption", "aes256") != 0
        || api.lastBlock(archive.get(), 1) != 0
        || api.passphrase(archive.get(), password.toUtf8().constData()) != 0
        || api.open(archive.get(), &output, nullptr, [](Archive *, void *context, const void *bytes, size_t size) -> qintptr {
            return static_cast<QSaveFile *>(context)->write(static_cast<const char *>(bytes), qint64(size));
        }, nullptr) != 0)
        return tr("无法初始化 ZIP AES-256 加密。");
    for (const auto &file : files) {
        QFile input(file.source);
        const std::unique_ptr<Header, decltype(api.freeEntry)> entry(api.createEntry(), api.freeEntry);
        if (!entry || !input.open(QIODevice::ReadOnly) || QThread::currentThread()->isInterruptionRequested())
            return tr("无法读取要加密的备份数据，或备份已取消。");
        const auto size = input.size();
        api.path(entry.get(), file.path.toUtf8().constData());
        api.type(entry.get(), 0100000);
        api.perm(entry.get(), 0600);
        api.size(entry.get(), size);
        if (api.header(archive.get(), entry.get()) != 0)
            return tr("无法写入 ZIP 备份成员。");
        qint64 remaining = size;
        while (remaining > 0 && !QThread::currentThread()->isInterruptionRequested()) {
            const auto bytes = input.read(qMin<qint64>(remaining, 1024 * 1024));
            if (bytes.isEmpty() || api.data(archive.get(), bytes.constData(), size_t(bytes.size())) != bytes.size())
                return tr("加密备份时读取或写入失败。");
            remaining -= bytes.size();
        }
        if (remaining || !input.atEnd())
            return tr("备份已中断或待备份的文件发生变化。");
    }
    if (api.close(archive.get()) != 0 || !output.commit())
        return tr("无法完成加密备份。");
    return {};
}

QString DocumentArchive::visitEncryptedZip(const QString &filename, const QString &password, const Visit &visitor)
{
    return password.isEmpty() ? tr("请输入备份密码。") : visitArchive(filename, password, visitor);
}
