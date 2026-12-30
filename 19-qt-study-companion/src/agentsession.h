#pragma once

#include <QString>

namespace AgentSession
{
QString lastThread(const QString &workspace);
bool save(const QString &workspace, const QString &threadId);
bool prepareResume(const QString &workspace, const QString &threadId);
bool clear(const QString &workspace);
}
