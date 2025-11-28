import 'dart:convert';



import '/backend/backend.dart';

import '/backend/reminder_service.dart';

import '/flutter_flow/flutter_flow_icon_button.dart';

import '/flutter_flow/flutter_flow_theme.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/flutter_flow/flutter_flow_widgets.dart';

import '/index.dart';
import 'package:characters/characters.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:qr_flutter/qr_flutter.dart';

import 'contact_model.dart';

export 'contact_model.dart';



class ContactWidget extends StatefulWidget {

  const ContactWidget({

    super.key,

    required this.contactrecieve,

  });



  final DocumentReference? contactrecieve;



  static String routeName = 'contact';

  static String routePath = '/contact';



  @override

  State<ContactWidget> createState() => _ContactWidgetState();

}



class _ContactWidgetState extends State<ContactWidget> {

  late ContactModel _model;



  final scaffoldKey = GlobalKey<ScaffoldState>();

  bool _showQr = false;



  String _buildQrPayload(ContactRecord contact) {

    final payload = <String, dynamic>{

      'nom': contact.displayName,

      'email': contact.email,

      'phone_number': contact.phoneNumber,

      'bio': contact.bio,

      'profession': contact.profession,

      'user_id': contact.uid?.id ?? contact.reference.id,

    }..removeWhere(

        (key, value) =>

            value == null ||

            (value is String && value.isEmpty) ||

            (value is List && value.isEmpty),

      );



    return jsonEncode(payload);

  }



  int _reminderId(ContactRecord contact) =>

      contact.reference.id.hashCode & 0x7fffffff;



