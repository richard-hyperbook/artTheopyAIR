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
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/app_state.dart';
import 'package:flutter_intro/flutter_intro.dart';

export 'hyperbook_edit_model.dart';

class HyperbookEditWidget extends StatefulWidget {
  const HyperbookEditWidget({
    super.key,
    this.hyperbook,
    this.hyperbookTitle,
    this.hyperbookBlurb,
    this.hyperbookTypeNumber,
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
  final int? hyperbookTypeNumber;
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


  Intro? intro;
  _HyperbookEditWidgetState() {
    print('(XI3)');
    intro = Intro(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      stepCount: 7,
      maskClosable: true,
      widgetBuilder: StepWidgetBuilder.useDefaultTheme(
        texts: [
          'Enter hyperbook title',
          'Enter hyperbook blurb (short description)',
          'Choose hyperbook type',
          'Click to cancel changes',
          'Click to save changes',
          'Click to backup hyperbook',
          'List of readers and writers, including approval requests',
        ],
        buttonTextBuilder: (currPage, totalPage) {
          //--////print('(XI1)${currPage}%${totalPage}');
          return currPage < totalPage - 1 ? 'Next' : 'Finish';
        },
      ),
    );
    intro!.setStepConfig(
      0,
      borderRadius: BorderRadius.circular(64),
    );
  }


  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HyperbookEditModel());

    _model.titleController ??=
        TextEditingController(text: widget.hyperbookTitle);
    _model.blurbController ??=
        TextEditingController(text: widget.hyperbookBlurb);
    _model.choiceHyperbookTypeNumber ??= widget.hyperbookTypeNumber;
    FFAppState().chosenHyperbookType =
    getHyperbookType(widget.hyperbookTypeNumber!);
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  Widget showHyperbookTypeDropdown() {
    print('(N351)&$_model');

    return SizedBox(
        key: intro!.keys[2],
        width: 250,
        child: Form(
//key: formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Row(children: <Widget>[
              Text(
                'Hyperbook type: ',
                style: FlutterFlowTheme.of(context).bodyText2.override(
                      fontFamily: 'Rubik',
                      color: const Color(0xFF323B45),
                    ),
              ),
              Expanded(
                flex: 5,
                child: Container(
                  decoration: BoxDecoration(border: Border.all()),
                  child: DropdownButton<HyperbookType>(
                    key: ValueKey(widget),
                    value: getHyperbookType(_model.choiceHyperbookTypeNumber!),
                    hint: const Text('Please select hyperbook type'),

                    items: kHyperbookTypes.sublist(0, kMaxUserHyperbookType)
                             .map<DropdownMenuItem<HyperbookType>>(
                        (HyperbookType item) {
                      return DropdownMenuItem<HyperbookType>(
                        value: item,
                        child: Text(
                          item.name,
                          // style: FlutterFlowTheme.bodyText1,
                        ),
                      );
                    }).toList(),
                    elevation: 2,
                    onChanged: (HyperbookType? value) {
                      setState(() {
                        _model.choiceHyperbookTypeNumber = value!.typeNumber;
                        FFAppState().chosenHyperbookType = value!;
                      });

                      print('(N352)${_model.choiceHyperbookTypeNumber}');
                      // widget.onChanged(value);
                    },
                    //icon: widget.icon,
                    isExpanded: true,
                    //dropdownColor: widget.fillColor,
                    focusColor: Colors.transparent,
                  ),
                ),
              ),
              const SizedBox(
                width: 16,
              ),
            ])));
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    print('(N200)${widget.hyperbookTypeNumber}');
    return Title(
        title: 'Hyperbook Edit',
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
                'Hyperbook',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Rubik',
                      color: FlutterFlowTheme.of(context).white,
                    ),
              ),
              actions: [
                InkWell(
                  onTap: () async {
                    intro!.start(context);
                    //--////print('(XI5)');
                  },
                  child: Icon(
                    Icons.help_center_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          20.0, 16.0, 20.0, 0.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Expanded(
                            child: TextFormField(
                              key: intro!.keys[0],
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
                                contentPadding:
                                    const EdgeInsetsDirectional.fromSTEB(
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
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          20.0, 16.0, 20.0, 0.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Expanded(
                            child: TextFormField(
                              key: intro!.keys[1],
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
                                contentPadding:
                                    const EdgeInsetsDirectional.fromSTEB(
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
                      padding: const EdgeInsets.all(15.0),
                      child: SizedBox(
                        width: 450.0,
                        height: 20.0,
                        child: showHyperbookTypeDropdown(),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          20.0, 12.0, 20.0, 16.0),
                      child: Wrap(
                       // mainAxisSize: MainAxisSize.min,
                       // mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          FFButtonWidget(
                            key: intro!.keys[3],
                            onPressed: () async {
                              context.pop();
                            },
                            text: 'Cancel',
                            options: FFButtonOptions(
                              width: 170.0,
                              height: 50.0,
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  5.0, 5.0, 5.0, 5.0),
                              iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).alternate,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    fontFamily: 'Rubik',
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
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
                            key: intro!.keys[4],
                            onPressed: () async {
                              await FFAppState()
                                  .currentHyperbook!
                                  .update(createHyperbooksRecordData(
                                    title: _model.titleController.text,
                                    blurb: _model.blurbController.text,
                                    moderator: currentUserReference,
                                    type: _model.choiceHyperbookTypeNumber,
                                  ));
                              context.pop();
                            },
                            text: 'Save',
                            options: FFButtonOptions(
                              width: 170.0,
                              height: 50.0,
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  5.0, 5.0, 5.0, 5.0),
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
                            key: intro!.keys[5],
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
                                  5.0, 5.0, 5.0, 5.0),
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
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            key: intro!.keys[6],
                            children: <Widget>[
                              Align(
                                alignment:
                                    const AlignmentDirectional(0.05, 0.0),
                                child: Text(
                                  'Readers and Writers',
                                  style:
                                      FlutterFlowTheme.of(context).bodyMedium,
                                ),
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 200.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child:
                                    FutureBuilder<List<ConnectedUsersRecord>>(
                                  future: queryConnectedUsersRecordOnce(
                                    parent: widget.hyperbook,
                                    queryBuilder:
                                        (Query<Object?> connectedUsersRecord) =>
                                            connectedUsersRecord
                                                .orderBy('display_name'),
                                    limit: 100,
                                  ),
                                  builder: (BuildContext context,
                                      AsyncSnapshot<List<ConnectedUsersRecord>>
                                          snapshot) {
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
                                          listViewConnectedUsersRecordList
                                              .length,
                                      itemBuilder: (BuildContext context,
                                          int listViewIndex) {
                                        final ConnectedUsersRecord
                                            listViewConnectedUsersRecord =
                                            listViewConnectedUsersRecordList[
                                                listViewIndex];
                                        return Material(
                                          color: Colors.transparent,
                                          elevation: 5.0,
                                          child: Container(
                                            width: 100.0,
                                            height: 30.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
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
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                final bool
                                                    confirmDialogResponse =
                                                    await showDialog<bool>(
                                                          context: context,
                                                          builder: (BuildContext
                                                              alertDialogContext) {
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
                                                  String status = 'Reader';
                                                  if ((listViewConnectedUsersRecord
                                                              .status ==
                                                          'Requesting Writer') ||
                                                      (listViewConnectedUsersRecord
                                                              .status ==
                                                          'Reader - Requesting Writer')) {
                                                    status = 'Writer';
                                                  }
                                                  await listViewConnectedUsersRecord
                                                      .reference
                                                      .update(
                                                          createConnectedUsersRecordData(
                                                    status: status,
                                                  ));
                                                  bool isRequestingReader =
                                                      (listViewConnectedUsersRecord
                                                              .status ==
                                                          'Requesting Reader');
                                                  await listViewConnectedUsersRecord
                                                      .reference
                                                      .update(createConnectedUsersRecordData(
                                                          status:
                                                              isRequestingReader
                                                                  ? 'Reader'
                                                                  : 'Writer'));
                                                  List<ChaptersRecord>
                                                      chapters =
                                                      await queryChaptersRecordOnce(
                                                          parent:
                                                              widget.hyperbook);
                                                  await updateReadReferences(
                                                      widget.hyperbook!,
                                                      chapters,
                                                      isRequestingReader);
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
          ),
        ));
  }
}
