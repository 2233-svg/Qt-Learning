#include "localembeddings.h"

#include <QCoreApplication>
#include <QDir>
#include <QFileInfo>
#include <QHostAddress>
#include <QJsonDocument>
#include <QJsonObject>
#include <QNetworkProxy>
#include <QNetworkReply>
#include <QTcpServer>
#include <QTimer>
#include <QUuid>

#include <cmath>

namespace
{
const auto ModelName = QStringLiteral("bge-small-zh-v1.5-q8_0.gguf");
QDir runtime() { return QDir(QCoreApplication::applicationDirPath() + QStringLiteral("/embedding-runtime")); }

QNetworkRequest request(quint16 port, const QString &path, const QByteArray &token)
{
    QNetworkRequest value(QUrl(QStringLiteral("http://127.0.0.1:%1%2").arg(port).arg(path)));
    value.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    value.setRawHeader("Authorization", "Bearer " + token);
    value.setTransferTimeout(15000);
    return value;
}
}

LocalEmbeddings::LocalEmbeddings()
{
    m_network.setProxy(QNetworkProxy::NoProxy);
    connect(&m_process, &QProcess::started, this, &LocalEmbeddings::checkReady);
    connect(&m_process, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart)
            fail();
    });
    connect(&m_process, &QProcess::finished, this, [this](int, QProcess::ExitStatus) {
        if (!m_stopping)
            fail();
    });
}

LocalEmbeddings::~LocalEmbeddings()
{
    m_stopping = true;
    m_process.disconnect(this);
    if (m_process.state() != QProcess::NotRunning) {
        m_process.kill();
        m_process.waitForFinished(1500);
    }
}

bool LocalEmbeddings::available()
{
    const auto dir = runtime();
    return QFileInfo(dir.filePath(QStringLiteral("llama-server.exe"))).isFile()
        && QFileInfo(dir.filePath(ModelName)).isFile();
}

void LocalEmbeddings::submit(const QJsonArray &texts, bool query, Completion completed)
{
    if (!available() || (m_lastFailure.isValid() && m_lastFailure.elapsed() < 60000)) {
        QTimer::singleShot(0, this, [completed] { completed({}); });
        return;
    }
    m_waiting.append({texts, query, std::move(completed)});
    if (m_ready) {
        submitNext();
        return;
    }
    if (m_process.state() != QProcess::NotRunning)
        return;
    QTcpServer probe;
    if (!probe.listen(QHostAddress::LocalHost)) {
        fail();
        return;
    }
    m_port = probe.serverPort();
    probe.close();
    m_accessToken = QUuid::createUuid().toByteArray(QUuid::WithoutBraces);
    m_startTime.start();
    const auto dir = runtime();
    m_process.setWorkingDirectory(dir.absolutePath());
    m_process.setStandardOutputFile(QProcess::nullDevice());
    m_process.setStandardErrorFile(QProcess::nullDevice());
    m_process.start(dir.filePath(QStringLiteral("llama-server.exe")), {QStringLiteral("-m"), dir.filePath(ModelName),
        QStringLiteral("--host"), QStringLiteral("127.0.0.1"), QStringLiteral("--port"), QString::number(m_port),
        QStringLiteral("--api-key"), QString::fromLatin1(m_accessToken), QStringLiteral("--embedding"),
        QStringLiteral("--pooling"), QStringLiteral("cls"), QStringLiteral("--no-webui"), QStringLiteral("--no-warmup"),
        QStringLiteral("--ctx-size"), QStringLiteral("8192"), QStringLiteral("--parallel"), QStringLiteral("1"),
        QStringLiteral("--batch-size"), QStringLiteral("8192"), QStringLiteral("--ubatch-size"), QStringLiteral("8192"),
        QStringLiteral("--threads"), QStringLiteral("2")});
}

void LocalEmbeddings::checkReady()
{
    if (m_process.state() != QProcess::Running || m_ready)
        return;
    if (m_startTime.elapsed() > 12000) {
        m_process.kill();
        return;
    }
    auto *reply = m_network.get(request(m_port, QStringLiteral("/health"), m_accessToken));
    connect(reply, &QNetworkReply::finished, this, [this, reply] {
        const bool ok = reply->error() == QNetworkReply::NoError
            && reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt() == 200;
        reply->deleteLater();
        if (m_process.state() != QProcess::Running)
            return;
        if (ok) {
            m_ready = true;
            submitNext();
        } else {
            QTimer::singleShot(150, this, &LocalEmbeddings::checkReady);
        }
    });
}

void LocalEmbeddings::submitNext()
{
    if (!m_ready || m_sending || m_waiting.isEmpty())
        return;
    const Job job = m_waiting.takeFirst();
    m_sending = true;
    QJsonArray inputs;
    for (const auto &value : job.texts) {
        QString text = value.toString().left(430);
        if (job.query)
            text.prepend(QStringLiteral("为这个句子生成表示以用于检索相关文章："));
        inputs.append(text);
    }
    auto call = request(m_port, QStringLiteral("/v1/embeddings"), m_accessToken);
    call.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));
    auto *reply = m_network.post(call, QJsonDocument(QJsonObject{{QStringLiteral("input"), inputs}}).toJson(QJsonDocument::Compact));
    connect(reply, &QNetworkReply::finished, this, [this, reply, job] {
        Vectors vectors;
        if (reply->error() == QNetworkReply::NoError && reply->bytesAvailable() <= 3 * 1024 * 1024) {
            const auto rows = QJsonDocument::fromJson(reply->readAll()).object().value(QStringLiteral("data")).toArray();
            if (rows.size() == job.texts.size()) {
                vectors.resize(rows.size());
                for (const auto &row : rows) {
                    const auto record = row.toObject();
                    const int index = record.value(QStringLiteral("index")).toInt(-1);
                    const auto values = record.value(QStringLiteral("embedding")).toArray();
                    if (index < 0 || index >= vectors.size() || values.size() != 512 || !vectors[index].isEmpty()) {
                        vectors.clear();
                        break;
                    }
                    for (const auto &value : values) {
                        vectors[index].append(float(value.toDouble()));
                    }
                }
            }
        }
        reply->deleteLater();
        m_sending = false;
        job.completed(vectors);
        submitNext();
    });
}

void LocalEmbeddings::fail()
{
    m_ready = false;
    m_lastFailure.start();
    const auto waiting = std::move(m_waiting);
    m_waiting.clear();
    for (const auto &job : waiting)
        job.completed({});
}
