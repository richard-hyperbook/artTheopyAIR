import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/firebase_storage/storage.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'chapter_edit_model.dart';

export 'chapter_edit_model.dart';

class ChapterEditWidget extends StatefulWidget {
  const ChapterEditWidget({
    super.key,
    this.chapter,
    this.title,
    this.body,
    this.hyperbook,
    this.user,
  });

  final DocumentReference? chapter;
  final String? title;
  final String? body;
  final DocumentReference? hyperbook;
  final DocumentReference? user;

  @override
  _ChapterEditWidgetState createState() => _ChapterEditWidgetState();
}

class _ChapterEditWidgetState extends State<ChapterEditWidget> {
  late ChapterEditModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChapterEditModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'chapterEdit',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(_model.unfocusNode),
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              leading: BackButton(
                  color: Colors.white
              ),
              backgroundColor: FlutterFlowTheme.of(context).primary,
              title: Text(
                'Edit Chapter: ' + widget.title!,
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Rubik',
                  color: Colors.white,
                  fontSize: 22.0,
                ),
              ),
              actions: <Widget>[
                FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 30.0,
                  borderWidth: 1.0,
                  buttonSize: 60.0,
                  icon: Icon(
                    Icons.list_alt,
                    color: FlutterFlowTheme.of(context).alternate,
                    size: 30.0,
                  ),
                  onPressed: () async {
                    context.pushNamed(
                      'chapter_display',
                      queryParameters: <String, String?>{
                        'hyperbook': serializeParam(
                          widget.hyperbook,
                          ParamType.DocumentReference,
                        ),
                        'hyperbookTitle': serializeParam(
                          FFAppState().currentHyperbookTitle,
                          ParamType.String,
                        ),
                      }.withoutNulls,
                    );
                  },
                ),
                FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 30.0,
                  borderWidth: 1.0,
                  buttonSize: 60.0,
                  icon: Icon(
                    FFIcons.kshare,
                    color: FlutterFlowTheme.of(context).alternate,
                    size: 30.0,
                  ),
                  onPressed: () async {
                    context.pushNamed(
                      'map_display',
                      queryParameters: <String, String?>{
                        'hyperbook': serializeParam(
                          widget.hyperbook,
                          ParamType.DocumentReference,
                        ),
                        'hyperbookTitle': serializeParam(
                          FFAppState().currentHyperbookTitle,
                          ParamType.String,
                        ),
                      }.withoutNulls,
                    );
                  },
                ),
              ],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: MediaQuery.sizeOf(context).height * 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: SizedBox(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: MediaQuery.sizeOf(context).height * 0.95,
                        child: custom_widgets.GetChapters(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: MediaQuery.sizeOf(context).height * 0.95,
                          drawMapWhenComplete: functions.returnFalse(),
                          hyperbookTitle: 'HYPERBOOK TITLE',
                          editHtmlWhenComplete: functions.returnTrue(),
                          body: widget.body,
                          hyperbook: widget.hyperbook,
                          user: currentUserReference,
                          chapter: widget.chapter,
                          chapterTitle: widget.title,
                        ),
                      ),
                    ),
                    /*
                    FFButtonWidget(
                      onPressed: () async {
                        final List<SelectedFile>? selectedMedia =
                            await selectMediaWithSourceBottomSheet(
                          context: context,
                          allowPhoto: true,
                        );
                        if (selectedMedia != null &&
                            selectedMedia.every((SelectedFile m) =>
                                validateFileFormat(m.storagePath, context))) {
                          setState(() => _model.isDataUploading = true);
                          List<FFUploadedFile> selectedUploadedFiles = <FFUploadedFile>[];

                          List<String> downloadUrls = <String>[];
                          try {
                            selectedUploadedFiles = selectedMedia
                                .map((SelectedFile m) => FFUploadedFile(
                                      name: m.storagePath.split('/').last,
                                      bytes: m.bytes,
                                      height: m.dimensions?.height,
                                      width: m.dimensions?.width,
                                      blurHash: m.blurHash,
                                    ))
                                .toList();

                            downloadUrls = (await Future.wait(
                              selectedMedia.map(
                                (SelectedFile m) async =>
                                    uploadData(m.storagePath, m.bytes),
                              ),
                            ))
                                .where((String? u) => u != null)
                                .map((String? u) => u!)
                                .toList();
                          } finally {
                            _model.isDataUploading = false;
                          }
                          if (selectedUploadedFiles.length ==
                                  selectedMedia.length &&
                              downloadUrls.length == selectedMedia.length) {
                            setState(() {
                              _model.uploadedLocalFile =
                                  selectedUploadedFiles.first;
                              _model.uploadedFileUrl = downloadUrls.first;
                            });
                          } else {
                            setState(() {});
                            return;
                          }
                        }
                      },
                      text: 'Button',
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  fontFamily: 'Rubik',
                                  color: Colors.white,
                                ),
                        elevation: 3.0,
                        borderSide: const BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),

                    */
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
