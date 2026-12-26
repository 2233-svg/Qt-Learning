#include "lesson_catalog.hpp"

#include <QCryptographicHash>
#include <QDir>
#include <QDirIterator>
#include <QFile>
#include <QFileInfo>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSet>

#include <algorithm>

namespace {
QString readText(const QString& path)
{
    QFile file(path);
    return file.open(QIODevice::ReadOnly) ? QString::fromUtf8(file.readAll()) : QString{};
}

QStringList strings(const QJsonValue& value)
{
    QStringList result;
    for (const auto& item : value.toArray())
        result.append(item.toString());
    return result;
}

QString localId(const QString& path)
{
    return QString::fromLatin1(QCryptographicHash::hash(path.toUtf8(), QCryptographicHash::Sha256)
                                  .toHex().left(20));
}

QStringList resolvePaths(const QStringList& paths, const QString& folder)
{
    QStringList result;
    for (const QString& path : paths)
        result.append(courseFile(folder + "/" + path));
    return result;
}

QStringList expandPattern(const QString& base, const QStringList& parts, qsizetype depth = 0)
{
    QStringList result;
    if (depth >= parts.size() || courseFile(base).isEmpty())
        return result;

    const bool last = depth + 1 == parts.size();
    const QDir directory(courseFile(base));
    const QStringList names = directory.entryList({parts.at(depth)},
        (last ? QDir::Files : QDir::Dirs) | QDir::NoDotAndDotDot, QDir::Name);
    for (const QString& name : names) {
        const auto path = base + "/" + name;
        if (courseFile(path).isEmpty())
            continue;
        if (last)
            result.append(path);
        else
            result.append(expandPattern(path, parts, depth + 1));
    }
    return result;
}

QStringList recursiveMaterials(const QString& folder, const QString& glob)
{
    QString expression = QStringLiteral("^");
    for (qsizetype index = 0; index < glob.size(); ++index) {
        const QChar character = glob.at(index);
        if (character == QLatin1Char('*') && index + 1 < glob.size()
            && glob.at(index + 1) == QLatin1Char('*')) {
            if (index + 2 < glob.size() && glob.at(index + 2) == QLatin1Char('/')) {
                expression += QStringLiteral("(?:.*/)?");
                index += 2;
                continue;
            }
            expression += QStringLiteral(".*");
            ++index;
        } else if (character == QLatin1Char('*')) {
            expression += QStringLiteral("[^/]*");
        } else if (character == QLatin1Char('?')) {
            expression += QStringLiteral("[^/]");
        } else {
            expression += QRegularExpression::escape(QString(character));
        }
    }
    expression += QLatin1Char('$');
    const QRegularExpression pattern(expression, QRegularExpression::CaseInsensitiveOption);
    const QString root = courseFile(folder);
    if (root.isEmpty())
        return {};

    QStringList result;
    QDirIterator files(root, QDir::Files | QDir::NoDotAndDotDot | QDir::NoSymLinks,
                       QDirIterator::Subdirectories);
    const QDir relativeTo(root);
    while (files.hasNext()) {
        const QString path = files.next();
        const QString relative = relativeTo.relativeFilePath(path).replace(QLatin1Char('\\'), QLatin1Char('/'));
        if (pattern.match(relative).hasMatch())
            result.append(folder + "/" + relative);
    }
    std::sort(result.begin(), result.end());
    return result;
}

LessonEntry sourceLesson(const QString& source, const QString& title, const QString& section)
{
    LessonEntry result;
    result.id = localId(source);
    result.title = title;
    result.source = source;
    result.section = section;
    return result;
}

QString titleOf(const QString& source)
{
    const QFileInfo info(source);
    if (info.suffix() == QStringLiteral("md")) {
        const auto line = readText(courseFile(source)).section('\n', 0, 0).trimmed();
        if (line.startsWith(QStringLiteral("# ")))
            return line.mid(2);
    }
    if (info.fileName() == QStringLiteral("main.cpp") || info.fileName() == QStringLiteral("README.md"))
        return QDir(info.path()).dirName() + "/" + info.fileName();
    return info.fileName();
}

void addCollection(LearningCourse& course, const QString& folder, const QString& name)
{
    QStringList pattern;
    if (name == QStringLiteral("io"))
        pattern = {"exercises", "*.cpp"};
    else if (name == QStringLiteral("architecture"))
        pattern = {"0[1-9]-*", "main.cpp"};
    else
        return;

    for (const auto& path : expandPattern(folder, pattern)) {
        auto title = name == QStringLiteral("architecture")
            ? QDir(QFileInfo(path).path()).dirName() : QFileInfo(path).completeBaseName();
        if (name == QStringLiteral("io")) {
            const auto heading = readText(courseFile(path)).section('\n', 1, 1);
            const auto description = heading.section(QChar(u'：'), 1).trimmed();
            if (!description.isEmpty())
                title = title.section('_', 0, 0) + QStringLiteral(" · ") + description;
        }
        auto entry = sourceLesson(path, title, QStringLiteral("原练习"));
        entry.runnable = true;
        entry.projectTask = true;
        entry.standard = 17;
        if (name == QStringLiteral("io")) {
            entry.goal = QStringLiteral("从空白实现原题，代码中的注释给出了要求和验收标准。");
            entry.exercise = QStringLiteral("先写一条最小可运行路径，再按题目要求加入边界和失败检查。");
            entry.expected = QStringLiteral("每次运行使用新的临时目录。跨进程追加、重启恢复和 Release 性能测试请用原项目命令。");
        } else {
            entry.goal = QStringLiteral("在原示例中学习这一课的输入与输出。");
            entry.exercise = QStringLiteral("先运行原示例，再改一个输入，比较前后的实际结果。");
            entry.expected = QStringLiteral("实际输出按先后顺序显示，可以逐条查看。");
        }
        if (name == QStringLiteral("architecture")) {
            entry.includes = {courseFile(folder + "/include")};
        }
        course.lessons.append(entry);
    }
}
} // namespace

