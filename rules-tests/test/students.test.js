// «الطلبة»: adding one student (StudentsRepository.add) — the student, a
// practical group's member list and an audit entry in one batch.
import { describe, it, before, beforeEach, after } from 'node:test';
import { assertFails, assertSucceeds } from '@firebase/rules-unit-testing';
import { arrayRemove, arrayUnion, collection, doc, getDoc, getDocs, query, serverTimestamp, setDoc, where, writeBatch } from 'firebase/firestore';
import { createEnv, seed, as, student, SUPER, SM3, T1, T2, GROUP_A } from './helpers.js';

let env;
before(async () => { env = await createEnv(); });
beforeEach(async () => { await env.clearFirestore(); await seed(env); });
after(async () => { await env.cleanup(); });

function addBatch(db, actor, id, stageId, groupId) {
  const batch = writeBatch(db);
  batch.set(doc(db, 'students', id), { ...student(id, stageId), createdAt: serverTimestamp(), createdBy: actor });
  if (groupId) {
    batch.update(doc(db, 'groups', groupId),
      { studentIds: arrayUnion(id), updatedAt: serverTimestamp(), updatedBy: actor });
  }
  batch.set(doc(collection(db, 'auditLog')), {
    actor, action: 'student.create', targetPath: `students/${id}`, stageId, at: serverTimestamp(), departmentId: 'cs',
  });
  return batch.commit();
}

describe('adding one student', () => {
  it('a stage manager adds one to their stage, into a practical group', async () => {
    await assertSucceeds(addBatch(as(env, SM3), SM3, '3005', '3-morning', GROUP_A));
  });

  it('an admin adds one to any stage', async () => {
    await assertSucceeds(addBatch(as(env, SUPER), SUPER, '1005', '1-evening'));
  });

  it('a stage manager cannot add to another stage, nor overwrite a student of one', async () => {
    await assertFails(addBatch(as(env, SM3), SM3, '1006', '1-evening'));
    // 2001 is in 1-evening: writing it into 3-morning would be an update the rules refuse.
    await assertFails(addBatch(as(env, SM3), SM3, '2001', '3-morning'));
  });

  it('a stage manager cannot read a missing student (the app relies on the rules instead)', async () => {
    await assertFails(getDoc(doc(as(env, SM3), 'students', '7777')));
    await assertSucceeds(getDoc(doc(as(env, SUPER), 'students', '7777')));
  });

  it('a teacher cannot add students', async () => {
    await assertFails(setDoc(doc(as(env, T1), 'students', '3006'), student('3006', '3-morning')));
  });
});

// «نقل إلى مرحلة أخرى» (StudentsRepository.transfer): the student, their
// groups, their stats copied to the new stage's course, their leaves and an
// audit entry in one batch — for whoever manages both stages.
function transferBatch(db, actor, id, from, to, { stats = {}, leaveId } = {}) {
  const batch = writeBatch(db);
  batch.set(doc(db, 'students', id), { ...student(id, to), updatedAt: serverTimestamp(), updatedBy: actor }, { merge: true });
  for (const [courseId, bySession] of Object.entries(stats)) {
    batch.set(doc(db, 'stats', `${courseId}__${id}`), {
      courseId, studentId: id, stageId: to, bySession, updatedAt: serverTimestamp(), departmentId: 'cs',
    }, { merge: true });
  }
  if (leaveId) batch.update(doc(db, 'leaves', leaveId), { stageId: to });
  batch.set(doc(collection(db, 'auditLog')), {
    actor, action: 'student.transfer', targetPath: `students/${id}`, stageId: to, at: serverTimestamp(), departmentId: 'cs',
  });
  return batch.commit();
}

describe('moving a student to another stage', () => {
  it('an admin moves an evening student to a morning stage with their absences', async () => {
    await assertSucceeds(transferBatch(as(env, SUPER), SUPER, '2001', '1-evening', '3-morning', {
      stats: { 'CS301_3-morning': { 'CS101_1-evening__theory__all__20261101__1': 'absent' } },
    }));
    const moved = await getDoc(doc(as(env, SUPER), 'students', '2001'));
    if (moved.data().stageId !== '3-morning') throw new Error('not moved');
  });

  it('a stage manager moves a student and their leave within stages they manage only', async () => {
    // SM3 manages 3-morning only: neither out of it nor into it from elsewhere.
    await assertFails(transferBatch(as(env, SM3), SM3, '1001', '3-morning', '1-evening'));
    await assertFails(transferBatch(as(env, SM3), SM3, '2001', '1-evening', '3-morning'));
    await assertFails(transferBatch(as(env, T1), T1, '1001', '3-morning', '1-evening'));
    await assertSucceeds(transferBatch(as(env, SUPER), SUPER, '1001', '3-morning', '1-evening', { leaveId: 'leave-1' }));
  });
});

