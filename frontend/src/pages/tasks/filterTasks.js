function assigneeIds(task) {
  if (Array.isArray(task?.assignees) && task.assignees.length > 0) {
    return task.assignees.map((person) => person?.id).filter(Boolean);
  }
  return task?.assignee?.id ? [task.assignee.id] : [];
}

/**
 * Client-side view of the task list. `filter` is `all`, `mine`, `unassigned`,
 * or a member id. The task records themselves are not changed.
 */
export function filterTasksByAssignee(tasks, filter, currentUserId) {
  const list = Array.isArray(tasks) ? tasks : [];
  if (!filter || filter === 'all') return list;
  if (filter === 'unassigned') return list.filter((task) => assigneeIds(task).length === 0);
  const selectedId = filter === 'mine' ? currentUserId : filter;
  if (!selectedId) return list;
  return list.filter((task) => assigneeIds(task).includes(selectedId));
}
