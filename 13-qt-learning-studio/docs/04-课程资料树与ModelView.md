# 第 04 课：课程资料树与 Model/View

本课把文件系统模型、过滤代理和视图分开，理解大型资料库为何不应手工把每个条目塞进控件。

**学习内容**：`QFileSystemModel`、`QSortFilterProxyModel`、`QTreeView`、索引映射、递归过滤、选择状态和文件信息。入口在 `src/mainwindow.cpp` 的 `CourseFileFilter` 与 `buildMaterialsPanel()`。

**仓库材料**：Qt Model/View 教程；`03-cpp-data-structures-and-algorithms` 的数组搜索、排序、树/图/哈希；`05-cpp-file-io-practice` 的路径和目录遍历题。

**动手与验收**：添加扩展名筛选与排序；解释 proxy index 和 source index 的关系；搜索子目录文件时保留其父目录；确认 `.git` 内部对象隐藏，课程点文件仍可浏览。
