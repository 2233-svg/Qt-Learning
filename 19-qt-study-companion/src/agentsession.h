#pragma once

#include <QString>

namespace AgentSession
{
QString lastThread(const QString &workspace);
bool save(const QString &workspace, const QString &threadId, const QString &sessionHome = {});
bool prepareResume(const QString &workspace, const QString &threadId, const QString &sessionHome = {});
bool clear(const QString &workspace);
}
