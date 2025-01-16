import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'hyperbook_display_model.dart';
import 'package:hyperbook/app_state.dart';
import '/app_state.dart';
import 'package:flutter_intro/flutter_intro.dart';
import '/custom_code/widgets/permissions.dart';
export 'hyperbook_display_model.dart';


class HyperbookDisplayWidget extends StatefulWidget {
  const HyperbookDisplayWidget({super.key});

  @override
  _HyperbookDisplayWidgetState createState() => _HyperbookDisplayWidgetState();
}

class _HyperbookDisplayWidgetState extends State<HyperbookDisplayWidget> {
  late HyperbookDisplayModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Intro? intro;
  _HyperbookDisplayWidgetState() {
    print('(XI3)');
    intro = Intro(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      stepCount: 9,
      maskClosable: true,
      widgetBuilder: StepWidgetBuilder.useDefaultTheme(
        texts: [
          'Click to create a new hyperbook',
          'Hyperbook title',
          'Hyperbook blurb (short description)',
          'Hyperbook moderator (creator and controller)'
              'Click to open Settings page for this hyperbook'
              'Click to see hyperbook map showing chapter interconnections',
          'Click to see list of chapters of this hyperbook',
          'Click to delete this hyperbook (moderator only)',
          'Click to request access to this hyperbook',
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
    _model = createModel(context, () => HyperbookDisplayModel());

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
        title: 'hyperbook_display',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: const Color(0xFFF5F5F5),
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primary,
            automaticallyImplyLeading: false,
            title: Text(
              'Hyperbooks',
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    fontFamily: 'Rubik',
                    color: Colors.white,
                    fontSize: 22.0,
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
            child: Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: MediaQuery.sizeOf(context).height * 0.95,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    AuthUserStreamWidget(
                      builder: (BuildContext context) => SizedBox(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 20.0,
                        child: custom_widgets.Permissions(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 20.0,
                          currentColorsIntsFromDatabase:
                              currentUserDocument?.chapterColorsInts.toList() ??
                                  <int>[],
                        ),
                      ),
                    ),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 30.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Container(),
                            FFButtonWidget(
                              key: intro!.keys[0],
                              onPressed: () async {
                                final bool confirmDialogResponse =
                                    await showDialog<bool>(
                                          context: context,
                                          builder: (BuildContext
                                              alertDialogContext) {
                                            return AlertDialog(
                                              title: const Text(
                                                  'Create new hyperbook?'),
                                              content: const Text(' '),
                                              actions: <Widget>[
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext,
                                                          false),
                                                  child: const Text('Cancel'),
                                                ),
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext,
                                                          true),
                                                  child: const Text('Confirm'),
                                                ),
                                              ],
                                            );
                                          },
                                        ) ??
                                        false;
                                if (confirmDialogResponse) {
                                  final DocumentReference<Object?>
                                      hyperbooksRecordReference =
                                      HyperbooksRecord.collection.doc();
                                  await hyperbooksRecordReference
                                      .set(createHyperbooksRecordData(
                                    moderator: currentUserReference,
                                    title: 'Unknown',
                                    blurb: ' ',
                                    type: 1,
                                    requiresReaderApproval: 'No',
                                    visibility: 'Yes',
                                    requiresWriterApproval: 'Yes',
                                  ));
                                  _model.createdHyperbook =
                                      HyperbooksRecord.getDocumentFromData(
                                          createHyperbooksRecordData(
                                            moderator: currentUserReference,
                                            title: 'Unknown',
                                            blurb: ' ',
                                            type: 1,
                                            requiresReaderApproval: 'No',
                                            visibility: 'Yes',
                                            requiresWriterApproval: 'Yes',
                                          ),
                                          hyperbooksRecordReference);

                                  await currentUserReference!
                                      .update(createUsersRecordData(
                                    isModerator: true,
                                  ));

                                  final DocumentReference<Object?>
                                      chaptersRecordReference =
                                      ChaptersRecord.createDoc(
                                          _model.createdHyperbook!.reference);
                                  await chaptersRecordReference
                                      .set(createChaptersRecordData(
                                    title: 'Introduction',
                                    body: ' ',
                                    author: currentUserReference,
                                    xCoord: 50.0,
                                    yCoord: 50.0,
                                    chapterSymbol: '',
                                    awaitingApproval: false,
                                    isStartChapter: true,
                                  ));
                                  _model.createdIntroductionChapter =
                                      ChaptersRecord.getDocumentFromData(
                                          createChaptersRecordData(
                                            title: 'Introduction',
                                            body: ' ',
                                            author: currentUserReference,
                                            xCoord: 50.0,
                                            yCoord: 50.0,
                                            chapterSymbol: '',
                                            awaitingApproval: false,
                                            isStartChapter: true,
                                          ),
                                          chaptersRecordReference);

                                  await _model.createdHyperbook!.reference
                                      .update(createHyperbooksRecordData(
                                    startChapter: _model
                                        .createdIntroductionChapter!.reference,
                                  ));
                                }

                                setState(() {});
                              },
                              text: 'Create hyperbook',
                              options: FFButtonOptions(
                                width: 200.0,
                                height: 50.0,
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconPadding:
                                    const EdgeInsetsDirectional.fromSTEB(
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
                    ),
                    if (!FFAppState().filterByModerator)
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: StreamBuilder<List<HyperbooksRecord>>(
                          stream: queryHyperbooksRecord(
                            queryBuilder: (Query<Object?> hyperbooksRecord) =>
                                hyperbooksRecord.orderBy('title'),
                            limit: 100,
                          ),
                          builder: (BuildContext context,
                              AsyncSnapshot<List<HyperbooksRecord>> snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 50.0,
                                  height: 50.0,
                                  child: SpinKitFadingCircle(
                                    color: FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                              );
                            }
                            final List<HyperbooksRecord>
                                listViewHyperbooksRecordList = snapshot.data!;
                            int infoCount = 0;
                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemCount: listViewHyperbooksRecordList.length,
                              itemBuilder:
                                  (BuildContext context, int listViewIndex) {
                                final HyperbooksRecord
                                    listViewHyperbooksRecord =
                                    listViewHyperbooksRecordList[listViewIndex];
                                print(
                                    '(N231)${currentUserDocument}%%%${currentReadReferences}£££${listViewHyperbooksRecord}');
                                bool iAmModerator =
                                    (listViewHyperbooksRecord.moderator ==
                                        currentUserReference);


                               // if (isHyperbookVisible(
                               //     currentUserDocument,
                               //     listViewHyperbooksRecord)) {

                                  
                                  infoCount++;
                                  return Material(
                                    color: Colors.transparent,
                                    elevation: 5.0,
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 110.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 4.0,
                                            color: Color(0x33000000),
                                            offset: Offset(0.0, 2.0),
                                          )
                                        ],
                                        border: Border.all(
                                          width: 2.0,
                                        ),
                                      ),
                                      child: Column(
                                        children: <Widget>[
                                          Row(
                                            key: infoCount == 1
                                                ? intro!.keys[1]
                                                : UniqueKey(),
                                            children: <Widget>[
                                              Text(
                                                'Title: ',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium,
                                              ),
                                              Text(
                                                listViewHyperbooksRecord.title,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium,
                                              ),
                                            ],
                                          ),
                                          Row(
                                            key: infoCount == 1
                                                ? intro!.keys[2]
                                                : UniqueKey(),
                                            children: <Widget>[
                                              Text(
                                                'Blurb: ',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium,
                                              ),
                                              Text(
                                                listViewHyperbooksRecord.blurb,
                                                maxLines: 4,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium,
                                              ),
                                            ],
                                          ),
                                          Row(
                                            key: infoCount == 1
                                                ? intro!.keys[3]
                                                : UniqueKey(),
                                            children: <Widget>[
                                              Text(
                                                'Moderator: ',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium,
                                              ),
                                              SizedBox(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.7,
                                                height: 20.0,
                                                child: custom_widgets
                                                    .DisplayHyperbookModerator(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.7,
                                                  height: 20.0,
                                                  moderator:
                                                      listViewHyperbooksRecord
                                                          .moderator,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: <Widget>[
                                              isUserTheModerator(
                                                      currentUserDocument!,
                                                      listViewHyperbooksRecord)
                                                  ? FlutterFlowIconButton(
                                                      key: infoCount == 1
                                                          ? intro!.keys[4]
                                                          : UniqueKey(),
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderRadius: 30.0,
                                                      borderWidth: 1.0,
                                                      buttonSize: 40.0,
                                                      icon: const Icon(
                                                        FFIcons.kcog1,
                                                        color:
                                                            Color(0xD5000000),
                                                        size: 30.0,
                                                      ),
                                                      onPressed: () async {
                                                        FFAppState().update(() {
                                                          FFAppState()
                                                                  .currentHyperbook =
                                                              listViewHyperbooksRecord
                                                                  .reference;
                                                        });
                                                        print(
                                                            '(N62)$listViewHyperbooksRecord');
                                                        context.pushNamed(
                                                          'hyperbook_edit',
                                                          queryParameters:
                                                              <String, String?>{
                                                            'hyperbook':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .reference,
                                                              ParamType
                                                                  .DocumentReference,
                                                            ),
                                                            'hyperbookTitle':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .title,
                                                              ParamType.String,
                                                            ),
                                                            'hyperbookBlurb':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .blurb,
                                                              ParamType.String,
                                                            ),
                                                            'hyperbookType':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .type,
                                                              ParamType.int,
                                                            ),
                                                            'requresReaderApproval':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .requiresReaderApproval,
                                                              ParamType.String,
                                                            ),
                                                            'visibility':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .visibility,
                                                              ParamType.String,
                                                            ),
                                                            'startChapter':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .startChapter,
                                                              ParamType
                                                                  .DocumentReference,
                                                            ),
                                                            'collaboratorPriviledges':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .collabratorPriviledges,
                                                              ParamType.String,
                                                            ),
                                                            'requiresWriterApproval':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .requiresWriterApproval,
                                                              ParamType.String,
                                                            ),
                                                            'moderator':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .moderator,
                                                              ParamType
                                                                  .DocumentReference,
                                                            ),
                                                          }.withoutNulls,
                                                        );
                                                      },
                                                    )
                                                  : Container(),
                                              canUserReadHyperbook(
                                                      currentUserDocument,
                                                      currentReadReferences,
                                                      listViewHyperbooksRecord)
                                                  ? FlutterFlowIconButton(
                                                      key: infoCount == 1
                                                          ? intro!.keys[5]
                                                          : UniqueKey(),
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderRadius: 0.0,
                                                      borderWidth: 1.0,
                                                      buttonSize: 40.0,
                                                      icon: const Icon(
                                                        FFIcons.kshare,
                                                        color:
                                                            Color(0xD5000000),
                                                        size: 30.0,
                                                      ),
                                                      onPressed: () async {
                                                        FFAppState().update(() {
                                                          FFAppState()
                                                                  .currentHyperbook =
                                                              listViewHyperbooksRecord
                                                                  .reference;
                                                        });

                                                        context.pushNamed(
                                                          'map_display',
                                                          queryParameters:
                                                              <String, String?>{
                                                            'hyperbook':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .reference,
                                                              ParamType
                                                                  .DocumentReference,
                                                            ),
                                                            'hyperbookTitle':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .title,
                                                              ParamType.String,
                                                            ),
                                                          }.withoutNulls,
                                                        );
                                                      },
                                                    )
                                                  : Container(),
                                              canUserReadHyperbook(
                                                      currentUserDocument,
                                                      currentReadReferences,
                                                      listViewHyperbooksRecord)
                                                  ? FlutterFlowIconButton(
                                                      key: infoCount == 1
                                                          ? intro!.keys[6]
                                                          : UniqueKey(),
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderRadius: 0.0,
                                                      borderWidth: 1.0,
                                                      buttonSize: 40.0,
                                                      icon: const Icon(
                                                        FFIcons.kclipboard,
                                                        color:
                                                            Color(0xD5000000),
                                                        size: 30.0,
                                                      ),
                                                      onPressed: () async {
                                                        FFAppState().update(() {
                                                          FFAppState()
                                                                  .currentHyperbook =
                                                              listViewHyperbooksRecord
                                                                  .reference;
                                                        });

                                                        context.pushNamed(
                                                          'chapter_display',
                                                          queryParameters:
                                                              <String, String?>{
                                                            'hyperbook':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .reference,
                                                              ParamType
                                                                  .DocumentReference,
                                                            ),
                                                            'hyperbookTitle':
                                                                serializeParam(
                                                              listViewHyperbooksRecord
                                                                  .title,
                                                              ParamType.String,
                                                            ),
                                                          }.withoutNulls,
                                                        );
                                                      },
                                                    )
                                                  : Container(),
                                              iAmModerator
                                                  ? FlutterFlowIconButton(
                                                      key: infoCount == 1
                                                          ? intro!.keys[7]
                                                          : UniqueKey(),
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderRadius: 0.0,
                                                      borderWidth: 1.0,
                                                      buttonSize: 40.0,
                                                      icon: const Icon(
                                                        Icons.delete,
                                                        color:
                                                            Color(0xD5000000),
                                                        size: 30.0,
                                                      ),
                                                      onPressed: () async {
                                                        final bool
                                                            confirmDialogResponse =
                                                            await showDialog<
                                                                    bool>(
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (BuildContext
                                                                          alertDialogContext) {
                                                                    return AlertDialog(
                                                                      title: const Text(
                                                                          'Delete Hyperbook?'),
                                                                      actions: <Widget>[
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                              alertDialogContext,
                                                                              false),
                                                                          child:
                                                                              const Text('Cancel'),
                                                                        ),
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                              alertDialogContext,
                                                                              true),
                                                                          child:
                                                                              const Text('Confirm'),
                                                                        ),
                                                                      ],
                                                                    );
                                                                  },
                                                                ) ??
                                                                false;
                                                        if (confirmDialogResponse) {
                                                          await listViewHyperbooksRecord
                                                              .reference
                                                              .delete();
                                                        }
                                                      },
                                                    ) : Container(),
                                              canUserRequestHyperbook(
                                                      currentUserDocument,
                                                      currentReadReferences,
                                                      listViewHyperbooksRecord)
                                                  ? FlutterFlowIconButton(
                                                      key: infoCount == 1
                                                          ? intro!.keys[8]
                                                          : UniqueKey(),
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderRadius: 0.0,
                                                      borderWidth: 1.0,
                                                      buttonSize: 40.0,
                                                      icon: const Icon(
                                                        FFIcons.kbookReader,
                                                        color:
                                                            Color(0xD5000000),
                                                        size: 30.0,
                                                      ),
                                                      onPressed: () async {
                                                        bool
                                                            confirmDialogResponse =
                                                            await showDialog<
                                                                    bool>(
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (BuildContext
                                                                          alertDialogContext) {
                                                                    return AlertDialog(
                                                                      title: const Text(
                                                                          'Request Read or Write Approval?'),
                                                                      content:
                                                                          const Text(
                                                                              'Request moderator to approve access'),
                                                                      actions: <Widget>[
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                              alertDialogContext,
                                                                              false),
                                                                          child:
                                                                              const Text('Write'),
                                                                        ),
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                              alertDialogContext,
                                                                              true),
                                                                          child:
                                                                              const Text('Read'),
                                                                        ),
                                                                      ],
                                                                    );
                                                                  },
                                                                ) ??
                                                                false;
                                                        if (confirmDialogResponse) {
                                                          confirmDialogResponse =
                                                              await showDialog<
                                                                      bool>(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (BuildContext
                                                                            alertDialogContext) {
                                                                      return AlertDialog(
                                                                        title: const Text(
                                                                            'Request Read Approval'),
                                                                        actions: <Widget>[
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, false),
                                                                            child:
                                                                                const Text('Cancel'),
                                                                          ),
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, true),
                                                                            child:
                                                                                const Text('Confirm'),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    },
                                                                  ) ??
                                                                  false;
                                                          if (confirmDialogResponse) {
                                                            await updateConnectedUsers(
                                                              listViewHyperbooksRecord
                                                                  .reference,
                                                              true,
                                                            );
                                                          }
                                                        } else {
                                                          confirmDialogResponse =
                                                              await showDialog<
                                                                      bool>(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (BuildContext
                                                                            alertDialogContext) {
                                                                      return AlertDialog(
                                                                        title: const Text(
                                                                            'Requsest Write approval'),
                                                                        content:
                                                                            const Text('?'),
                                                                        actions: <Widget>[
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, false),
                                                                            child:
                                                                                const Text('Cancel'),
                                                                          ),
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, true),
                                                                            child:
                                                                                const Text('Confirm'),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    },
                                                                  ) ??
                                                                  false;
                                                          if (confirmDialogResponse) {
                                                            await updateConnectedUsers(
                                                              listViewHyperbooksRecord
                                                                  .reference,
                                                              false,
                                                            );
                                                          }
                                                        }
                                                      },
                                                    )
                                                  : Container(),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                              //  } else {
                              //    return Container();
                              //  }
                              },
                            );
                          },
                        ),
                      ),
                    if (FFAppState().filterByModerator)
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: StreamBuilder<List<HyperbooksRecord>>(
                          stream: queryHyperbooksRecord(
                            queryBuilder: (Query<Object?> hyperbooksRecord) =>
                                hyperbooksRecord.where('moderator',
                                    isEqualTo: FFAppState().chosenModerator),
                            limit: 100,
                          ),
                          builder: (BuildContext context,
                              AsyncSnapshot<List<HyperbooksRecord>> snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 50.0,
                                  height: 50.0,
                                  child: SpinKitFadingCircle(
                                    color: FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                              );
                            }
                            final List<HyperbooksRecord>
                                listViewHyperbooksRecordList = snapshot.data!;
                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemCount: listViewHyperbooksRecordList.length,
                              itemBuilder:
                                  (BuildContext context, int listViewIndex) {
                                final HyperbooksRecord
                                    listViewHyperbooksRecord =
                                    listViewHyperbooksRecordList[listViewIndex];

                                return Material(
                                  color: Colors.transparent,
                                  elevation: 5.0,
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height: 110.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x33000000),
                                          offset: Offset(0.0, 2.0),
                                        )
                                      ],
                                      border: Border.all(
                                        width: 2.0,
                                      ),
                                    ),
                                    child: Column(
                                      children: <Widget>[
                                        Row(
                                          children: <Widget>[
                                            Text(
                                              'Title: ',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium,
                                            ),
                                            Text(
                                              listViewHyperbooksRecord.title,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium,
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: <Widget>[
                                            Text(
                                              'Blurb: ',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium,
                                            ),
                                            Text(
                                              listViewHyperbooksRecord.blurb,
                                              maxLines: 4,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium,
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: <Widget>[
                                            Text(
                                              'Moderator: ',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium,
                                            ),
                                            SizedBox(
                                              width: 200.0,
                                              height: 20.0,
                                              child: custom_widgets
                                                  .DisplayHyperbookModerator(
                                                width: 200.0,
                                                height: 20.0,
                                                moderator:
                                                    listViewHyperbooksRecord
                                                        .moderator,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: <Widget>[
                                            FlutterFlowIconButton(
                                              borderColor: Colors.transparent,
                                              borderRadius: 30.0,
                                              borderWidth: 1.0,
                                              buttonSize: 40.0,
                                              icon: const Icon(
                                                Icons.edit,
                                                color: Color(0xD5000000),
                                                size: 30.0,
                                              ),
                                              onPressed: () async {
                                                FFAppState().update(() {
                                                  FFAppState()
                                                          .currentHyperbook =
                                                      listViewHyperbooksRecord
                                                          .reference;
                                                });
                                                print(
                                                    '(N280)€0FFAppState().currentHyperbook');
                                                context.pushNamed(
                                                  'hyperbook_edit',
                                                  queryParameters:
                                                      <String, String?>{
                                                    'hyperbook': serializeParam(
                                                      listViewHyperbooksRecord
                                                          .reference,
                                                      ParamType
                                                          .DocumentReference,
                                                    ),
                                                    'hyperbookTitle':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .title,
                                                      ParamType.String,
                                                    ),
                                                    'hyperbookBlurb':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .blurb,
                                                      ParamType.String,
                                                    ),
                                                    'hyperbookType':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .type,
                                                      ParamType.int,
                                                    ),
                                                    'requresReaderApproval':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .requiresReaderApproval,
                                                      ParamType.String,
                                                    ),
                                                    'requiresWriterApproval':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .requiresWriterApproval,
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
                                              buttonSize: 40.0,
                                              icon: const FaIcon(
                                                FontAwesomeIcons.networkWired,
                                                color: Color(0xD5000000),
                                                size: 30.0,
                                              ),
                                              onPressed: () async {
                                                FFAppState().update(() {
                                                  FFAppState()
                                                          .currentHyperbook =
                                                      listViewHyperbooksRecord
                                                          .reference;
                                                });

                                                context.pushNamed(
                                                  'map_display',
                                                  queryParameters:
                                                      <String, String?>{
                                                    'hyperbook': serializeParam(
                                                      listViewHyperbooksRecord
                                                          .reference,
                                                      ParamType
                                                          .DocumentReference,
                                                    ),
                                                    'hyperbookTitle':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .title,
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
                                              buttonSize: 40.0,
                                              icon: const Icon(
                                                Icons.assignment,
                                                color: Color(0xD5000000),
                                                size: 30.0,
                                              ),
                                              onPressed: () async {
                                                FFAppState().update(() {
                                                  FFAppState()
                                                          .currentHyperbook =
                                                      listViewHyperbooksRecord
                                                          .reference;
                                                });

                                                context.pushNamed(
                                                  'chapter_display',
                                                  queryParameters:
                                                      <String, String?>{
                                                    'hyperbook': serializeParam(
                                                      listViewHyperbooksRecord
                                                          .reference,
                                                      ParamType
                                                          .DocumentReference,
                                                    ),
                                                    'hyperbookTitle':
                                                        serializeParam(
                                                      listViewHyperbooksRecord
                                                          .title,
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
                                              buttonSize: 40.0,
                                              icon: const Icon(
                                                Icons.delete,
                                                color: Color(0xD5000000),
                                                size: 30.0,
                                              ),
                                              onPressed: () async {
                                                final bool
                                                    confirmDialogResponse =
                                                    await showDialog<bool>(
                                                          context: context,
                                                          builder: (BuildContext
                                                              alertDialogContext) {
                                                            return AlertDialog(
                                                              title: const Text(
                                                                  'Delete Hyperbook?'),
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
                                                  await listViewHyperbooksRecord
                                                      .reference
                                                      .delete();
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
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
          ),
        ));
  }
}
