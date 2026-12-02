import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { filterTasksByAssignee } from './filterTasks.js';

const tasks = [
  { id: '1', title: 'Kitchen', assignee: { id: 'mahij' } },
  { id: '2', title: 'Bins', assignee: { id: 'preeti' } },
  { id: '3', title: 'Shared', assignees: [{ id: 'mahij' }, { id: 'preeti' }] },
  { id: '4', title: 'Nobody' },
];

describe('task assignee filter', () => {
  it('returns every task by default', () => {
    assert.deepEqual(filterTasksByAssignee(tasks, 'all', 'mahij').map((task) => task.id), ['1', '2', '3', '4']);
  });

  it('keeps tasks assigned to the current member, including a shared assignment', () => {
    assert.deepEqual(filterTasksByAssignee(tasks, 'mine', 'mahij').map((task) => task.id), ['1', '3']);
  });

  it('filters to one household member', () => {
    assert.deepEqual(filterTasksByAssignee(tasks, 'preeti', 'mahij').map((task) => task.id), ['2', '3']);
  });

  it('returns an empty list when that member has no tasks', () => {
    assert.deepEqual(filterTasksByAssignee(tasks, 'sam', 'mahij'), []);
  });

  it('returns only tasks with no assignee', () => {
    assert.deepEqual(filterTasksByAssignee(tasks, 'unassigned', 'mahij').map((task) => task.id), ['4']);
  });

  it('does not change the original list', () => {
    filterTasksByAssignee(tasks, 'mine', 'mahij');
    assert.equal(tasks.length, 4);
    assert.equal(tasks[0].assignee.id, 'mahij');
  });
});
