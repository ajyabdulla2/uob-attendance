import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/database/app_database.dart';
import '../../../core/firebase/collections.dart';
import '../../../core/firebase/firestore_converters.dart';
import '../../audit/domain/audit_entry.dart';
import '../domain/attendance_session.dart';

/// Why a teacher may not delete a lecture now.
enum LectureDeleteRefusal { locked }

final class LectureDeleteRefused implements Exception {
  const LectureDeleteRefused(this.reason);
  final LectureDeleteRefusal reason;
  @override
  String toString() => 'LectureDeleteRefused($reason)';
}

/// A teacher deletes a lecture they recorded by mistake (طلب القسم: a wrong
/// day or a lecture that did not take place), while it is still open —
/// after the lock it is the stage's or the department's to change.
///
/// Online only: the server copy goes first, so a lecture that other phones
/// or the department already see is never left behind. In two steps, because
/// the rules check the open session when the stats change:
///   1. each student's `stats` without this lecture (whole document, as
///      `DataFixRepository.planLectureDeletion` does), the records, and a
///      `session.delete` audit entry;
///   2. the session itself.
/// Re-running after a cut finishes the job. Then the phone drops its queued
/// saves and its copy; other phones drop theirs when the class next opens
/// (`TeacherDataSync.pullClassSessions`).
class LectureDeleter {
  LectureDeleter(this._db, this._fs, {DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final FirebaseFirestore _fs;
  final DateTime Function() _clock;

  static const _server = GetOptions(source: Source.server);

  /// Returns the number of records removed from the server.
  Future<int> delete(AttendanceSession s, {required String actor}) async {
    if (s.locked || !_clock().toUtc().isBefore(s.lockAt.toUtc())) {
      throw const LectureDeleteRefused(LectureDeleteRefusal.locked);
    }
    final ref = _fs.collection(Col.sessions).doc(s.id);
    var removed = 0;
    final onServer = await ref.get(_server);
    if (onServer.exists) {
      final data = onServer.data()!;
      final stats = await _fs
          .collection(Col.stats)
          .where('stageId', isEqualTo: s.stageId)
          .where('courseId', isEqualTo: s.courseId)
          .get(_server);
      final records = await ref.collection(Col.records).get(_server);
      removed = records.docs.length;

      final batch = _fs.batch();
      for (final d in stats.docs) {
        final bySession = Fs.map(d.data()['bySession']);
        if (!bySession.containsKey(s.id)) continue;
        batch.set(d.reference, {
          ...d.data(),
          'bySession': {for (final e in bySession.entries) if (e.key != s.id) e.key: e.value},
          // The rules let a teacher change only the entry of the session
          // named here, while it is open.
          'lastSessionId': s.id,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
      for (final r in records.docs) {
        batch.delete(r.reference);
      }
      batch.set(_fs.collection(Col.auditLog).doc(), {
        ...AuditEntry(
          actor: actor,
          action: 'session.delete',
          targetPath: '${Col.sessions}/${s.id}',
          stageId: s.stageId,
          before: {
            'courseId': s.courseId,
            'type': s.type.name,
            'target': s.target,
            'dateKey': s.dateKey,
            'lectureNo': s.lectureNo,
            'openedBy': data['openedBy'],
            'counts': data['counts'],
            'records': removed,
          },
        ).toMap(),
        'at': FieldValue.serverTimestamp(),
      });
      await batch.commit();
      await ref.delete();
    }
    await _db.transaction(() async {
      await _db.deleteWritesOfSession(s.id);
      await _db.deleteLocalSession(s.id);
    });
    return removed;
  }
}
