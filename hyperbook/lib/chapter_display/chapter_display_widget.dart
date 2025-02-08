import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import 'chapter_display_model.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter_intro/flutter_intro.dart';
import 'package:hyperbook/custom_code/widgets/permissions.dart';
import 'package:hyperbook/custom_code/widgets/toast.dart';
import 'package:hyperbook/app_state.dart';

export 'chapter_display_model.dart';

class ChapterDisplayWidget extends StatefulWidget {
  const ChapterDisplayWidget({
    super.key,
    this.hyperbook,
    this.hyperbookTitle,
  });

  final DocumentReference? hyperbook;
  final String? hyperbookTitle;

  @override
  _ChapterDisplayWidgetState createState() => _ChapterDisplayWidgetState();
}

class _ChapterDisplayWidgetState extends State<ChapterDisplayWidget> {
  late ChapterDisplayModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Intro? intro;
  _ChapterDisplayWidgetState() {
    print('(XI3)');
    intro = Intro(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      stepCount: 6,
      maskClosable: true,
      widgetBuilder: StepWidgetBuilder.useDefaultTheme(
        texts: [
          '\nClick to see hyperbook map',
          'Chapter title',
          'Chapter author',
          'Edit chapter',
          'Read chapter',
          'Delete chapter',
        ],
        buttonTextBuilder: (currPage, totalPage) {
          print('(XI1)${currPage}%${totalPage}');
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
    _model = createModel(context, () => ChapterDisplayModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  List<ChaptersRecord> listViewChaptersRecordList = [];
  int infoCount = 0;
  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    setVisibleHyperbookAndChapterList(widget.hyperbook!);
    return Title(
        title: 'chapter_display',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: const Color(0xFFF5F5F5),
          appBar: AppBar(
            leading: BackButton(color: Colors.white),
            backgroundColor: FlutterFlowTheme.of(context).primary,
            title: Text(
              'Chapters of ${widget.hyperbookTitle}',
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    fontFamily: 'Rubik',
                    color: Colors.white,
                    fontSize: 22.0,
                  ),
            ),
            actions: <Widget>[
              SizedBox(
                width: 40,
                height: 40,
                child: FlutterFlowIconButton(
                  key: intro!.keys[0],
                  tooltipMessage: 'Go to hyperbook map',
                  borderColor: FlutterFlowTheme.of(context).primaryBtnText,
                  borderRadius: 30,
                  borderWidth: 1,
                  buttonSize: 60,
                  icon: Icon(
                    FFIcons.kshare,
                    color: FlutterFlowTheme.of(context).cultured,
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
                          widget.hyperbookTitle,
                          ParamType.String,
                        ),
                      }.withoutNulls,
                    );
                  },
                ),
              ),
              InkWell(
                onTap: () async {
                  print('(XI5)${intro!.stepCount}');
                  intro!.start(context);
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                  ),
                  StreamBuilder<List<ChaptersRecord>>(
                    stream: queryChaptersRecord(
                      parent: FFAppState().currentHyperbook,
                    ),
                    builder: (BuildContext context,
                        AsyncSnapshot<List<ChaptersRecord>> snapshot) {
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
                      /*final List<ChaptersRecord>*/ listViewChaptersRecordList =
                          snapshot.data!;
                      return
                        Expanded(
                          flex: 1,
                          child: ListView.builder(
                          physics: BouncingScrollPhysics(),
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: listViewChaptersRecordList.length,
                          itemBuilder:
                              (BuildContext context, int listViewIndex) {
                            final ChaptersRecord listViewChaptersRecord =
                                listViewChaptersRecordList[listViewIndex];
                            infoCount++;
                            return Material(
                              color: Colors.transparent,
                              elevation: 5.0,
                              child: Container(
                                margin: EdgeInsets.all(5),
                                padding: EdgeInsets.all(5),
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 80.0,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5)),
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
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: <Widget>[
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        key: infoCount == 1
                                            ? intro!.keys[1]
                                            : UniqueKey(),
                                        children: <Widget>[
                                          Text(
                                            'Title: ',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium,
                                          ),
                                          Text(
                                            listViewChaptersRecord.title,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        key: infoCount == 1
                                            ? intro!.keys[2]
                                            : UniqueKey(),
                                        children: <Widget>[
                                          Text(
                                            'Author: ',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium,
                                          ),
                                          SizedBox(
                                            width: 150.0,
                                            height: 20.0,
                                            child: custom_widgets
                                                .DisplayChapterAuthor(
                                              width: 150.0,
                                              height: 20.0,
                                              author:
                                                  currentUserReference, //?????
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                const AlignmentDirectional(
                                                    0.0, -0.05),
                                            child: canUserWriteChapter(
                                              user: currentUserReference,
                                              visibleHyperbook:
                                                  currentVisibleHyperbook,
                                              chapter: listViewChaptersRecord
                                                  .reference,
                                              chapterAuthor:
                                                  listViewChaptersRecord.author,
                                              chapterXCoord:
                                                  listViewChaptersRecord.xCoord,
                                              chapterYCoord:
                                                  listViewChaptersRecord.yCoord,
                                            )
                                                ? FlutterFlowIconButton(
                                                    key: infoCount == 1
                                                        ? intro!.keys[3]
                                                        : UniqueKey(),
                                                    tooltipMessage:
                                                        'Edit this chapter',
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 30.0,
                                                    borderWidth: 1.0,
                                                    buttonSize: 40.0,
                                                    icon: const Icon(
                                                      FFIcons.kedit1,
                                                      color: Color(0xD5000000),
                                                      size: 30.0,
                                                    ),
                                                    onPressed: () async {
                                                      FFAppState().update(() {
                                                        FFAppState()
                                                                .currentChapter =
                                                            listViewChaptersRecord
                                                                .reference;
                                                      });
                                                      FFAppState().update(() {
                                                        FFAppState()
                                                                .currentChapterTitle =
                                                            listViewChaptersRecord
                                                                .title;
                                                      });
                                                      print(
                                                          '(N1104)${widget.hyperbookTitle}');
                                                      context.pushNamed(
                                                        'chapterEdit',
                                                        queryParameters:
                                                            <String, String?>{
                                                          'chapter':
                                                              serializeParam(
                                                            listViewChaptersRecord
                                                                .reference,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                          'title':
                                                              serializeParam(
                                                            listViewChaptersRecord
                                                                .title,
                                                            ParamType.String,
                                                          ),
                                                          'body':
                                                              serializeParam(
                                                            listViewChaptersRecord
                                                                .body,
                                                            ParamType.String,
                                                          ),
                                                          'hyperbookTitle':
                                                              serializeParam(
                                                            widget
                                                                .hyperbookTitle,
                                                            ParamType.String,
                                                          ),
                                                          'hyperbook':
                                                              serializeParam(
                                                            widget.hyperbook,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                          'user':
                                                              serializeParam(
                                                            currentUserReference,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    },
                                                  )
                                                : Container(),
                                          ),
                                          canUserReadChapter(
                                            user: currentUserReference,
                                            visibleHyperbook:
                                                currentVisibleHyperbook,
                                            chapter: listViewChaptersRecord
                                                .reference,
                                            chapterAuthor:
                                                listViewChaptersRecord.author,
                                            chapterXCoord:
                                                listViewChaptersRecord.xCoord,
                                            chapterYCoord:
                                                listViewChaptersRecord.yCoord,
                                          )
                                              ? SizedBox(
                                                  key: infoCount == 1
                                                      ? intro!.keys[4]
                                                      : UniqueKey(),
                                                  width: 40.0,
                                                  height: 40.0,
                                                  child: custom_widgets
                                                      .IconButtonChapterRead(
                                                    width: 40.0,
                                                    height: 40.0,
                                                    hyperbookTitle:
                                                        widget.hyperbookTitle,
                                                    chapterTitle:
                                                        listViewChaptersRecord
                                                            .title,
                                                    body: listViewChaptersRecord
                                                        .body,
                                                    hyperbook: widget.hyperbook,
                                                    chapter:
                                                        listViewChaptersRecord
                                                            .reference,
                                                    user: currentUserReference,
                                                  ),
                                                )
                                              : Container(),
                                          canUserDeleteChapter(
                                            user: currentUserReference,
                                            visibleHyperbook:
                                                currentVisibleHyperbook,
                                            chapter: listViewChaptersRecord!
                                                .reference!,
                                            chapterAuthor:
                                                listViewChaptersRecord.author,
                                            chapterXCoord:
                                                listViewChaptersRecord.xCoord,
                                            chapterYCoord:
                                                listViewChaptersRecord.yCoord,
                                          )
                                              ? FlutterFlowIconButton(
                                                  key: infoCount == 1
                                                      ? intro!.keys[5]
                                                      : UniqueKey(),
                                                  tooltipMessage:
                                                      'Delete chapter',
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderRadius: 30.0,
                                                  borderWidth: 1.0,
                                                  buttonSize: 40.0,
                                                  icon: const Icon(
                                                    Icons.delete,
                                                    color: Color(0xD5000000),
                                                    size: 30.0,
                                                  ),
                                                  onPressed: () async {
                                                    if (currentVisibleHyperbook!
                                                            .hyperbook!
                                                            .startChapter ==
                                                        listViewChaptersRecord
                                                            .reference) {
                                                      toast(
                                                          context!,
                                                          'Deleting start chapter not allowed',
                                                          ToastKind.warning);
                                                      return;
                                                    }
                                                    final bool
                                                        confirmDialogResponse =
                                                        await showDialog<bool>(
                                                              context: context,
                                                              builder: (BuildContext
                                                                  alertDialogContext) {
                                                                return AlertDialog(
                                                                  title: const Text(
                                                                      'Delete chapter?'),
                                                                  content:
                                                                      const Text(
                                                                          ' '),
                                                                  actions: <Widget>[
                                                                    TextButton(
                                                                      onPressed: () => Navigator.pop(
                                                                          alertDialogContext,
                                                                          false),
                                                                      child: const Text(
                                                                          'Cancel'),
                                                                    ),
                                                                    TextButton(
                                                                      onPressed: () => Navigator.pop(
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
                                                      await listViewChaptersRecord
                                                          .reference
                                                          .delete();
                                                    }
                                                  },
                                                )
                                              : Container(),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                                                ),
                        );
                    },
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
