import 'package:flutter/material.dart';

import '/backend/backend.dart';

enum DuplicateResolution { viewExisting, createAnyway, cancel }

Future<ContactRecord?> findDuplicateContact({
  String? email,
  String? phoneNumber,
}) async {
  ContactRecord? existing;
  final normalizedEmail = email?.trim();
  final normalizedPhone = phoneNumber?.trim();

  if (normalizedEmail != null && normalizedEmail.isNotEmpty) {
    final matchesByEmail = await queryContactRecordOnce(
      queryBuilder: (q) => q.where('email', isEqualTo: normalizedEmail),
      limit: 1,
    );
    if (matchesByEmail.isNotEmpty) {
      existing = matchesByEmail.first;
    }
  }

  if (existing == null &&
      normalizedPhone != null &&
      normalizedPhone.isNotEmpty) {
    final matchesByPhone = await queryContactRecordOnce(
      queryBuilder: (q) =>
          q.where('phone_number', isEqualTo: normalizedPhone),
      limit: 1,
    );
    if (matchesByPhone.isNotEmpty) {
      existing = matchesByPhone.first;
    }
  }

  return existing;
}

Future<DuplicateResolution> promptDuplicateDialog(BuildContext context) async {
  final result = await showDialog<DuplicateResolution>(
    context: context,
    builder: (alertDialogContext) {
      return AlertDialog(
        title: const Text('Ce contact existe déjà.'),
        content: const Text(
          'Un contact avec le même e-mail ou le même numéro est déjà enregistré.',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(alertDialogContext, DuplicateResolution.viewExisting),
            child: const Text('Voir la fiche'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(
                alertDialogContext, DuplicateResolution.createAnyway),
            child: const Text('Créer quand même'),
          ),
        ],
      );
    },
  );

  return result ?? DuplicateResolution.cancel;
}
