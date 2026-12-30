#include "keywordextractor.h"
#include "keyword_runtime_hashes.h"

#include <QCoreApplication>
#include <QCryptographicHash>
#include <QDir>
#include <QFile>
#include <QHash>
#include <QRegularExpression>
#include <QThread>
#include <QVariantMap>

#include <cppjieba/KeywordExtractor.hpp>
#include <algorithm>
#include <array>
#include <memory>

namespace
{
QString tr(const char *message) { return QCoreApplication::translate("KeywordExtractor", message); }

std::unique_ptr<const cppjieba::KeywordExtractor> loadEngine()
{
    static constexpr std::array names{"jieba.dict.utf8", "hmm_model.utf8", "idf.utf8", "stop_words.utf8"};
    static constexpr std::array hashes{jieba_dict_utf8_hash, hmm_model_utf8_hash, idf_utf8_hash, stop_words_utf8_hash};
    const QDir runtime(QDir(QCoreApplication::applicationDirPath()).filePath(QStringLiteral("keyword-runtime")));
    std::array<std::string, names.size()> paths;
    for (size_t index = 0; index < names.size(); ++index) {
        const auto path = runtime.filePath(QString::fromLatin1(names[index]));
        QFile file(path);
        QCryptographicHash digest(QCryptographicHash::Sha256);
        if (!file.open(QIODevice::ReadOnly) || !digest.addData(&file) || digest.result().toHex() != hashes[index])
            return {};
        paths[index] = path.toUtf8().toStdString();
    }
    return std::make_unique<const cppjieba::KeywordExtractor>(paths[0], paths[1], paths[2], paths[3]);
}

struct Candidate {
    QString word;
    double weight = 0;
    qsizetype count = 0;
    int page = 0;
    int line = 0;
    qsizetype snippetStart = 0;
    qsizetype snippetLength = 0;
};
}

KeywordExtractor::Result KeywordExtractor::extract(const QString &text, bool paged)
{
    if (text.size() > TextLimit)
        return {{}, tr("一次最多提炼 2,097,152 个字符。可粘贴需要分析的章节。"), true};
    if (text.trimmed().isEmpty())
        return {{}, tr("请输入要提炼的正文。")};
    static const auto engine = loadEngine();
    if (!engine)
        return {{}, tr("本机分词词典缺失或损坏，请重新安装桌宠。"), true};

    QHash<QString, Candidate> candidates;
    static const QRegularExpression lineEnd(QStringLiteral("\\r\\n|[\\r\\n\\f]"));
    auto breaks = lineEnd.globalMatch(text);
    qsizetype offset = 0;
    int page = paged ? 1 : 0;
    int line = 1;
    while (offset < text.size() && !QThread::currentThread()->isInterruptionRequested()) {
        const auto separator = breaks.hasNext() ? breaks.next() : QRegularExpressionMatch{};
        const auto end = separator.hasMatch() ? separator.capturedStart() : text.size();
        while (offset < end) {
            constexpr qsizetype chunkSize = 16384;
            qsizetype size = qMin(chunkSize, end - offset);
            if (offset + size < end && text.at(offset + size - 1).isHighSurrogate())
                --size;
            const auto utf8 = QStringView(text).sliced(offset, size).toUtf8();
            std::vector<cppjieba::KeywordExtractor::Word> words;
            engine->Extract(utf8.toStdString(), words, size_t(size));
            for (const auto &word : words) {
                const QString value = QString::fromUtf8(word.word);
                if (value.size() > 80 || word.offsets.empty()
                    || !std::any_of(value.cbegin(), value.cend(), [](QChar ch) { return ch.isLetter(); }))
                    continue;
                auto &candidate = candidates[value.toCaseFolded()];
                if (candidate.count == 0) {
                    const auto at = qsizetype(word.offsets.front());
                    if (at > utf8.size() || !QByteArrayView(utf8).sliced(at).startsWith(QByteArrayView(word.word)))
                        continue;
                    const auto wordStart = offset + QString::fromUtf8(utf8.constData(), at).size();
                    const auto snippetStart = qMax(offset, wordStart - 36);
                    candidate = {value, 0, 0, page, line, snippetStart, qMin(end - snippetStart, qsizetype(120))};
                }
                candidate.weight += word.weight;
                candidate.count += qsizetype(word.offsets.size());
            }
            offset += size;
            if (QThread::currentThread()->isInterruptionRequested())
                break;
        }
        if (!separator.hasMatch())
            break;
        offset = separator.capturedEnd();
        if (paged && text.at(end) == u'\f') {
            ++page;
            line = 1;
        } else {
            ++line;
        }
    }
    if (QThread::currentThread()->isInterruptionRequested())
        return {{}, tr("关键词提炼已取消。")};

    QList<const Candidate *> ranked;
    ranked.reserve(candidates.size());
    for (const auto &candidate : std::as_const(candidates)) {
        if (candidate.count > 0)
            ranked.append(&candidate);
    }
    const auto count = qMin(ranked.size(), qsizetype(12));
    std::partial_sort(ranked.begin(), ranked.begin() + count, ranked.end(), [](const auto *left, const auto *right) {
        if (left->weight != right->weight)
            return left->weight > right->weight;
        if (left->count != right->count)
            return left->count > right->count;
        return left->word < right->word;
    });
    QVariantList result;
    for (qsizetype index = 0; index < count; ++index) {
        const auto &candidate = *ranked.at(index);
        result.append(QVariantMap{{QStringLiteral("word"), candidate.word}, {QStringLiteral("count"), candidate.count},
            {QStringLiteral("page"), candidate.page}, {QStringLiteral("line"), candidate.line},
            {QStringLiteral("excerpt"), text.mid(candidate.snippetStart, candidate.snippetLength).trimmed()}});
    }
    return {result, result.isEmpty() ? tr("这段内容没有提取到可用的关键词。") : QString()};
}
