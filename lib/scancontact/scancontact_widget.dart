import 'dart:async';

import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/contact_utils.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_media_display.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'scancontact_model.dart';
export 'scancontact_model.dart';

class ScancontactWidget extends StatefulWidget {
  const ScancontactWidget({super.key});

  static String routeName = 'scancontact';
  static String routePath = '/scancontact';

  @override
  State<ScancontactWidget> createState() => _ScancontactWidgetState();
}

class _ScancontactWidgetState extends State<ScancontactWidget> {
  late ScancontactModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  Timer? _loadingTimer;
  int _countdown = 0;

  bool get _isProcessingImage => _countdown > 0;

  void _startProcessingCountdown() {
    _loadingTimer?.cancel();
    safeSetState(() {
      _countdown = 3;
    });

    _loadingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown <= 1) {
        timer.cancel();
        safeSetState(() {
          _countdown = 0;
        });
      } else {
        safeSetState(() {
          _countdown -= 1;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ScancontactModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    _loadingTimer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<List<ContactRecord>>(
      stream: queryContactRecord(
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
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
        List<ContactRecord> scancontactContactRecordList = snapshot.data!;
        // Return an empty Container when the item does not exist.
        if (snapshot.data!.isEmpty) {
          return Container();
        }
        final scancontactContactRecord = scancontactContactRecordList.isNotEmpty
            ? scancontactContactRecordList.first
            : null;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
              automaticallyImplyLeading: false,
              title: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Scan Contact',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
              actions: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 12.0, 8.0),
                  child: FlutterFlowIconButton(
                    borderColor: FlutterFlowTheme.of(context).alternate,
                    borderRadius: 12.0,
                    borderWidth: 1.0,
                    buttonSize: 40.0,
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    icon: Icon(
                      Icons.close_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      context.safePop();
                    },
                  ),
                ),
              ],
              centerTitle: false,
              elevation: 0.0,
            ),
            body: SafeArea(
              top: true,
              child: Stack(
                children: [
                  Form(
                    key: _model.formKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: Container(
                                constraints: BoxConstraints(
                                  maxWidth: 1270.0,
                                ),
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 12.0, 16.0, 0.0),
                                  child: Wrap(
                                    spacing: 16.0,
                                    runSpacing: 16.0,
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    direction: Axis.horizontal,
                                    runAlignment: WrapAlignment.center,
                                    verticalDirection: VerticalDirection.down,
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        constraints: BoxConstraints(
                                          maxWidth: 570.0,
                                        ),
                                        decoration: BoxDecoration(),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Stack(
                                              children: [
                                                if (!functions.hasUploadedMedia(
                                                    FFAppState().image))
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      final selectedMedia =
                                                          await selectMediaWithSourceBottomSheet(
                                                        context: context,
                                                        allowPhoto: true,
                                                      );
                                                      if (selectedMedia !=
                                                              null &&
                                                          selectedMedia.every((m) =>
                                                              validateFileFormat(
                                                                  m.storagePath,
                                                                  context))) {
                                                        safeSetState(() => _model
                                                                .isDataUploading_uploadDataZt0 =
                                                            true);
                                                        var selectedUploadedFiles =
                                                            <FFUploadedFile>[];

                                                        try {
                                                          selectedUploadedFiles =
                                                              selectedMedia
                                                                  .map((m) =>
                                                                      FFUploadedFile(
                                                                        name: m
                                                                            .storagePath
                                                                            .split('/')
                                                                            .last,
                                                                        bytes: m
                                                                            .bytes,
                                                                        height: m
                                                                            .dimensions
                                                                            ?.height,
                                                                        width: m
                                                                            .dimensions
                                                                            ?.width,
                                                                        blurHash:
                                                                            m.blurHash,
                                                                        originalFilename:
                                                                            m.originalFilename,
                                                                      ))
                                                                  .toList();
                                                        } finally {
                                                          _model.isDataUploading_uploadDataZt0 =
                                                              false;
                                                        }
                                                        if (selectedUploadedFiles
                                                                .length ==
                                                            selectedMedia
                                                                .length) {
                                                          safeSetState(() {
                                                            _model.uploadedLocalFile_uploadDataZt0 =
                                                                selectedUploadedFiles
                                                                    .first;
                                                          });
                                                          _startProcessingCountdown();
                                                        } else {
                                                          safeSetState(() {});
                                                          return;
                                                        }
                                                      }

                                                      await Future.wait([
                                                        Future(() async {
                                                          _model.apiResultmzf =
                                                              await CartevisiteCall
                                                                  .call(
                                                            image: _model
                                                                .uploadedLocalFile_uploadDataZt0,
                                                          );

                                                          if ((_model
                                                                  .apiResultmzf
                                                                  ?.succeeded ??
                                                              true)) {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  (_model.apiResultmzf
                                                                              ?.jsonBody ??
                                                                          '')
                                                                      .toString(),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        4000),
                                                                backgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondary,
                                                              ),
                                                            );
                                                          }
                                                        }),
                                                        Future(() async {
                                                          _model.apiResulte2l =
                                                              await ImgbbCall
                                                                  .call(
                                                            image: _model
                                                                .uploadedLocalFile_uploadDataZt0,
                                                          );

                                                          if ((_model
                                                                  .apiResulte2l
                                                                  ?.succeeded ??
                                                              true)) {
                                                            FFAppState().image =
                                                                ImgbbCall
                                                                    .taswira(
                                                              (_model.apiResulte2l
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            ).toString();
                                                            safeSetState(() {});
                                                          }
                                                        }),
                                                      ]);

                                                      final extractedEmail =
                                                          getJsonField(
                                                        (_model.apiResultmzf
                                                                ?.jsonBody ??
                                                            ''),
                                                        r'''$.data.fields.email''',
                                                      ).toString();
                                                      final extractedPhone =
                                                          getJsonField(
                                                        (_model.apiResultmzf
                                                                ?.jsonBody ??
                                                            ''),
                                                        r'''$.data.fields.phone''',
                                                      ).toString();
                                                      final extractedName =
                                                          getJsonField(
                                                        (_model.apiResultmzf
                                                                ?.jsonBody ??
                                                            ''),
                                                        r'''$.data.fields.name''',
                                                      ).toString();
                                                      final extractedJob =
                                                          getJsonField(
                                                        (_model.apiResultmzf
                                                                ?.jsonBody ??
                                                            ''),
                                                        r'''$.data.fields.job_title''',
                                                      ).toString();

                                                      final existingContact =
                                                          await findDuplicateContact(
                                                        email: extractedEmail,
                                                        phoneNumber:
                                                            extractedPhone,
                                                      );

                                                      if (existingContact !=
                                                          null) {
                                                        final decision =
                                                            await promptDuplicateDialog(
                                                                context);
                                                        if (decision ==
                                                            DuplicateResolution
                                                                .viewExisting) {
                                                          await context
                                                              .pushNamed(
                                                            ContactWidget
                                                                .routeName,
                                                            queryParameters: {
                                                              'contactrecieve':
                                                                  serializeParam(
                                                                existingContact
                                                                    .reference,
                                                                ParamType
                                                                    .DocumentReference,
                                                              ),
                                                            }.withoutNulls,
                                                          );
                                                          return;
                                                        } else if (decision !=
                                                            DuplicateResolution
                                                                .createAnyway) {
                                                          return;
                                                        }
                                                      }

                                                      final contactRecordReference =
                                                          ContactRecord
                                                              .collection
                                                              .doc();
                                                      final contactData =
                                                          createContactRecordData(
                                                        email: extractedEmail,
                                                        displayName:
                                                            extractedName,
                                                        createdTime:
                                                            getCurrentTimestamp,
                                                        phoneNumber:
                                                            extractedPhone,
                                                        userName: extractedName,
                                                        profession:
                                                            extractedJob,
                                                        photoUrl:
                                                            FFAppState().image,
                                                        isFavorite: false,
                                                      );
                                                      await contactRecordReference
                                                          .set(contactData);
                                                      _model.hawess = ContactRecord
                                                          .getDocumentFromData(
                                                              contactData,
                                                              contactRecordReference);

                                                      safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 330.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .alternate,
                                                        ),
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Flexible(
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        1.0),
                                                                child: Icon(
                                                                  Icons
                                                                      .add_a_photo,
                                                                  color: Color(
                                                                      0xFF7C7D7E),
                                                                  size: 40.0,
                                                                ),
                                                              ),
                                                            ),
                                                            Flexible(
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        -1.0),
                                                                child: Text(
                                                                  'Add image or video here.',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .readexPro(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                if (valueOrDefault<bool>(
                                                  functions.hasUploadedMedia(
                                                      FFAppState().image),
                                                  true,
                                                ))
                                                  FlutterFlowMediaDisplay(
                                                    path: FFAppState().image,
                                                    imageBuilder: (path) =>
                                                        ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      child: Image.network(
                                                        path,
                                                        width: 300.0,
                                                        height: 300.0,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    videoPlayerBuilder: (path) =>
                                                        FlutterFlowVideoPlayer(
                                                      path: path,
                                                      width: 300.0,
                                                      autoPlay: false,
                                                      looping: true,
                                                      showControls: true,
                                                      allowFullScreen: true,
                                                      allowPlaybackSpeedMenu:
                                                          false,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ].divide(SizedBox(height: 12.0)),
                                        ),
                                      ),
                                      Container(
                                        constraints: BoxConstraints(
                                          maxWidth: 570.0,
                                        ),
                                        decoration: BoxDecoration(),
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
                        if (responsiveVisibility(
                          context: context,
                          tabletLandscape: false,
                          desktop: false,
                        ))
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: 770.0,
                            ),
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 12.0, 16.0, 12.0),
                              child: FFButtonWidget(
                                onPressed: _isProcessingImage
                                    ? null
                                    : () async {
                                        FFAppState().image = '';
                                        safeSetState(() {});

                                        context.pushNamed(
                                          AjoutercontactWidget.routeName,
                                          queryParameters: {
                                            'userref': serializeParam(
                                              _model.hawess?.reference,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                text: 'Ajouter contact',
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 24.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight: FlutterFlowTheme.of(context)
                                              .titleSmall
                                              .fontWeight,
                                          fontStyle: FlutterFlowTheme.of(context)
                                              .titleSmall
                                              .fontStyle,
                                        ),
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 3.0,
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                  disabledColor:
                                      FlutterFlowTheme.of(context).secondaryText,
                                  disabledTextColor:
                                      FlutterFlowTheme.of(context).info,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (_isProcessingImage)
                    Positioned.fill(
                      child: Container(
                        color: FlutterFlowTheme.of(context)
                            .primaryText
                            .withValues(alpha: 0.6),
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.all(24.0),
                            decoration: BoxDecoration(
                              color:
                                  FlutterFlowTheme.of(context).secondaryBackground,
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Traitement de la photo...',
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight: FlutterFlowTheme.of(context)
                                              .titleMedium
                                              .fontWeight,
                                          fontStyle: FlutterFlowTheme.of(context)
                                              .titleMedium
                                              .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 12.0),
                                Text(
                                  '$_countdown',
                                  style: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .override(
                                        font: GoogleFonts.outfit(
                                          fontWeight: FlutterFlowTheme.of(context)
                                              .displaySmall
                                              .fontWeight,
                                          fontStyle: FlutterFlowTheme.of(context)
                                              .displaySmall
                                              .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .displaySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .displaySmall
                                            .fontStyle,
                                        color: FlutterFlowTheme.of(context).primary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