  Future<void> _scheduleReminder(

      ContactRecord contact, DateTime reminderDate) async {

    await ReminderService.scheduleReminder(

      id: _reminderId(contact),

      title: 'Rappel contact ${contact.displayName}',

      body:

          'Recontacter ${contact.displayName} - ${contact.phoneNumber.isNotEmpty ? contact.phoneNumber : contact.email}',

      scheduledDate: reminderDate,

    );



    await contact.reference.update({

      'reminderDate': reminderDate,

    });



    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(

          'Rappel programme pour ${dateTimeFormat('d/M H:mm', reminderDate)}',

        ),

      ),

    );

  }



  Future<void> _scheduleQuickReminder(

    ContactRecord contact, {

    required Duration offset,

  }) async {

    final now = DateTime.now();

    final base = DateTime(now.year, now.month, now.day, 9, 0);

    final reminderDate = base.add(offset);

    await _scheduleReminder(contact, reminderDate);

  }



  Future<void> _toggleFavorite(ContactRecord contact) async {

    await contact.reference.update({'isFavorite': !contact.isFavorite});

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(contact.isFavorite

            ? 'Retire des favoris'

            : 'Ajoute aux favoris'),

      ),

    );

  }



  Widget _buildAvatar(ContactRecord contact) {

    final initials = contact.displayName.isNotEmpty

        ? contact.displayName.trim().characters.first

        : '?';

    final hasPhoto = contact.photoUrl.isNotEmpty;



    return CircleAvatar(

      radius: 48,

      backgroundColor: FlutterFlowTheme.of(context).alternate,

      backgroundImage: hasPhoto ? NetworkImage(contact.photoUrl) : null,

      child: hasPhoto

          ? null

          : Text(

              initials,

              style: FlutterFlowTheme.of(context).headlineSmall.override(

                    font: GoogleFonts.outfit(

                      fontWeight:

                          FlutterFlowTheme.of(context).headlineSmall.fontWeight,

                      fontStyle:

                          FlutterFlowTheme.of(context).headlineSmall.fontStyle,

                    ),

                    color: FlutterFlowTheme.of(context).primary,

                    letterSpacing: 0.0,

                    fontWeight:

                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,

                    fontStyle:

                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,

                  ),

            ),

    );

  }



  Future<void> _launchCall(ContactRecord contact) async {

    if (contact.phoneNumber.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(content: Text('Aucun numero disponible')),

      );

      return;

    }

    await launchURL('tel:${contact.phoneNumber}');

  }



  Future<void> _launchEmail(ContactRecord contact) async {

    if (contact.email.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(content: Text('Aucun email disponible')),

      );

      return;

    }

    await launchURL('mailto:${contact.email}?subject=Contact%20Netwise');

  }



  Future<void> _pickAndScheduleReminder(ContactRecord contact) async {

    final now = DateTime.now();

    final initialDate = contact.reminderDate ?? now.add(const Duration(hours: 1));



    final selectedDate = await showDatePicker(

      context: context,

      initialDate: initialDate,

      firstDate: now,

      lastDate: now.add(const Duration(days: 365)),

    );

    if (selectedDate == null) return;



    final selectedTime = await showTimePicker(

      context: context,

      initialTime: TimeOfDay.fromDateTime(initialDate),

    );

    if (selectedTime == null) return;



    final reminderDate = DateTime(

      selectedDate.year,

      selectedDate.month,

      selectedDate.day,

      selectedTime.hour,

      selectedTime.minute,

    );



    await _scheduleReminder(contact, reminderDate);

  }



  Future<void> _cancelReminder(ContactRecord contact) async {

    await ReminderService.cancelReminder(_reminderId(contact));

    await contact.reference.update({

      'reminderDate': FieldValue.delete(),

    });



    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(

        content: Text('Rappel annule'),

      ),

    );

  }



  Future<void> _openNoteEditor(ContactRecord contact) async {

    final result = await context.pushNamed(

      AddNotePage.routeName,

      queryParameters: {

        'contactRef':

            serializeParam(contact.reference, ParamType.DocumentReference),

        'initialNote': serializeParam(contact.note, ParamType.String),

      }.withoutNulls,

    );



    if (!mounted) return;

    if (result != null) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content: Text('Note mise a jour'),

        ),

      );

    }

  }



  @override

  void initState() {

    super.initState();

    _model = createModel(context, () => ContactModel());



    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));

  }



  @override

  void dispose() {

    _model.dispose();



    super.dispose();

  }



  @override

  Widget build(BuildContext context) {

    return StreamBuilder<ContactRecord>(

      stream: ContactRecord.getDocument(widget.contactrecieve!),

      builder: (context, snapshot) {

        // Customize what your widget looks like when it's loading.

        if (!snapshot.hasData) {

          return Scaffold(

            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,

            body: Center(

              child: SizedBox(

                width: 50.0,

                height: 50.0,

                child: CircularProgressIndicator(

                  valueColor: AlwaysStoppedAnimation<Color>(

                    FlutterFlowTheme.of(context).primary,

                  ),

                ),

              ),

            ),

          );

        }



        final contactContactRecord = snapshot.data!;



        Widget infoRow(String label, String value, IconData icon) {

          return Padding(

            padding: const EdgeInsets.symmetric(vertical: 8.0),

            child: Row(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Container(

                  decoration: BoxDecoration(

                    color: FlutterFlowTheme.of(context).primary.withOpacity(0.08),

                    shape: BoxShape.circle,

                  ),

                  padding: const EdgeInsets.all(8.0),

                  child: Icon(

                    icon,

                    color: FlutterFlowTheme.of(context).primary,

                    size: 18.0,

                  ),

                ),

                const SizedBox(width: 12.0),

                Expanded(

                  child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(

                        label,

                        style: FlutterFlowTheme.of(context).labelSmall.override(

                              font: GoogleFonts.readexPro(

                                fontWeight:

                                    FlutterFlowTheme.of(context).labelSmall.fontWeight,

                                fontStyle:

                                    FlutterFlowTheme.of(context).labelSmall.fontStyle,

                              ),

                              letterSpacing: 0.0,

                              color: FlutterFlowTheme.of(context).secondaryText,

                              fontWeight: FlutterFlowTheme.of(context)

                                  .labelSmall

                                  .fontWeight,

                              fontStyle: FlutterFlowTheme.of(context)

                                  .labelSmall

                                  .fontStyle,

                            ),

                      ),

                      const SizedBox(height: 4.0),

                      Text(

                        value,

                        style: FlutterFlowTheme.of(context).bodyLarge.override(

                              font: GoogleFonts.readexPro(

                                fontWeight:

                                    FlutterFlowTheme.of(context).bodyLarge.fontWeight,

                                fontStyle:

                                    FlutterFlowTheme.of(context).bodyLarge.fontStyle,

                              ),

                              letterSpacing: 0.0,

                              fontWeight:

                                  FlutterFlowTheme.of(context).bodyLarge.fontWeight,

                              fontStyle:

                                  FlutterFlowTheme.of(context).bodyLarge.fontStyle,

                            ),

                      ),

                    ],

                  ),

                ),

              ],

            ),

          );

        }



        final subtitle = contactContactRecord.profession.isNotEmpty

            ? contactContactRecord.profession

            : contactContactRecord.bio;

        final hasPhone = contactContactRecord.phoneNumber.isNotEmpty;

        final hasEmail = contactContactRecord.email.isNotEmpty;



        return Scaffold(

          key: scaffoldKey,

          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,

          appBar: AppBar(

            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,

            automaticallyImplyLeading: false,

            leading: FlutterFlowIconButton(

              borderColor: Colors.transparent,

              borderRadius: 30.0,

              buttonSize: 46.0,

              icon: Icon(

                Icons.arrow_back_rounded,

                color: FlutterFlowTheme.of(context).secondaryText,

                size: 25.0,

              ),

              onPressed: () async {

                context.pop();

              },

            ),

            title: Text(

              contactContactRecord.userName,

              style: FlutterFlowTheme.of(context).bodyMedium.override(

                    font: GoogleFonts.readexPro(

                      fontWeight:

                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,

                      fontStyle:

                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,

                    ),

                    letterSpacing: 0.0,

                    fontWeight:

                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,

                    fontStyle:

                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,

                  ),

            ),

            actions: [

              IconButton(

                icon: Icon(

                  contactContactRecord.isFavorite

                      ? Icons.star_rounded

                      : Icons.star_border_rounded,

                  color: contactContactRecord.isFavorite

                      ? FlutterFlowTheme.of(context).warning

                      : FlutterFlowTheme.of(context).secondaryText,

                ),

                onPressed: () async {

                  await _toggleFavorite(contactContactRecord);

                },

              ),

              const SizedBox(width: 8.0),

            ],

            centerTitle: false,

            elevation: 0.0,

          ),

          body: SafeArea(

            top: true,

            child: Align(

              alignment: AlignmentDirectional(0.0, -1.0),

              child: Padding(

                padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),

                child: SingleChildScrollView(

                  child: Column(

                    mainAxisSize: MainAxisSize.max,

                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      Container(

                        width: double.infinity,

                        decoration: BoxDecoration(

                          color: FlutterFlowTheme.of(context).primaryBackground,

                          borderRadius: BorderRadius.circular(20.0),

                          boxShadow: [

                            BoxShadow(

                              blurRadius: 18.0,

                              color: Colors.black.withOpacity(0.06),

                              offset: Offset(0.0, 10.0),

                            )

                          ],

                        ),

                        child: Padding(

                          padding: EdgeInsets.all(18.0),

                          child: Column(

                            mainAxisSize: MainAxisSize.max,

                            children: [

                              Row(

                                crossAxisAlignment: CrossAxisAlignment.center,

                                children: [

                                  _buildAvatar(contactContactRecord),

                                  SizedBox(width: 14.0),

                                  Expanded(

                                    child: Column(

                                      crossAxisAlignment:

                                          CrossAxisAlignment.start,

                                      children: [

                                        Text(

                                          contactContactRecord.displayName,

                                          style: FlutterFlowTheme.of(context)

                                              .headlineMedium

                                              .override(

                                                font: GoogleFonts.outfit(

                                                  fontWeight: FontWeight.w700,

                                                  fontStyle:

                                                      FlutterFlowTheme.of(

                                                              context)

                                                          .headlineMedium

                                                          .fontStyle,

                                                ),

                                                letterSpacing: 0.0,

                                                fontWeight: FontWeight.w700,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .headlineMedium

                                                        .fontStyle,

                                              ),

                                        ),

                                        if (subtitle.isNotEmpty)

                                          Padding(

                                            padding: EdgeInsets.only(top: 2.0),

                                            child: Text(

                                              subtitle,

                                              style: FlutterFlowTheme.of(

                                                      context)

                                                  .bodyMedium

                                                  .override(

                                                    font: GoogleFonts.readexPro(

                                                      fontWeight:

                                                          FlutterFlowTheme.of(

                                                                  context)

                                                              .bodyMedium

                                                              .fontWeight,

                                                      fontStyle:

                                                          FlutterFlowTheme.of(

                                                                  context)

                                                              .bodyMedium

                                                              .fontStyle,

                                                    ),

                                                    color:

                                                        FlutterFlowTheme.of(

                                                                context)

                                                            .secondaryText,

                                                    letterSpacing: 0.0,

                                                    fontWeight:

                                                        FlutterFlowTheme.of(

                                                                context)

                                                            .bodyMedium

                                                            .fontWeight,

                                                    fontStyle:

                                                        FlutterFlowTheme.of(

                                                                context)

                                                            .bodyMedium

                                                            .fontStyle,

                                                  ),

                                            ),

                                          ),

                                        if (contactContactRecord

                                            .hasReminderDate())

                                          Padding(

                                            padding:

                                                EdgeInsets.only(top: 6.0),

                                            child: Row(

                                              children: [

                                                Icon(

                                                  Icons

                                                      .notifications_active_rounded,

                                                  color:

                                                      FlutterFlowTheme.of(

                                                              context)

                                                          .primary,

                                                  size: 18.0,

                                                ),

                                                SizedBox(width: 6.0),

                                                Text(

                                                  dateTimeFormat(

                                                      'd/M H:mm',

                                                      contactContactRecord

                                                          .reminderDate),

                                                  style:

                                                      FlutterFlowTheme.of(

                                                              context)

                                                          .labelMedium

                                                          .override(

                                                            font: GoogleFonts

                                                                .readexPro(

                                                              fontWeight:

                                                                  FlutterFlowTheme.of(

                                                                          context)

                                                                      .labelMedium

                                                                      .fontWeight,

                                                              fontStyle:

                                                                  FlutterFlowTheme.of(

                                                                          context)

                                                                      .labelMedium

                                                                      .fontStyle,

                                                            ),

                                                            letterSpacing: 0.0,

                                                            fontWeight:

                                                                FlutterFlowTheme.of(

                                                                        context)

                                                                    .labelMedium

                                                                    .fontWeight,

                                                            fontStyle:

                                                                FlutterFlowTheme.of(

                                                                        context)

                                                                    .labelMedium

                                                                    .fontStyle,

                                                          ),

                                                ),

                                              ],

                                            ),

                                          ),

                                      ],

                                    ),

                                  ),

                                ],

                              ),

                              SizedBox(height: 16.0),

                              infoRow(

                                'TÃƒÂ©lÃƒÂ©phone',

                                hasPhone

                                    ? contactContactRecord.phoneNumber

                                    : 'Non renseignÃƒÂ©',

                                Icons.phone_rounded,

                              ),

                              infoRow(

                                'E-mail',

                                hasEmail

                                    ? contactContactRecord.email

                                    : 'Non renseignÃƒÂ©',

                                Icons.mail_rounded,

                              ),

                              infoRow(

                                'Bio',

                                contactContactRecord.bio.isNotEmpty

                                    ? contactContactRecord.bio

                                    : 'Aucune bio renseignÃƒÂ©e',

                                Icons.notes_rounded,

                              ),

                              SizedBox(height: 12.0),

                              Wrap(

                                spacing: 12.0,

                                runSpacing: 12.0,

                                alignment: WrapAlignment.center,

                                children: [

                                  FFButtonWidget(

                                    onPressed: hasPhone

                                        ? () async {

                                            await _launchCall(

                                                contactContactRecord);

                                          }

                                        : null,

                                    text: 'Appeler',

                                    icon: Icon(

                                      Icons.call_rounded,

                                      size: 18.0,

                                    ),

                                    options: FFButtonOptions(

                                      width: 150.0,

                                      height: 44.0,

                                      padding: EdgeInsetsDirectional.fromSTEB(

                                          12.0, 0.0, 12.0, 0.0),

                                      iconPadding:

                                          EdgeInsetsDirectional.fromSTEB(

                                              0.0, 0.0, 0.0, 0.0),

                                      color: FlutterFlowTheme.of(context)

                                          .primary,

                                      textStyle: FlutterFlowTheme.of(context)

                                          .titleSmall

                                          .override(

                                            font: GoogleFonts.readexPro(

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                            ),

                                            color: Colors.white,

                                            letterSpacing: 0.0,

                                            fontWeight:

                                                FlutterFlowTheme.of(context)

                                                    .titleSmall

                                                    .fontWeight,

                                            fontStyle:

                                                FlutterFlowTheme.of(context)

                                                    .titleSmall

                                                    .fontStyle,

                                          ),

                                      elevation: 2.0,

                                      borderSide: BorderSide(

                                        color: Colors.transparent,

                                        width: 1.0,

                                      ),

                                      borderRadius: BorderRadius.circular(12.0),

                                    ),

                                  ),

                                  FFButtonWidget(

                                    onPressed: hasEmail

                                        ? () async {

                                            await _launchEmail(

                                                contactContactRecord);

                                          }

                                        : null,

                                    text: 'Envoyer un e-mail',

                                    icon: Icon(

                                      Icons.email_outlined,

                                      size: 18.0,

                                    ),

                                    options: FFButtonOptions(

                                      width: 190.0,

                                      height: 44.0,

                                      padding: EdgeInsetsDirectional.fromSTEB(

                                          12.0, 0.0, 12.0, 0.0),

                                      iconPadding:

                                          EdgeInsetsDirectional.fromSTEB(

                                              0.0, 0.0, 0.0, 0.0),

                                      color: FlutterFlowTheme.of(context)

                                          .secondaryBackground,

                                      textStyle: FlutterFlowTheme.of(context)

                                          .titleSmall

                                          .override(

                                            font: GoogleFonts.readexPro(

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                            ),

                                            letterSpacing: 0.0,

                                            fontWeight:

                                                FlutterFlowTheme.of(context)

                                                    .titleSmall

                                                    .fontWeight,

                                            fontStyle:

                                                FlutterFlowTheme.of(context)

                                                    .titleSmall

                                                    .fontStyle,

                                          ),

                                      elevation: 0.0,

                                      borderSide: BorderSide(

                                        color: FlutterFlowTheme.of(context)

                                            .alternate,

                                        width: 1.0,

                                      ),

                                      borderRadius: BorderRadius.circular(12.0),

                                    ),

                                  ),

                                ],

                              ),

                            ],

                          ),

                        ),

                      ),

                      Padding(

                        padding: EdgeInsetsDirectional.fromSTEB(

                            16.0, 0.0, 16.0, 12.0),

                        child: FFButtonWidget(

                          onPressed: () async {

                            setState(() => _showQr = !_showQr);

                          },

                          text: _showQr

                              ? 'Masquer le QR code'

                              : 'Generer / Afficher le QR code',

                          options: FFButtonOptions(

                            width: double.infinity,

                            height: 44.0,

                            padding: EdgeInsetsDirectional.fromSTEB(

                                16.0, 0.0, 16.0, 0.0),

                            iconPadding: EdgeInsetsDirectional.fromSTEB(

                                0.0, 0.0, 0.0, 0.0),

                            color: FlutterFlowTheme.of(context).primary,

                            textStyle:

                                FlutterFlowTheme.of(context).titleSmall.override(

                                      font: GoogleFonts.readexPro(

                                        fontWeight: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .fontWeight,

                                        fontStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .fontStyle,

                                      ),

                                      letterSpacing: 0.0,

                                      fontWeight: FlutterFlowTheme.of(context)

                                          .titleSmall

                                          .fontWeight,

                                      fontStyle: FlutterFlowTheme.of(context)

                                          .titleSmall

                                          .fontStyle,

                                      color: Colors.white,

                                    ),

                            elevation: 2.0,

                            borderSide: BorderSide(

                              color: Colors.transparent,

                              width: 1.0,

                            ),

                            borderRadius: BorderRadius.circular(10.0),

                          ),

                        ),

                      ),

                      if (_showQr)

                        Padding(

                          padding: EdgeInsetsDirectional.fromSTEB(

                              16.0, 0.0, 16.0, 12.0),

                          child: Container(

                            width: double.infinity,

                            decoration: BoxDecoration(

                              color: FlutterFlowTheme.of(context)

                                  .secondaryBackground,

                              borderRadius: BorderRadius.circular(16.0),

                              border: Border.all(

                                color: FlutterFlowTheme.of(context).alternate,

                                width: 1.0,

                              ),

                            ),

                            child: Column(

                              mainAxisSize: MainAxisSize.max,

                              children: [

                                Padding(

                                  padding: EdgeInsetsDirectional.fromSTEB(

                                      12.0, 12.0, 12.0, 4.0),

                                  child: Row(

                                    mainAxisAlignment:

                                        MainAxisAlignment.spaceBetween,

                                    children: [

                                      Text(

                                        'QR dynamique',

                                        style: FlutterFlowTheme.of(context)

                                            .titleMedium

                                            .override(

                                              font: GoogleFonts.outfit(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleMedium

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleMedium

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleMedium

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleMedium

                                                      .fontStyle,

                                            ),

                                      ),

                                      Icon(

                                        Icons.qr_code_2,

                                        color: FlutterFlowTheme.of(context)

                                            .primary,

                                        size: 26.0,

                                      ),

                                    ],

                                  ),

                                ),

                                Padding(

                                  padding: EdgeInsetsDirectional.fromSTEB(

                                      0.0, 4.0, 0.0, 12.0),

                                  child: Container(

                                    padding: EdgeInsets.all(12.0),

                                    decoration: BoxDecoration(

                                      color: Colors.white,

                                      borderRadius: BorderRadius.circular(12.0),

                                    ),

                                    child: QrImageView(

                                      data:

                                          _buildQrPayload(contactContactRecord),

                                      version: QrVersions.auto,

                                      size: 200.0,

                                      gapless: true,

                                      backgroundColor: Colors.white,

                                      foregroundColor: Colors.black87,

                                    ),

                                  ),

                                ),

                                Padding(

                                  padding: EdgeInsetsDirectional.fromSTEB(

                                      12.0, 0.0, 12.0, 12.0),

                                  child: Text(

                                    'Scannez pour enregistrer ce contact',

                                    textAlign: TextAlign.center,

                                    style: FlutterFlowTheme.of(context)

                                        .labelSmall

                                        .override(

                                          font: GoogleFonts.readexPro(

                                            fontWeight:

                                                FlutterFlowTheme.of(context)

                                                    .labelSmall

                                                    .fontWeight,

                                            fontStyle:

                                                FlutterFlowTheme.of(context)

                                                    .labelSmall

                                                    .fontStyle,

                                          ),

                                          letterSpacing: 0.0,

                                          fontWeight:

                                              FlutterFlowTheme.of(context)

                                                  .labelSmall

                                                  .fontWeight,

                                          fontStyle: FlutterFlowTheme.of(context)

                                              .labelSmall

                                              .fontStyle,

                                        ),

                                  ),

                                ),

                              ],

                            ),

                          ),

                        ),

                      Padding(

                        padding: EdgeInsetsDirectional.fromSTEB(

                            16.0, 0.0, 16.0, 12.0),

                        child: Container(

                          width: double.infinity,

                          decoration: BoxDecoration(

                            color: FlutterFlowTheme.of(context)

                                .secondaryBackground,

                            borderRadius: BorderRadius.circular(16.0),

                            border: Border.all(

                              color: FlutterFlowTheme.of(context).alternate,

                              width: 1.0,

                            ),

                          ),

                          child: Padding(

                            padding: EdgeInsetsDirectional.fromSTEB(

                                12.0, 12.0, 12.0, 12.0),

                            child: Column(

                              mainAxisSize: MainAxisSize.max,

                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [

                                Row(

                                  mainAxisAlignment:

                                      MainAxisAlignment.spaceBetween,

                                  children: [

                                    Text(

                                      'Note',

                                      style: FlutterFlowTheme.of(context)

                                          .titleMedium

                                          .override(

                                            font: GoogleFonts.outfit(

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleMedium

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleMedium

                                                      .fontStyle,

                                            ),

                                            letterSpacing: 0.0,

                                            fontWeight:

                                                FlutterFlowTheme.of(context)

                                                    .titleMedium

                                                    .fontWeight,

                                            fontStyle:

                                                FlutterFlowTheme.of(context)

                                                    .titleMedium

                                                    .fontStyle,

                                          ),

                                    ),

                                    FFButtonWidget(

                                      onPressed: () async {

                                        await _openNoteEditor(

                                            contactContactRecord);

                                      },

                                      text: 'Ajouter / Modifier',

                                      options: FFButtonOptions(

                                        height: 36.0,

                                        padding: EdgeInsetsDirectional.fromSTEB(

                                            16.0, 0.0, 16.0, 0.0),

                                        iconPadding:

                                            EdgeInsetsDirectional.fromSTEB(

                                                0.0, 0.0, 0.0, 0.0),

                                        color:

                                            FlutterFlowTheme.of(context).primary,

                                        textStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .override(

                                              font: GoogleFonts.readexPro(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                              color: Colors.white,

                                            ),

                                        elevation: 2.0,

                                        borderSide: BorderSide(

                                          color: Colors.transparent,

                                          width: 1.0,

                                        ),

                                        borderRadius:

                                            BorderRadius.circular(10.0),

                                      ),

                                    ),

                                  ],

                                ),

                                SizedBox(height: 8.0),

                                Text(

                                  contactContactRecord.note.isNotEmpty

                                      ? contactContactRecord.note

                                      : 'Aucune note pour le moment',

                                  style: FlutterFlowTheme.of(context)

                                      .bodyMedium

                                      .override(

                                        font: GoogleFonts.readexPro(

                                          fontWeight:

                                              FlutterFlowTheme.of(context)

                                                  .bodyMedium

                                                  .fontWeight,

                                          fontStyle:

                                              FlutterFlowTheme.of(context)

                                                  .bodyMedium

                                                  .fontStyle,

                                        ),

                                        letterSpacing: 0.0,

                                        fontWeight: FlutterFlowTheme.of(context)

                                            .bodyMedium

                                            .fontWeight,

                                        fontStyle: FlutterFlowTheme.of(context)

                                            .bodyMedium

                                            .fontStyle,

                                      ),

                                ),

                              ],

                            ),

                          ),

                        ),

                      ),

                      Padding(

                        padding: EdgeInsetsDirectional.fromSTEB(

                            16.0, 0.0, 16.0, 12.0),

                        child: Container(

                          width: double.infinity,

                          decoration: BoxDecoration(

                            color: FlutterFlowTheme.of(context)

                                .secondaryBackground,

                            borderRadius: BorderRadius.circular(16.0),

                            border: Border.all(

                              color: FlutterFlowTheme.of(context).alternate,

                              width: 1.0,

                            ),

                          ),

                          child: Padding(

                            padding: EdgeInsetsDirectional.fromSTEB(

                                12.0, 12.0, 12.0, 12.0),

                            child: Column(

                              mainAxisSize: MainAxisSize.max,

                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [

                                Row(

                                  mainAxisAlignment:

                                      MainAxisAlignment.spaceBetween,

                                  children: [

                                    Text(

                                      'Rappel',

                                      style: FlutterFlowTheme.of(context)

                                          .titleMedium

                                          .override(

                                            font: GoogleFonts.outfit(

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleMedium

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleMedium

                                                      .fontStyle,

                                            ),

                                            letterSpacing: 0.0,

                                            fontWeight:

                                                FlutterFlowTheme.of(context)

                                                    .titleMedium

                                                    .fontWeight,

                                            fontStyle:

                                                FlutterFlowTheme.of(context)

                                                    .titleMedium

                                                    .fontStyle,

                                          ),

                                    ),

                                    Icon(

                                      Icons.alarm,

                                      color:

                                          FlutterFlowTheme.of(context).primary,

                                      size: 22.0,

                                    ),

                                  ],

                                ),

                                SizedBox(height: 8.0),

                                Text(

                                  contactContactRecord.hasReminderDate()

                                      ? 'Prochain rappel : ${dateTimeFormat('d/M/y H:mm', contactContactRecord.reminderDate)}'

                                      : 'Aucun rappel dÃƒÂ©fini',

                                  style: FlutterFlowTheme.of(context)

                                      .bodyMedium

                                      .override(

                                        font: GoogleFonts.readexPro(

                                          fontWeight:

                                              FlutterFlowTheme.of(context)

                                                  .bodyMedium

                                                  .fontWeight,

                                          fontStyle:

                                              FlutterFlowTheme.of(context)

                                                  .bodyMedium

                                                  .fontStyle,

                                        ),

                                        letterSpacing: 0.0,

                                        fontWeight: FlutterFlowTheme.of(context)

                                            .bodyMedium

                                            .fontWeight,

                                        fontStyle: FlutterFlowTheme.of(context)

                                            .bodyMedium

                                            .fontStyle,

                                      ),

                                ),

                                SizedBox(height: 12.0),

                                Wrap(

                                  spacing: 8.0,

                                  runSpacing: 8.0,

                                  children: [

                                    FFButtonWidget(

                                      onPressed: () async {

                                        await _scheduleQuickReminder(

                                          contactContactRecord,

                                          offset: Duration(days: 1),

                                        );

                                      },

                                      text: 'Demain',

                                      options: FFButtonOptions(

                                        height: 38.0,

                                        padding: EdgeInsetsDirectional.fromSTEB(

                                            14.0, 0.0, 14.0, 0.0),

                                        iconPadding:

                                            EdgeInsetsDirectional.fromSTEB(

                                                0.0, 0.0, 0.0, 0.0),

                                        color: FlutterFlowTheme.of(context)

                                            .secondaryBackground,

                                        textStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .override(

                                              font: GoogleFonts.readexPro(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                            ),

                                        elevation: 0.0,

                                        borderSide: BorderSide(

                                          color: FlutterFlowTheme.of(context)

                                              .alternate,

                                          width: 1.0,

                                        ),

                                        borderRadius:

                                            BorderRadius.circular(10.0),

                                      ),

                                    ),

                                    FFButtonWidget(

                                      onPressed: () async {

                                        await _scheduleQuickReminder(

                                          contactContactRecord,

                                          offset: Duration(days: 3),

                                        );

                                      },

                                      text: 'Dans 3 jours',

                                      options: FFButtonOptions(

                                        height: 38.0,

                                        padding: EdgeInsetsDirectional.fromSTEB(

                                            14.0, 0.0, 14.0, 0.0),

                                        iconPadding:

                                            EdgeInsetsDirectional.fromSTEB(

                                                0.0, 0.0, 0.0, 0.0),

                                        color: FlutterFlowTheme.of(context)

                                            .secondaryBackground,

                                        textStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .override(

                                              font: GoogleFonts.readexPro(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                            ),

                                        elevation: 0.0,

                                        borderSide: BorderSide(

                                          color: FlutterFlowTheme.of(context)

                                              .alternate,

                                          width: 1.0,

                                        ),

                                        borderRadius:

                                            BorderRadius.circular(10.0),

                                      ),

                                    ),

                                    FFButtonWidget(

                                      onPressed: () async {

                                        await _scheduleQuickReminder(

                                          contactContactRecord,

                                          offset: Duration(days: 7),

                                        );

                                      },

                                      text: 'Dans 1 semaine',

                                      options: FFButtonOptions(

                                        height: 38.0,

                                        padding: EdgeInsetsDirectional.fromSTEB(

                                            14.0, 0.0, 14.0, 0.0),

                                        iconPadding:

                                            EdgeInsetsDirectional.fromSTEB(

                                                0.0, 0.0, 0.0, 0.0),

                                        color: FlutterFlowTheme.of(context)

                                            .secondaryBackground,

                                        textStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .override(

                                              font: GoogleFonts.readexPro(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                            ),

                                        elevation: 0.0,

                                        borderSide: BorderSide(

                                          color: FlutterFlowTheme.of(context)

                                              .alternate,

                                          width: 1.0,

                                        ),

                                        borderRadius:

                                            BorderRadius.circular(10.0),

                                      ),

                                    ),

                                    FFButtonWidget(

                                      onPressed: () async {

                                        await _pickAndScheduleReminder(

                                            contactContactRecord);

                                      },

                                      text: 'Programmer un rappel',

                                      options: FFButtonOptions(

                                        height: 42.0,

                                        padding: EdgeInsetsDirectional.fromSTEB(

                                            16.0, 0.0, 16.0, 0.0),

                                        iconPadding:

                                            EdgeInsetsDirectional.fromSTEB(

                                                0.0, 0.0, 0.0, 0.0),

                                        color:

                                            FlutterFlowTheme.of(context).primary,

                                        textStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .override(

                                              font: GoogleFonts.readexPro(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                              color: Colors.white,

                                            ),

                                        elevation: 2.0,

                                        borderSide: BorderSide(

                                          color: Colors.transparent,

                                          width: 1.0,

                                        ),

                                        borderRadius:

                                            BorderRadius.circular(10.0),

                                      ),

                                    ),

                                    FFButtonWidget(

                                      onPressed: () async {

                                        await _cancelReminder(

                                            contactContactRecord);

                                      },

                                      text: 'Annuler le rappel',

                                      options: FFButtonOptions(

                                        height: 42.0,

                                        padding: EdgeInsetsDirectional.fromSTEB(

                                            16.0, 0.0, 16.0, 0.0),

                                        iconPadding:

                                            EdgeInsetsDirectional.fromSTEB(

                                                0.0, 0.0, 0.0, 0.0),

                                        color: FlutterFlowTheme.of(context)

                                            .secondaryBackground,

                                        textStyle: FlutterFlowTheme.of(context)

                                            .titleSmall

                                            .override(

                                              font: GoogleFonts.readexPro(

                                                fontWeight:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontWeight,

                                                fontStyle:

                                                    FlutterFlowTheme.of(context)

                                                        .titleSmall

                                                        .fontStyle,

                                              ),

                                              letterSpacing: 0.0,

                                              fontWeight:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontWeight,

                                              fontStyle:

                                                  FlutterFlowTheme.of(context)

                                                      .titleSmall

                                                      .fontStyle,

                                              color: FlutterFlowTheme.of(context)

                                                  .primaryText,

                                            ),

                                        elevation: 0.0,

                                        borderSide: BorderSide(

                                          color: FlutterFlowTheme.of(context)

                                              .alternate,

                                          width: 1.0,

                                        ),

                                        borderRadius:

                                            BorderRadius.circular(10.0),

                                      ),

                                    ),

                                  ],

                                ),

                              ],

                            ),

                          ),

                        ),

                      ),

                    ],

                  ),

                ),

              ),

            ),

          ),

        );

      },

    );

  }

}