// «مجاميع العملي» in the student dialog (StudentsRepository.update): out of
// one group, into another, and a `student.groups` audit entry, in one batch.
describe('changing a student\'s practical groups', () => {
  const GROUP_B = 'CS301_3-morning__B';
  beforeEach(async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), 'groups', GROUP_B), {
        courseId: 'CS301_3-morning', stageId: '3-morning', name: 'B', studentIds: [],
      });
    });
  });

  function moveBatch(db, actor, id, from, to, stageId) {
    const batch = writeBatch(db);
    const stamp = { updatedAt: serverTimestamp(), updatedBy: actor };
    if (from) batch.update(doc(db, 'groups', from), { studentIds: arrayRemove(id), ...stamp });
    batch.update(doc(db, 'groups', to), { studentIds: arrayUnion(id), ...stamp });
    batch.set(doc(collection(db, 'auditLog')), {
      actor, action: 'student.groups', targetPath: `students/${id}`, stageId,
      before: { CS301: from ? 'A' : '' }, after: { CS301: 'B' }, at: serverTimestamp(), departmentId: 'cs',
    });
    return batch.commit();
  }

  it('a stage manager moves a student of their stage from A to B', async () => {
    await assertSucceeds(moveBatch(as(env, SM3), SM3, '1001', GROUP_A, GROUP_B, '3-morning'));
  });

  it('an admin puts a student with no group into one', async () => {
    await assertSucceeds(moveBatch(as(env, SUPER), SUPER, '3009', null, GROUP_B, '3-morning'));
  });

  it('a teacher cannot change groups, nor a stage manager of another stage', async () => {
    await assertFails(moveBatch(as(env, T1), T1, '1001', GROUP_A, GROUP_B, '3-morning'));
    await assertFails(moveBatch(as(env, T2), T2, '1001', GROUP_A, GROUP_B, '3-morning'));
  });
});

// «حذف الطالب» in the student dialog (StudentsRepository.delete): the
// student, their group places, `stats` and leaves, and an audit entry.
describe('deleting a student', () => {
  const STAT = `${'CS301_3-morning'}__1001`;
  beforeEach(async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), 'stats', STAT), {
        courseId: 'CS301_3-morning', studentId: '1001', stageId: '3-morning', bySession: { s1: 'absent' }, departmentId: 'cs',
      });
    });
  });

  async function deleteStudent(db, actor) {
    // The reads the repository makes, by stage — rules must allow them too.
    const stats = await getDocs(query(collection(db, 'stats'), where('stageId', '==', '3-morning'), where('studentId', '==', '1001')));
    const leaves = await getDocs(query(collection(db, 'leaves'), where('stageId', '==', '3-morning'), where('studentId', '==', '1001')));
    const batch = writeBatch(db);
    batch.delete(doc(db, 'students', '1001'));
    batch.update(doc(db, 'groups', GROUP_A), { studentIds: arrayRemove('1001'), updatedAt: serverTimestamp(), updatedBy: actor });
    for (const d of [...stats.docs, ...leaves.docs]) batch.delete(d.ref);
    batch.set(doc(collection(db, 'auditLog')), {
      actor, action: 'student.delete', targetPath: 'students/1001', stageId: '3-morning', at: serverTimestamp(), departmentId: 'cs',
    });
    return batch.commit();
  }

  it('the stage manager of the student\'s stage deletes the student with everything', async () => {
    await assertSucceeds(deleteStudent(as(env, SM3), SM3));
    await env.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      for (const p of ['students/1001', `stats/${STAT}`, 'leaves/leave-1']) {
        if ((await getDoc(doc(db, p))).exists()) throw new Error(`${p} still there`);
      }
    });
  });

  it('an admin deletes a student', async () => {
    await assertSucceeds(deleteStudent(as(env, SUPER), SUPER));
  });

  it('a teacher cannot delete a student, nor their stats', async () => {
    await assertFails(deleteStudent(as(env, T1), T1));
    const db = as(env, T1);
    await assertFails(writeBatch(db).delete(doc(db, 'students', '1001')).commit());
    await assertFails(writeBatch(db).delete(doc(db, 'stats', STAT)).commit());
  });

  it('a stage manager cannot delete a student of another stage', async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), 'students', '5001'), student('5001', '1-evening'));
    });
    const db = as(env, SM3);
    await assertFails(writeBatch(db).delete(doc(db, 'students', '5001')).commit());
  });
});
