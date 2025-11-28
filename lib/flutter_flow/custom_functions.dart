import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

String? generateQRData(
  String? phoneNumber,
  String? nom,
  String? email,
  String? bio,
  String? profession,
  String? userId,
) {
  final Map<String, dynamic> data = {
    "phone_number": phoneNumber ?? "",
    "nom": nom ?? "",
    "email": email ?? "",
    "bio": bio ?? "",
    "profession": profession ?? "",
    "user_id": userId ?? ""
  };
  return jsonEncode(data);
}

QRDataStruct? parseQRData(String? scannedData) {
  if (scannedData == null || scannedData.trim().isEmpty) {
    return null;
  }

  try {
    final Map<String, dynamic> decoded = jsonDecode(scannedData);

    // Make sure the decoded data has the expected keys
    return QRDataStruct(
      phoneNumber: decoded['phone_number']?.toString() ?? '',
      nom: decoded['nom']?.toString() ?? '',
      email: decoded['email']?.toString() ?? '',
      bio: decoded['bio']?.toString() ?? '',
      profession: decoded['profession']?.toString() ?? '',
    );
  } catch (e) {
    debugPrint('QR parse error: $e');
    return null;
  }
}

bool hasUploadedMedia(String? mediaPath) {
  return mediaPath != null && mediaPath.isNotEmpty;
}
