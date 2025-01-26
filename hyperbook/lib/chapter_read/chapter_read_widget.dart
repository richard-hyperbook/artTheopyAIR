import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/custom_code/widgets/button_change_chapter_state.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chapter_read_model.dart';

export 'chapter_read_model.dart';
import 'package:flutter_intro/flutter_intro.dart';

class ChapterReadWidget extends StatefulWidget {
  const ChapterReadWidget({
    super.key,
    this.chapter,
    this.title,
    this.body,
    this.hyperbookTitle,
    this.hyperbook,
    this.chapterState,
    this.chosenColors,
    this.chapterReaderIndex,
    this.readReference,
  });

  final DocumentReference? chapter;
  final String? title;
  final String? body;
  final String? hyperbookTitle;
  final DocumentReference? hyperbook;
  final int? chapterState;
  final List<Color>? chosenColors;
  final int? chapterReaderIndex;
  final DocumentReference? readReference;

  @override
  _ChapterReadWidgetState createState() => _ChapterReadWidgetState();
}

class _ChapterReadWidgetState extends State<ChapterReadWidget> {
  late ChapterReadModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Intro? intro;
  _ChapterReadWidgetState() {
    print('(XI3)');
    intro = Intro(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      stepCount: 9,
      maskClosable: true,
      widgetBuilder: StepWidgetBuilder.useDefaultTheme(
        texts: [
          '\nClick to see hyperbook map',
          '\nClick to edit this chapter',
          "\nClick to change chapter state to 'Not visited'",
          "\nClick to change chapter state to 'Visited'",
          "\nClick to change chapter state to 'Partially read'",
          "\nClick to change chapter state to 'Fully read'",
          "\nClick to change chapter state to 'Highlighted'",
          "\nClick to change chapter state to 'Deprecated'",
          "\nClick to post comment on this chapter",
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
    _model = createModel(context, () => ChapterReadModel());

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
    if (widget.chapterState == 0 /*Not seen*/) {
      changeChapterState(
        context,
        widget.chapter,
        widget.hyperbook,
        widget.readReference,
        currentUserDocument?.reference,
        1,
        /*Visited*/
        false,
        false,
      );
    }

    int infoCount = 0;

    return Title(
        title: 'chapterRead',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(_model.unfocusNode),
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              leading: BackButton(color: Colors.white),
              backgroundColor: FlutterFlowTheme.of(context).primary,
              // automaticallyImplyLeading: false,
              title: AutoSizeText(
                'Hyperbook: ${widget.hyperbookTitle}'.maybeHandleOverflow(
                  maxChars: 45,
                  replacement: '…',
                ),
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Rubik',
                      color: Colors.white,
                      fontSize: 22.0,
                    ),
              ),
              actions: <Widget>[
                FlutterFlowIconButton(
                  key: intro!.keys[0],
                  tooltipMessage: 'Go to see hyperbook map',
                  borderColor: FlutterFlowTheme.of(context).primaryBtnText,
                  borderRadius: 30.0,
                  borderWidth: 2.0,
                  buttonSize: 60.0,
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
                FlutterFlowIconButton(
                  key: intro!.keys[1],
                  tooltipMessage: 'Edit this chapter',
                  borderColor: FlutterFlowTheme.of(context).primaryBtnText,
                  borderRadius: 30.0,
                  borderWidth: 2.0,
                  buttonSize: 60.0,
                  icon: Icon(
                    FFIcons.kedit1,
                    color: FlutterFlowTheme.of(context).cultured,
                    size: 30.0,
                  ),
                  onPressed: () async {
                    context.pushNamed(
                      'chapterEdit',
                      queryParameters: <String, String?>{
                        'chapter': serializeParam(
                          widget.chapter,
                          ParamType.DocumentReference,
                        ),
                        'title': serializeParam(
                          widget.title,
                          ParamType.String,
                        ),
                        'body': serializeParam(
                          widget.body,
                          ParamType.String,
                        ),
                        'hyperbook': serializeParam(
                          widget.hyperbook,
                          ParamType.DocumentReference,
                        ),
                        'user': serializeParam(
                          currentUserReference,
                          ParamType.DocumentReference,
                        ),
                      }.withoutNulls,
                    );
                  },
                ),
                Container(
                  width: 130.0,
                  height: 100.0,
                  constraints: const BoxConstraints(
                    maxWidth: 20.0,
                  ),
                  decoration: const BoxDecoration(),
                ),
                SizedBox(
                  key: intro!.keys[2],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonChangeChapterState(
                    width: 40.0,
                    height: 40.0,
                    newState: 0,
                    buttonLabel: 'Not visited',
                    buttonIcon: const Icon(
                      FFIcons.keyeClosed,
                      size: 30.0,
                    ),
                    readReference: widget.readReference,
                    chapter: widget.chapter,
                    user: currentUserReference,
                    hyperbook: widget.hyperbook,
                    customIconString: ' ',
                    tooltipMessage: 'Not visited',
                  ),
                ),
                SizedBox(
                  key: intro!.keys[3],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonChangeChapterState(
                    width: 40.0,
                    height: 40.0,
                    newState: 1,
                    buttonLabel: 'Visited',
                    buttonIcon: const Icon(
                      FFIcons.kprogressOne,
                      size: 30.0,
                    ),
                    hyperbook: widget.hyperbook,
                    readReference: widget.readReference,
                    chapter: widget.chapter,
                    user: currentUserReference,
                    customIconString: ' ',
                    tooltipMessage: 'Visited',
                  ),
                ),
                SizedBox(
                  key: intro!.keys[4],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonChangeChapterState(
                    width: 40.0,
                    height: 40.0,
                    newState: 2,
                    buttonLabel: 'Partially read',
                    buttonIcon: const Icon(
                      FFIcons.kprogressTwo,
                      size: 30.0,
                    ),
                    hyperbook: widget.hyperbook,
                    readReference: widget.readReference,
                    chapter: widget.chapter,
                    user: currentUserReference,
                    customIconString: ' ',
                    tooltipMessage: 'Partially read',
                  ),
                ),
                SizedBox(
                  key: intro!.keys[5],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonChangeChapterState(
                    width: 40.0,
                    height: 40.0,
                    newState: 3,
                    buttonLabel: 'Fully read',
                    buttonIcon: const Icon(
                      FFIcons.kprogressFull,
                      size: 30.0,
                    ),
                    hyperbook: widget.hyperbook,
                    readReference: widget.readReference,
                    chapter: widget.chapter,
                    user: currentUserReference,
                    customIconString: ' ',
                    tooltipMessage: 'Fully read',
                  ),
                ),
                SizedBox(
                  key: intro!.keys[6],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonChangeChapterState(
                    width: 40.0,
                    height: 40.0,
                    newState: 4,
                    buttonLabel: 'Highlighted',
                    buttonIcon: const Icon(
                      FFIcons.khighlighter,
                      size: 30.0,
                    ),
                    hyperbook: widget.hyperbook,
                    readReference: widget.readReference,
                    chapter: widget.chapter,
                    user: currentUserReference,
                    customIconString: ' ',
                    tooltipMessage: 'Highlighted',
                  ),
                ),
                SizedBox(
                  key: intro!.keys[7],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonChangeChapterState(
                    width: 40.0,
                    height: 40.0,
                    newState: 5,
                    buttonLabel: 'Depreciated',
                    buttonIcon: const Icon(
                      FFIcons.kthumbsDown,
                      size: 30.0,
                      color: Colors.white,
                    ),
                    hyperbook: widget.hyperbook,
                    readReference: widget.readReference,
                    chapter: widget.chapter,
                    user: currentUserReference,
                    customIconString: ' ',
                    tooltipMessage: 'Depreciated',
                  ),
                ),
                SizedBox(width: 15),
                SizedBox(
                  key: intro!.keys[8],
                  width: 40.0,
                  height: 40.0,
                  child: custom_widgets.ButtonCreateChapterWithLinkTitle(
                    tooltipMessage: 'Post comment on this chapter',
                    width: 40.0,
                    height: 40.0,
                    body: widget.body,
                    hyperbook: widget.hyperbook,
                    chapter: widget.chapter,
                    icon: const Icon(
                      FFIcons.kdocNew,
                      color: Colors.white,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () async {
                    //  print('(XI5)${intro!.stepCount}');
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
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 50.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: Row(
                        children: <Widget>[
                          Text(
                            'Chapter: ',
                            style: FlutterFlowTheme.of(context).headlineMedium,
                          ),
                          Text(
                            widget.title!,
                            style: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .override(
                                  fontFamily: 'Rubik',
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          20.0, 0.0, 20.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: MediaQuery.sizeOf(context).height * 0.9,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: MediaQuery.sizeOf(context).height * 0.9,
                          child: custom_widgets.DisplayChapterHtml(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: MediaQuery.sizeOf(context).height * 0.9,
                            body: widget.body,
                            hyperbook: widget.hyperbook,
                            user: currentUserReference,
                          ),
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
