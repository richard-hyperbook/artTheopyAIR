import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'hyperbook_edit_model.dart';

export 'hyperbook_edit_model.dart';

class HyperbookEditWidget extends StatefulWidget {
  const HyperbookEditWidget({
    super.key,
    this.hyperbook,
    this.hyperbookTitle,
    this.hyperbookBlurb,
    this.hyperbookType,
    this.requresReaderApproval,
    this.requiresWriterApproval,
    this.visibility,
    this.startChapter,
    this.collaboratorPriviledges,
    this.moderator,
  });

  final DocumentReference? hyperbook;
  final String? hyperbookTitle;
  final String? hyperbookBlurb;
  final int? hyperbookType;
  final String? requresReaderApproval;
  final String? requiresWriterApproval;
  final String? visibility;
  final DocumentReference? startChapter;
  final String? collaboratorPriviledges;
  final DocumentReference? moderator;

  @override
  _HyperbookEditWidgetState createState() => _HyperbookEditWidgetState();
}

class _HyperbookEditWidgetState extends State<HyperbookEditWidget> {
  late HyperbookEditModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HyperbookEditModel());

    _model.titleController ??=
        TextEditingController(text: widget.hyperbookTitle);
    _model.blurbController ??=
        TextEditingController(text: widget.hyperbookBlurb);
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
        title: 'hyperbook_edit',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(_model.unfocusNode),
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              title: Text(
                'Hyperbook',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Rubik',
                      color: FlutterFlowTheme.of(context).white,
                    ),
              ),
              actions: [],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              child: Column(
                children: <Widget>[
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Expanded(
                          child: TextFormField(
                            controller: _model.titleController,
                            decoration: InputDecoration(
                              labelText: 'Title',
                              labelStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Rubik',
                                    color: const Color(0xFF95A1AC),
                                  ),
                              hintText: 'Enter hyperbook title...',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Rubik',
                                    color: const Color(0xFF95A1AC),
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0xFFDBE2E7),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0x00000000),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0x00000000),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0x00000000),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: FlutterFlowTheme.of(context).white,
                              contentPadding: const EdgeInsetsDirectional.fromSTEB(
                                  16.0, 24.0, 0.0, 24.0),
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Rubik',
                                  color: const Color(0xFF2B343A),
                                ),
                            validator: _model.titleControllerValidator
                                .asValidator(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Expanded(
                          child: TextFormField(
                            controller: _model.blurbController,
                            decoration: InputDecoration(
                              labelText: 'Blurb',
                              labelStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Rubik',
                                    color: const Color(0xFF95A1AC),
                                  ),
                              hintText: 'Enter hyperbook blurb...',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Rubik',
                                    color: const Color(0xFF95A1AC),
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0xFFDBE2E7),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0x00000000),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0x00000000),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color(0x00000000),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: FlutterFlowTheme.of(context).white,
                              contentPadding: const EdgeInsetsDirectional.fromSTEB(
                                  16.0, 24.0, 0.0, 24.0),
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Rubik',
                                  color: const Color(0xFF2B343A),
                                ),
                            validator: _model.blurbControllerValidator
                                .asValidator(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            'Visibility of hyperbook',
                            style: FlutterFlowTheme.of(context).bodyMedium,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 8.0),
                            child: FlutterFlowChoiceChips(
                              options: [ChipData('No'), ChipData('Yes')],
                              onChanged: (List<String>? val) => setState(() => _model
                                  .choiceChipsVisibilityValue = val?.first),
                              selectedChipStyle: ChipStyle(
                                backgroundColor: const Color(0xFF323B45),
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Rubik',
                                      color: Colors.white,
                                    ),
                                iconColor: Colors.white,
                                iconSize: 18.0,
                                elevation: 4.0,
                              ),
                              unselectedChipStyle: ChipStyle(
                                backgroundColor: Colors.white,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      fontFamily: 'Rubik',
                                      color: const Color(0xFF323B45),
                                    ),
                                iconColor: const Color(0xFF323B45),
                                iconSize: 18.0,
                                elevation: 4.0,
                              ),
                              chipSpacing: 20.0,
                              rowSpacing: 12.0,
                              multiselect: false,
                              initialized:
                                  _model.choiceChipsVisibilityValue != null,
                              controller: _model
                                      .choiceChipsVisibilityValueController ??=
                                  FormFieldController<List<String>>(
                                <String>[widget.visibility!],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            'Readers reqire approval',
                            style: FlutterFlowTheme.of(context).bodyMedium,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 8.0),
                            child: FlutterFlowChoiceChips(
                              options: const <ChipData>[
                                ChipData('No readers'),
                                ChipData('Yes'),
                                ChipData('No')
                              ],
                              onChanged: (List<String>? val) => setState(() =>
                                  _model.choiceChipsReaderValue = val?.first),
                              selectedChipStyle: ChipStyle(
                                backgroundColor: const Color(0xFF323B45),
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Rubik',
                                      color: Colors.white,
                                    ),
                                iconColor: Colors.white,
                                iconSize: 18.0,
                                elevation: 4.0,
                              ),
                              unselectedChipStyle: ChipStyle(
                                backgroundColor: Colors.white,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      fontFamily: 'Rubik',
                                      color: const Color(0xFF323B45),
                                    ),
                                iconColor: const Color(0xFF323B45),
                                iconSize: 18.0,
                                elevation: 4.0,
                              ),
                              chipSpacing: 20.0,
                              rowSpacing: 12.0,
                              multiselect: false,
                              initialized:
                                  _model.choiceChipsReaderValue != null,
                              controller:
                                  _model.choiceChipsReaderValueController ??=
                                      FormFieldController<List<String>>(
                                <String>[widget.requresReaderApproval!],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            'Witers reqire approval',
                            style: FlutterFlowTheme.of(context).bodyMedium,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 8.0),
                            child: FlutterFlowChoiceChips(
                              options: const <ChipData>[
                                ChipData('No writers'),
                                ChipData('Yes'),
                                ChipData('No')
                              ],
                              onChanged: (List<String>? val) => setState(() => _model
                                  .choiceChipsCollaboratorValue = val?.first),
                              selectedChipStyle: ChipStyle(
                                backgroundColor: const Color(0xFF323B45),
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Rubik',
                                      color: Colors.white,
                                    ),
                                iconColor: Colors.white,
                                iconSize: 18.0,
                                elevation: 4.0,
                              ),
                              unselectedChipStyle: ChipStyle(
                                backgroundColor: Colors.white,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      fontFamily: 'Rubik',
                                      color: const Color(0xFF323B45),
                                    ),
                                iconColor: const Color(0xFF323B45),
                                iconSize: 18.0,
                                elevation: 4.0,
                              ),
                              chipSpacing: 20.0,
                              rowSpacing: 12.0,
                              multiselect: false,
                              initialized:
                                  _model.choiceChipsCollaboratorValue != null,
                              controller: _model
                                      .choiceChipsCollaboratorValueController ??=
                                  FormFieldController<List<String>>(
                                <String>[widget.requiresWriterApproval!],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 16.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        FFButtonWidget(
                          onPressed: () async {
                            context.pop();
                          },
                          text: 'Cancel',
                          options: FFButtonOptions(
                            width: 170.0,
                            height: 50.0,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).alternate,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Rubik',
                                  color: FlutterFlowTheme.of(context).secondary,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                            elevation: 2.0,
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        Container(
                          width: 20.0,
                          height: 20.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            await FFAppState()
                                .currentHyperbook!
                                .update(createHyperbooksRecordData(
                                  title: _model.titleController.text,
                                  blurb: _model.blurbController.text,
                                  moderator: currentUserReference,
                                  requiresReaderApproval:
                                      _model.choiceChipsReaderValue,
                                  collabratorPriviledges: '',
                                  visibility: _model.choiceChipsVisibilityValue,
                                  requiresWriterApproval: 'Yes',
                                ));
                            context.pop();
                          },
                          text: 'Save',
                          options: FFButtonOptions(
                            width: 170.0,
                            height: 50.0,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Rubik',
                                  color: Colors.white,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                            elevation: 2.0,
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        Container(
                          width: 20.0,
                          height: 20.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            context.pushNamed(
                              'backup_hyperbook',
                              queryParameters: <String, String?>{
                                'hyperbook': serializeParam(
                                  widget.hyperbook,
                                  ParamType.DocumentReference,
                                ),
                                'hyperbookTitle': serializeParam(
                                  widget.hyperbookTitle,
                                  ParamType.String,
                                ),
                              }.withoutNulls,
                            );
                          },
                          text: 'Backup',
                          options: FFButtonOptions(
                            width: 170.0,
                            height: 50.0,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Rubik',
                                  color: Colors.white,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                            elevation: 2.0,
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (widget.moderator == currentUserReference)
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 500.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: <Widget>[
                            Align(
                              alignment: const AlignmentDirectional(0.05, 0.0),
                              child: Text(
                                'Readers and Writers',
                                style: FlutterFlowTheme.of(context).bodyMedium,
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 200.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                              ),
                              child: FutureBuilder<List<ConnectedUsersRecord>>(
                                future: queryConnectedUsersRecordOnce(
                                  parent: widget.hyperbook,
                                  queryBuilder: (Query<Object?> connectedUsersRecord) =>
                                      connectedUsersRecord
                                          .orderBy('display_name'),
                                  limit: 100,
                                ),
                                builder: (BuildContext context, AsyncSnapshot<List<ConnectedUsersRecord>> snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: SpinKitFadingCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                        ),
                                      ),
                                    );
                                  }
                                  final List<ConnectedUsersRecord>
                                      listViewConnectedUsersRecordList =
                                      snapshot.data!;
                                  return ListView.builder(
                                    padding: EdgeInsets.zero,
                                    itemCount:
                                        listViewConnectedUsersRecordList.length,
                                    itemBuilder: (BuildContext context, int listViewIndex) {
                                      final ConnectedUsersRecord listViewConnectedUsersRecord =
                                          listViewConnectedUsersRecordList[
                                              listViewIndex];
                                      return Material(
                                        color: Colors.transparent,
                                        elevation: 5.0,
                                        child: Container(
                                          width: 100.0,
                                          height: 30.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .richBlackFOGRA39,
                                              width: 2.0,
                                            ),
                                          ),
                                          child: InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              final bool confirmDialogResponse =
                                                  await showDialog<bool>(
                                                        context: context,
                                                        builder:
                                                            (BuildContext alertDialogContext) {
                                                          return AlertDialog(
                                                            title: const Text(
                                                                'Approve request?'),
                                                            actions: <Widget>[
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        false),
                                                                child: const Text(
                                                                    'Cancel'),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        true),
                                                                child: const Text(
                                                                    'Confirm'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      ) ??
                                                      false;
                                              if (confirmDialogResponse) {
                                                await listViewConnectedUsersRecord
                                                    .reference
                                                    .update(
                                                        createConnectedUsersRecordData(
                                                  status:
                                                      listViewConnectedUsersRecord
                                                                  .status ==
                                                              'Requesting Reader'
                                                          ? 'Reader'
                                                          : 'Collaborator',
                                                ));
                                              }
                                            },
                                            child: Text(
                                              '${listViewConnectedUsersRecord.displayName} : ${listViewConnectedUsersRecord.status}',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ));
  }
}
