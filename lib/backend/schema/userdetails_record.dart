import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserdetailsRecord extends FirestoreRecord {
  UserdetailsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nomcomplet" field.
  String? _nomcomplet;
  String get nomcomplet => _nomcomplet ?? '';
  bool hasNomcomplet() => _nomcomplet != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "numtel" field.
  int? _numtel;
  int get numtel => _numtel ?? 0;
  bool hasNumtel() => _numtel != null;

  // "profession" field.
  String? _profession;
  String get profession => _profession ?? '';
  bool hasProfession() => _profession != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "imgurl" field.
  String? _imgurl;
  String get imgurl => _imgurl ?? '';
  bool hasImgurl() => _imgurl != null;

  // "mdp" field.
  String? _mdp;
  String get mdp => _mdp ?? '';
  bool hasMdp() => _mdp != null;

  void _initializeFields() {
    _nomcomplet = snapshotData['nomcomplet'] as String?;
    _email = snapshotData['email'] as String?;
    _numtel = castToType<int>(snapshotData['numtel']);
    _profession = snapshotData['profession'] as String?;
    _bio = snapshotData['bio'] as String?;
    _location = snapshotData['location'] as String?;
    _imgurl = snapshotData['imgurl'] as String?;
    _mdp = snapshotData['mdp'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('userdetails');

  static Stream<UserdetailsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserdetailsRecord.fromSnapshot(s));

  static Future<UserdetailsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserdetailsRecord.fromSnapshot(s));

  static UserdetailsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserdetailsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserdetailsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserdetailsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserdetailsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserdetailsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserdetailsRecordData({
  String? nomcomplet,
  String? email,
  int? numtel,
  String? profession,
  String? bio,
  String? location,
  String? imgurl,
  String? mdp,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nomcomplet': nomcomplet,
      'email': email,
      'numtel': numtel,
      'profession': profession,
      'bio': bio,
      'location': location,
      'imgurl': imgurl,
      'mdp': mdp,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserdetailsRecordDocumentEquality implements Equality<UserdetailsRecord> {
  const UserdetailsRecordDocumentEquality();

  @override
  bool equals(UserdetailsRecord? e1, UserdetailsRecord? e2) {
    return e1?.nomcomplet == e2?.nomcomplet &&
        e1?.email == e2?.email &&
        e1?.numtel == e2?.numtel &&
        e1?.profession == e2?.profession &&
        e1?.bio == e2?.bio &&
        e1?.location == e2?.location &&
        e1?.imgurl == e2?.imgurl &&
        e1?.mdp == e2?.mdp;
  }

  @override
  int hash(UserdetailsRecord? e) => const ListEquality().hash([
        e?.nomcomplet,
        e?.email,
        e?.numtel,
        e?.profession,
        e?.bio,
        e?.location,
        e?.imgurl,
        e?.mdp
      ]);

  @override
  bool isValidKey(Object? o) => o is UserdetailsRecord;
}
