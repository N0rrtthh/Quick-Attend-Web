import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SchedsRecord extends FirestoreRecord {
  SchedsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "subjname" field.
  String? _subjname;
  String get subjname => _subjname ?? '';
  bool hasSubjname() => _subjname != null;

  // "course" field.
  String? _course;
  String get course => _course ?? '';
  bool hasCourse() => _course != null;

  // "section" field.
  String? _section;
  String get section => _section ?? '';
  bool hasSection() => _section != null;

  // "year" field.
  String? _year;
  String get year => _year ?? '';
  bool hasYear() => _year != null;

  // "start_time" field.
  String? _startTime;
  String get startTime => _startTime ?? '';
  bool hasStartTime() => _startTime != null;

  // "profid" field.
  String? _profid;
  String get profid => _profid ?? '';
  bool hasProfid() => _profid != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "schedID" field.
  String? _schedID;
  String get schedID => _schedID ?? '';
  bool hasSchedID() => _schedID != null;

  // "SchedQR" field.
  String? _schedQR;
  String get schedQR => _schedQR ?? '';
  bool hasSchedQR() => _schedQR != null;

  // "endtime" field.
  DateTime? _endtime;
  DateTime? get endtime => _endtime;
  bool hasEndtime() => _endtime != null;

  // "end_date" field.
  DateTime? _endDate;
  DateTime? get endDate => _endDate;
  bool hasEndDate() => _endDate != null;

  // "startdate" field.
  DateTime? _startdate;
  DateTime? get startdate => _startdate;
  bool hasStartdate() => _startdate != null;

  void _initializeFields() {
    _subjname = snapshotData['subjname'] as String?;
    _course = snapshotData['course'] as String?;
    _section = snapshotData['section'] as String?;
    _year = snapshotData['year'] as String?;
    _startTime = snapshotData['start_time'] as String?;
    _profid = snapshotData['profid'] as String?;
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _schedID = snapshotData['schedID'] as String?;
    _schedQR = snapshotData['SchedQR'] as String?;
    _endtime = snapshotData['endtime'] as DateTime?;
    _endDate = snapshotData['end_date'] as DateTime?;
    _startdate = snapshotData['startdate'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('scheds');

  static Stream<SchedsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SchedsRecord.fromSnapshot(s));

  static Future<SchedsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SchedsRecord.fromSnapshot(s));

  static SchedsRecord fromSnapshot(DocumentSnapshot snapshot) => SchedsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SchedsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SchedsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SchedsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SchedsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSchedsRecordData({
  String? subjname,
  String? course,
  String? section,
  String? year,
  String? startTime,
  String? profid,
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? schedID,
  String? schedQR,
  DateTime? endtime,
  DateTime? endDate,
  DateTime? startdate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'subjname': subjname,
      'course': course,
      'section': section,
      'year': year,
      'start_time': startTime,
      'profid': profid,
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'schedID': schedID,
      'SchedQR': schedQR,
      'endtime': endtime,
      'end_date': endDate,
      'startdate': startdate,
    }.withoutNulls,
  );

  return firestoreData;
}

class SchedsRecordDocumentEquality implements Equality<SchedsRecord> {
  const SchedsRecordDocumentEquality();

  @override
  bool equals(SchedsRecord? e1, SchedsRecord? e2) {
    return e1?.subjname == e2?.subjname &&
        e1?.course == e2?.course &&
        e1?.section == e2?.section &&
        e1?.year == e2?.year &&
        e1?.startTime == e2?.startTime &&
        e1?.profid == e2?.profid &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.schedID == e2?.schedID &&
        e1?.schedQR == e2?.schedQR &&
        e1?.endtime == e2?.endtime &&
        e1?.endDate == e2?.endDate &&
        e1?.startdate == e2?.startdate;
  }

  @override
  int hash(SchedsRecord? e) => const ListEquality().hash([
        e?.subjname,
        e?.course,
        e?.section,
        e?.year,
        e?.startTime,
        e?.profid,
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.schedID,
        e?.schedQR,
        e?.endtime,
        e?.endDate,
        e?.startdate
      ]);

  @override
  bool isValidKey(Object? o) => o is SchedsRecord;
}
