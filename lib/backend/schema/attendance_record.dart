import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AttendanceRecord extends FirestoreRecord {
  AttendanceRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "student_number" field.
  String? _studentNumber;
  String get studentNumber => _studentNumber ?? '';
  bool hasStudentNumber() => _studentNumber != null;

  // "schedID" field.
  String? _schedID;
  String get schedID => _schedID ?? '';
  bool hasSchedID() => _schedID != null;

  // "scanDateTime" field.
  String? _scanDateTime;
  String get scanDateTime => _scanDateTime ?? '';
  bool hasScanDateTime() => _scanDateTime != null;

  // "subjname" field.
  String? _subjname;
  String get subjname => _subjname ?? '';
  bool hasSubjname() => _subjname != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  void _initializeFields() {
    _userId = snapshotData['userId'] as String?;
    _studentNumber = snapshotData['student_number'] as String?;
    _schedID = snapshotData['schedID'] as String?;
    _scanDateTime = snapshotData['scanDateTime'] as String?;
    _subjname = snapshotData['subjname'] as String?;
    _displayName = snapshotData['display_name'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('attendance');

  static Stream<AttendanceRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AttendanceRecord.fromSnapshot(s));

  static Future<AttendanceRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AttendanceRecord.fromSnapshot(s));

  static AttendanceRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AttendanceRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AttendanceRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AttendanceRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AttendanceRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AttendanceRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAttendanceRecordData({
  String? userId,
  String? studentNumber,
  String? schedID,
  String? scanDateTime,
  String? subjname,
  String? displayName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userId': userId,
      'student_number': studentNumber,
      'schedID': schedID,
      'scanDateTime': scanDateTime,
      'subjname': subjname,
      'display_name': displayName,
    }.withoutNulls,
  );

  return firestoreData;
}

class AttendanceRecordDocumentEquality implements Equality<AttendanceRecord> {
  const AttendanceRecordDocumentEquality();

  @override
  bool equals(AttendanceRecord? e1, AttendanceRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.studentNumber == e2?.studentNumber &&
        e1?.schedID == e2?.schedID &&
        e1?.scanDateTime == e2?.scanDateTime &&
        e1?.subjname == e2?.subjname &&
        e1?.displayName == e2?.displayName;
  }

  @override
  int hash(AttendanceRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.studentNumber,
        e?.schedID,
        e?.scanDateTime,
        e?.subjname,
        e?.displayName
      ]);

  @override
  bool isValidKey(Object? o) => o is AttendanceRecord;
}
