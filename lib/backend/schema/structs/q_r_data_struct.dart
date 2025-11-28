// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class QRDataStruct extends FFFirebaseStruct {
  QRDataStruct({
    String? userId,
    String? nom,
    String? email,
    String? phoneNumber,
    String? bio,
    String? profession,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _userId = userId,
        _nom = nom,
        _email = email,
        _phoneNumber = phoneNumber,
        _bio = bio,
        _profession = profession,
        super(firestoreUtilData);

  // "user_id" field.
  String? _userId;
  String get userId => _userId ?? '';
  set userId(String? val) => _userId = val;

  bool hasUserId() => _userId != null;

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  set nom(String? val) => _nom = val;

  bool hasNom() => _nom != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  set phoneNumber(String? val) => _phoneNumber = val;

  bool hasPhoneNumber() => _phoneNumber != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  set bio(String? val) => _bio = val;

  bool hasBio() => _bio != null;

  // "profession" field.
  String? _profession;
  String get profession => _profession ?? '';
  set profession(String? val) => _profession = val;

  bool hasProfession() => _profession != null;

  static QRDataStruct fromMap(Map<String, dynamic> data) => QRDataStruct(
        userId: data['user_id'] as String?,
        nom: data['nom'] as String?,
        email: data['email'] as String?,
        phoneNumber: data['phone_number'] as String?,
        bio: data['bio'] as String?,
        profession: data['profession'] as String?,
      );

  static QRDataStruct? maybeFromMap(dynamic data) =>
      data is Map ? QRDataStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'user_id': _userId,
        'nom': _nom,
        'email': _email,
        'phone_number': _phoneNumber,
        'bio': _bio,
        'profession': _profession,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'user_id': serializeParam(
          _userId,
          ParamType.String,
        ),
        'nom': serializeParam(
          _nom,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'phone_number': serializeParam(
          _phoneNumber,
          ParamType.String,
        ),
        'bio': serializeParam(
          _bio,
          ParamType.String,
        ),
        'profession': serializeParam(
          _profession,
          ParamType.String,
        ),
      }.withoutNulls;

  static QRDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      QRDataStruct(
        userId: deserializeParam(
          data['user_id'],
          ParamType.String,
          false,
        ),
        nom: deserializeParam(
          data['nom'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        phoneNumber: deserializeParam(
          data['phone_number'],
          ParamType.String,
          false,
        ),
        bio: deserializeParam(
          data['bio'],
          ParamType.String,
          false,
        ),
        profession: deserializeParam(
          data['profession'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'QRDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is QRDataStruct &&
        userId == other.userId &&
        nom == other.nom &&
        email == other.email &&
        phoneNumber == other.phoneNumber &&
        bio == other.bio &&
        profession == other.profession;
  }

  @override
  int get hashCode =>
      const ListEquality().hash(
          [userId, nom, email, phoneNumber, bio, profession]);
}

QRDataStruct createQRDataStruct({
  String? userId,
  String? nom,
  String? email,
  String? phoneNumber,
  String? bio,
  String? profession,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    QRDataStruct(
      userId: userId,
      nom: nom,
      email: email,
      phoneNumber: phoneNumber,
      bio: bio,
      profession: profession,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

QRDataStruct? updateQRDataStruct(
  QRDataStruct? qRData, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    qRData
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addQRDataStructData(
  Map<String, dynamic> firestoreData,
  QRDataStruct? qRData,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (qRData == null) {
    return;
  }
  if (qRData.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && qRData.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final qRDataData = getQRDataFirestoreData(qRData, forFieldValue);
  final nestedData = qRDataData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = qRData.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getQRDataFirestoreData(
  QRDataStruct? qRData, [
  bool forFieldValue = false,
]) {
  if (qRData == null) {
    return {};
  }
  final firestoreData = mapToFirestore(qRData.toMap());

  // Add any Firestore field values
  qRData.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getQRDataListFirestoreData(
  List<QRDataStruct>? qRDatas,
) =>
    qRDatas?.map((e) => getQRDataFirestoreData(e, true)).toList() ?? [];
