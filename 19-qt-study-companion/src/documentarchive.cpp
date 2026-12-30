#include "documentarchive.h"

#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QLibrary>
#include <QSet>
#include <QThread>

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

private:
    template<typename Function>
    void bind(Function &function, const char *name)
    {
        function = reinterpret_cast<Function>(library.resolve(name));
    }
    QLibrary library;
};
}

QString DocumentArchive::visit(const QString &filename, const Visit &visitor)
{
    static const ReaderApi api;
    if (!api.ready())
        return tr("当前系统缺少可用的本地压缩包读取组件。");
    Archive *archive = api.create();
    if (!archive)
        return tr("无法初始化压缩包解析器。");
    const auto finish = [archive](const QString &message) {
        const int closed = api.free(archive);
        return message.isEmpty() && closed != 0 ? tr("压缩包未能正常读完。") : message;
    };
    if (api.filters(archive) < -20 || api.zip(archive) != 0 || api.rar(archive) != 0
        || api.rar5(archive) != 0 || api.sevenZip(archive) != 0 || api.tar(archive) != 0)
        return finish(tr("无法启用压缩包读取格式。"));
#ifdef Q_OS_WIN
    const auto native = QDir::toNativeSeparators(filename).toStdWString();
#else
    const auto native = QFile::encodeName(filename);
#endif
    if (api.open(archive, native.data(), 256 * 1024) != 0)
        return finish(tr("压缩包无法打开，可能损坏或加密。"));

    QSet<QString> seen;
    for (int count = 0; count < 12000 && !QThread::currentThread()->isInterruptionRequested(); ++count) {
        Header *entry = nullptr;
        const int state = api.next(archive, &entry);
        if (state == 1) // ARCHIVE_EOF
            return finish({});
        if (state != 0 || !entry || api.encrypted(entry) > 0)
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
        const Read read = [&] (char *buffer, qint64 capacity) {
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
