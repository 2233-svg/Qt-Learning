#include "task_model.hpp"

QVariant TaskModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= rowCount() || index.column() >= 2) return {};
    const auto& row = rows_[index.row()];
    if (role == Qt::DisplayRole || role == Qt::EditRole)
        return index.column() == 0 ? row.title : (row.done ? QStringLiteral("完成") : QStringLiteral("待处理"));
    return {};
}
QVariant TaskModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (role != Qt::DisplayRole) return {};
    if (orientation == Qt::Vertical) return section + 1;
    if (section == 0) return QStringLiteral("任务 / 双击编辑");
    if (section == 1) return QStringLiteral("状态");
    return {};
}
Qt::ItemFlags TaskModel::flags(const QModelIndex& index) const
{
    if (!index.isValid()) return Qt::NoItemFlags;
    return Qt::ItemIsEnabled | Qt::ItemIsSelectable | (index.column() == 0 ? Qt::ItemIsEditable : Qt::NoItemFlags);
}
bool TaskModel::setData(const QModelIndex& index, const QVariant& value, int role)
{
    if (role != Qt::EditRole || !index.isValid() || index.column() != 0 || index.row() >= rowCount()) return false;
    const auto title = value.toString().trimmed();
    if (title.isEmpty() || title.size() > 128) return false;
    rows_[index.row()].title = title;
    emit dataChanged(index, index, {Qt::DisplayRole, Qt::EditRole});
    return true;
}
bool TaskModel::append(QString title)
{
    title = title.trimmed();
    if (title.isEmpty() || title.size() > 128 || rowCount() >= 1000) return false;
    const auto position = rowCount();
    beginInsertRows({}, position, position); rows_.push_back({title, false}); endInsertRows();
    return true;
}
bool TaskModel::removeRows(int row, int count, const QModelIndex& parent)
{
    if (parent.isValid() || row < 0 || count <= 0 || row >= rowCount() || count > rowCount() - row) return false;
    beginRemoveRows({}, row, row + count - 1);
    rows_.erase(rows_.begin() + row, rows_.begin() + row + count);
    endRemoveRows(); return true;
}