QString repositoryPath()
{
    return QDir(QStringLiteral(LEARNING_REPOSITORY)).canonicalPath();
}

QString courseFile(const QString& relativePath)
{
    const auto repo = repositoryPath();
    if (repo.isEmpty() || QDir::isAbsolutePath(relativePath))
        return {};
    const auto absolute = QFileInfo(QDir(repo).filePath(relativePath)).canonicalFilePath();
    const auto excluded = repo + QStringLiteral("/14-qt-frontier-projects/04-price-monitor");
    if (!absolute.startsWith(repo + "/")
        || absolute == excluded || absolute.startsWith(excluded + "/"))
        return {};
    return absolute;
}

bool PracticeTarget::matches(const LessonEntry& lesson) const
{
    return source == lesson.source && (arguments.isEmpty() || arguments == lesson.arguments);
}

QList<LearningCourse> loadCourses(QString* error, const QString& onlyCourse)
{
    const auto file = courseFile(QStringLiteral("tools/learning-workbench/catalog.json"));
    const auto document = QJsonDocument::fromJson(readText(file).toUtf8());
    if (!document.isArray()) {
        *error = QStringLiteral("无法读取课程目录。请从仓库内重新构建或启动工作台。");
        return {};
    }

    QList<LearningCourse> courses;
    for (const auto& item : document.array()) {
        const auto location = item.toObject();
        const auto id = location.value("id").toString();
        if (!location.contains("workbench") || (!onlyCourse.isEmpty() && id != onlyCourse))
            continue;
        const auto folder = location.value("folder").toString();
        const auto path = folder + "/workbench/course.json";
        const auto data = QJsonDocument::fromJson(readText(courseFile(path)).toUtf8()).object();
        LearningCourse course{id, data.value("title").toString(), strings(data.value("view")), {},
                              data.value("navigation").toString() == QStringLiteral("chapters")};
        const auto layout = data.value("layout").toObject();
        course.editorShare = std::clamp(layout.value("editorShare").toInt(52), 30, 65);
        course.showPlayback = layout.value("playback").toBool();
        course.feedbackTitle = layout.value("feedbackTitle").toString();
        if (course.id.isEmpty() || course.title.isEmpty() || courseFile(folder).isEmpty()) {
            *error = QStringLiteral("课程目录无效：%1").arg(folder);
            return {};
        }

        for (const auto& item : data.value("lessons").toArray()) {
            const auto lab = item.toObject();
            LessonEntry lesson;
            lesson.id = lab.value("id").toString();
            lesson.section = lab.value("section").toString();
            lesson.title = lab.value("title").toString();
            lesson.goal = lab.value("goal").toString();
            lesson.exercise = lab.value("exercise").toString();
            lesson.expected = lab.value("expected").toString();
            lesson.prediction = lab.value("prediction").toString();
            lesson.inputLabel = lab.value("inputLabel").toString();
            lesson.inputDefault = lab.value("inputDefault").toInt(5);
            lesson.source = folder + "/" + lab.value("source").toString();
            lesson.modules = strings(lab.value("qt"));
            lesson.includes = resolvePaths(strings(lab.value("include")), folder);
            lesson.extraSources = resolvePaths(strings(lab.value("extra")), folder);
            for (const auto& shader : strings(lab.value("shaders")))
                lesson.shaders.append(folder + "/" + shader);
            if (!lesson.shaders.isEmpty()
                && (lesson.shaders.size() != 2 || !lesson.shaders.at(0).endsWith(".vert")
                    || !lesson.shaders.at(1).endsWith(".frag")
                    || std::ranges::any_of(lesson.shaders, [](const auto& shader) { return courseFile(shader).isEmpty(); }))) {
                *error = QStringLiteral("需要一组有效的 Vulkan 顶点与片段着色器：%1").arg(lesson.source);
                return {};
            }
            for (const auto& file : strings(lab.value("edit"))) {
                const auto relative = folder + "/" + file;
                if ((!lesson.extraSources.contains(courseFile(relative)) && !lesson.shaders.contains(relative))
                    || lesson.editableSources.contains(relative)) {
                    *error = QStringLiteral("可编辑文件需列为本节编译源文件：%1").arg(relative);
                    return {};
                }
                lesson.editableSources.append(relative);
            }
            QSet<QString> outcomeIds;
            for (const auto& value : lab.value("outcomes").toArray()) {
                const auto outcome = value.toObject();
                ProjectOutcome item{outcome.value("id").toString(), outcome.value("label").toString()};
                if (item.id.isEmpty() || item.label.isEmpty() || outcomeIds.contains(item.id)) {
                    *error = QStringLiteral("项目验收项无效：%1").arg(lesson.source);
                    return {};
                }
                outcomeIds.insert(item.id);
                lesson.outcomes.append(std::move(item));
            }
            lesson.standard = lab.value("standard").toInt(20);
            lesson.googleTest = lab.value("gtest").toBool();
            lesson.sockets = lab.value("sockets").toBool();
            lesson.automoc = lab.value("automoc").toBool();
            lesson.nativeGraphics = lab.value("nativeGraphics").toBool();
            lesson.interactive = lab.value("interactive").toBool();
            lesson.arguments = strings(lab.value("args"));
            lesson.supersededStarterHashes = strings(lab.value("supersededStarterHashes"));
            const auto draftFrom = lab.value("draftFrom").toString();
            if (!draftFrom.isEmpty())
                lesson.priorDraftId = localId(folder + "/" + draftFrom);
            for (const auto& target : lab.value("practice").toArray()) {
                const auto details = target.toObject();
                const auto source = target.isString() ? target.toString() : details.value("source").toString();
                lesson.practiceTargets.append({folder + "/" + source, strings(details.value("args"))});
            }
            lesson.runnable = true;
            if (lesson.id.isEmpty() || courseFile(lesson.source).isEmpty()
                || lesson.includes.contains(QString{}) || lesson.extraSources.contains(QString{})) {
                *error = QStringLiteral("练习文件缺失：%1").arg(lesson.source);
                return {};
            }
            course.lessons.append(lesson);
        }

        addCollection(course, folder, data.value("collection").toString());
        for (const auto& item : data.value("originals").toArray()) {
            const auto original = item.toObject();
            const auto path = folder + "/" + original.value("source").toString();
            auto entry = sourceLesson(path, original.value("title").toString(), QStringLiteral("原项目实操"));
            entry.arguments = strings(original.value("args"));
            if (!entry.arguments.isEmpty())
                entry.id = localId(path + " " + entry.arguments.join(' '));
            entry.extraSources = resolvePaths(strings(original.value("extra")), folder);
            entry.includes = resolvePaths(strings(original.value("include")), folder);
            entry.modules = strings(original.value("qt"));
            entry.googleTest = original.value("gtest").toBool();
            entry.sockets = original.value("sockets").toBool();
            entry.automoc = original.value("automoc").toBool();
            const auto expected = original.value("expected").toString(
                QStringLiteral("实际输出会按行显示。未写观测点的原自检用退出状态报告结果。"));
            entry.goal = original.value("goal").toString(QStringLiteral("运行项目入口，核对实际输出。"));
            entry.exercise = original.value("exercise").toString(QStringLiteral("先运行项目示例，再修改一处输入或规则。"));
            entry.expected = expected;
            entry.runnable = true;
            entry.projectTask = true;
            if (courseFile(path).isEmpty() || entry.includes.contains(QString{}) || entry.extraSources.contains(QString{})) {
                *error = QStringLiteral("原练习文件缺失：%1").arg(path);
                return {};
            }
            course.lessons.append(entry);
        }
        QSet<QString> materials;
        for (const auto& lesson : course.lessons)
            materials.insert(lesson.source);
        for (const auto& glob : strings(data.value("materials"))) {
            const auto paths = glob.contains(QStringLiteral("**"))
                ? recursiveMaterials(folder, glob) : expandPattern(folder, glob.split('/'));
            if (paths.isEmpty()) {
                *error = QStringLiteral("资料清单未匹配到文件：%1/%2").arg(folder, glob);
                return {};
            }
            for (const auto& path : paths) {
                if (materials.contains(path))
                    continue;
                materials.insert(path);
                course.lessons.append(sourceLesson(path, titleOf(path), QStringLiteral("原项目与进阶资料")));
            }
        }
        for (const auto& lesson : course.lessons) {
            for (const auto& target : lesson.practiceTargets) {
                if (std::none_of(course.lessons.cbegin(), course.lessons.cend(), [&](const LessonEntry& entry) {
                        return entry.id != lesson.id && target.matches(entry);
                    })) {
                    *error = QStringLiteral("找不到对应原项目课题：%1").arg(target.source);
                    return {};
                }
            }
        }
        courses.append(course);
    }
    return courses;
}

QString lessonSource(const LessonEntry& lesson)
{
    return readText(courseFile(lesson.source));
}
