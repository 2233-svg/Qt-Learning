#pragma once

#include <QList>
#include <QString>

namespace git_chapters {
struct Step {
    QString command;
    QString hint;
    int expectedExit = 0;
};

struct Chapter {
    QString id;
    QString title;
    QString intro;
    QList<Step> steps;
    bool usesEditor = false;
};

inline const QList<Chapter> chapters{
    {"inspect", "认识仓库与 HEAD", "先确定当前分支、最新提交和远端。再编辑下方代码中的输出文字，保存后重跑第一条命令。", {
        {"git status --short --branch", "第一行是分支。编辑并保存后，看看 src/main.cpp 的状态。"},
        {"git log -1 --oneline", "在右侧图中找到同一个提交编号和 HEAD。"},
        {"git branch -avv", "本地 main 与 origin/main 目前各指向哪笔提交？"},
        {"git remote -v", "查看练习仓库的 origin 路径。"},
    }},
    {"stage", "暂存、取消暂存与提交", "修改下方代码中的输出文字并保存。观察同一处改动在工作区和暂存区之间移动。", {
        {"git diff -- src/main.cpp", "保存代码后查看未暂存的差异。"},
        {"git add -- src/main.cpp", "右侧的修改应进入暂存区。"},
        {"git diff --cached -- src/main.cpp", "查看下一笔提交将包含的差异。"},
        {"git restore --staged -- src/main.cpp", "取消暂存后，代码内容还在，右侧的修改回到工作区。"},
        {"git add -- src/main.cpp", "将这处改动重新放进暂存区。"},
        {"git commit -m \"更新程序输出\"", "文件变化表应清空，提交图新增一笔。"},
    }, true},
    {"branches", "分支与合并", "从干净的 main 开始。用空提交练分叉和合并，重点观察 HEAD、分支引用和图中的父子连线。", {
        {"git switch -c feature", "新分支和 main 最初指向同一笔提交。"},
        {"git commit --allow-empty -m \"功能分支提交\"", "功能分支前进，main 仍指向原先的提交。"},
        {"git switch main", "HEAD 回到 main。"},
        {"git commit --allow-empty -m \"主线提交\"", "现在两条分支各有一笔新提交。"},
        {"git merge --no-edit feature", "查看新的合并提交怎样连接两条分支。"},
    }},
    {"conflict", "制造并解决合并冲突", "从干净的 main 开始。分别在两条分支修改代码中同一行，并按每步提示保存。", {
        {"git switch -c conflict-demo", "切到新分支后，把输出文字改成 Feature version 并保存。"},
        {"git add -- src/main.cpp", "先暂存 Feature version。"},
        {"git commit -m \"功能版本\"", "把功能分支的修改写入历史。"},
        {"git switch main", "回到主线后，把同一行的输出文字改成 Main version 并保存。"},
        {"git add -- src/main.cpp", "暂存主线版本。"},
        {"git commit -m \"主线版本\"", "现在同一行在两条分支有不同内容。"},
        {"git merge --no-edit conflict-demo", "退出码 1 表示这次练习产生了冲突。对照右侧状态和下方冲突标记，手动整理成一行有效 C++ 并保存。", 1},
        {"git add -- src/main.cpp", "先删去冲突标记、保留期望的输出并保存。再用这条命令标记已解决。"},
        {"git commit -m \"解决输出冲突\"", "查看合并提交和清理后的工作区状态。"},
    }, true},
    {"stash", "临时收起工作进度", "修改输出文字并保存，先留在工作区。观察 stash 如何收起并恢复文件内容。", {
        {"git diff -- src/main.cpp", "确认有一处待修改的输出文字。"},
        {"git stash push -m \"临时保存输出修改\" -- src/main.cpp", "观察代码恢复到提交版本，文件变化表相应清空。"},
        {"git stash list", "确认刚才的修改仍有一条保存记录。"},
        {"git stash pop", "核对修改是否回到代码区和右侧工作区列。"},
    }, true},
    {"rebase", "把分支接到新基线", "从干净的 main 开始。制造一处分叉，记录功能提交的编号，再观察 rebase 后的父提交与编号。", {
        {"git switch -c rebase-demo", "从当前 main 创建待整理的分支。"},
        {"git commit --allow-empty -m \"待整理的功能\"", "在右侧记下这笔功能提交的编号。"},
        {"git switch main", "回到主线。"},
        {"git commit --allow-empty -m \"更新基线\"", "主线与功能分支现在已经分叉。"},
        {"git switch rebase-demo", "确认 HEAD 指向要整理的分支。"},
        {"git rebase --keep-empty main", "功能提交应接在新基线之后，并获得新的编号。"},
    }},
    {"undo", "标签与撤销提交", "从干净的 main 开始。记下当前版本，修改代码的输出文字并保存，再练习用一笔新提交撤销改动。", {
        {"git tag -a practice-base -m \"练习起点\"", "图中出现标签。后续提交时标签应留在原来的位置。"},
        {"git add -- src/main.cpp", "把新修改的输出放入暂存区。"},
        {"git commit -m \"待撤销的输出修改\"", "确认这笔提交包含了修改。"},
        {"git revert --no-edit HEAD", "观察代码恢复，提交图多出一笔撤销提交。"},
        {"git log -3 --oneline", "对照标签、原修改与撤销提交各自的位置。"},
    }, true},
    {"remote", "本地远端与跟踪分支", "在练习仓库的本地 origin 上操作。观察本地分支在推送前后是否有对应的远端跟踪引用。", {
        {"git remote -v", "确认 origin 指向本地练习远端。"},
        {"git switch -c remote-demo", "创建一个用于推送的新分支。"},
        {"git commit --allow-empty -m \"准备推送\"", "提交图此时只显示本地 remote-demo。"},
        {"git push -u origin remote-demo", "推送后应出现 origin/remote-demo，并建立上游关系。"},
        {"git fetch origin", "更新远端跟踪引用，再看本地 HEAD 是否移动。"},
        {"git branch -vv", "查看 remote-demo 的上游与领先或落后状态。"},
    }},
    {"release", "实作 · 固定版本并发布修复", "把版本标签、修复分支、推送和回退连成一次完整交付。右侧提交图始终显示实际标签和远端引用。", {
        {"git switch -c release-lab", "为这次交付创建分支。"},
        {"git tag -a lab-v1 -m \"可交付基线\"", "找到在当前提交上的版本标签。"},
        {"git add -- src/main.cpp", "在编辑器修改输出并保存后，将实际修复放入暂存区。"},
        {"git commit -m \"发布修复\"", "分支前进，版本标签留在旧提交。"},
        {"git push -u origin release-lab", "观察实际生成的远端跟踪引用。"},
        {"git push origin lab-v1", "将版本标签推到本地练习远端。"},
        {"git revert --no-edit HEAD", "新增一笔回退提交，保留已发布的历史。"},
        {"git log --oneline --decorate -4", "对照版本、已推送修复和本地回退的位置。"},
    }, true},
};
} // namespace git_chapters
