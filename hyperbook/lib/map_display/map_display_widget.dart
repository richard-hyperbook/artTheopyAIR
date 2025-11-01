import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// import '/auth/firebase_auth/auth_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'map_display_model.dart';
import 'package:hyperbook/appwrite_interface.dart';
// import 'package:hyperbook/custom_code/widgets/draw_map.dart';
import 'package:hyperbook/custom_code/widgets/draw_map3.dart';
import '/custom_code/widgets/appwrite_realtime_subscribe.dart';

export 'map_display_model.dart';

class MapDisplayWidget extends StatefulWidget {
  const MapDisplayWidget({
    super.key,
    this.hyperbook,
    this.hyperbookTitle,
    this.moderator,
    this.startChapter,
    this.hyperbookBlurb,

  });

  final DocumentReference? hyperbook;
  final String? hyperbookTitle;
  final DocumentReference? moderator;
  final DocumentReference? startChapter;
  final String? hyperbookBlurb;

  @override
  _MapDisplayWidgetState createState() => _MapDisplayWidgetState();
}

class _MapDisplayWidgetState extends State<MapDisplayWidget> {
  late MapDisplayModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void externalSetState() {

    //>print('(MD1)');
    if (context != null) {
      if (context.mounted) {
        //>print('(MD2)');
        setState(() {});
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MapDisplayModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
    if (!drawMapPageChapterAppIsSubscribed) {
      chapterSubscribe(externalSetState);
      readReferenceSubscribe(externalSetState);
      //>print('(R10I)${chapterReadPageChapterAppIsSubscribed}');
      drawMapPageChapterAppIsSubscribed = true;
      drawMapPageReadReferenceAppIsSubscribed = true;
    }
  }

  @override
  void dispose() {
    _model.dispose();
    if (drawMapPageChapterAppIsSubscribed) {
      chapterChapterSubscription!.close();
      chapterReadReferenceSubscription!.close();
      drawMapPageChapterAppIsSubscribed = false;
      drawMapPageReadReferenceAppIsSubscribed = false;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    chapterHasBeenEdited = true;
    context.watch<FFAppState>();
    //>print('<LD50>${localDB.getWorkingChapterIndex()}');
    //# //>print('(N1100)${widget.hyperbookTitle}****${widget.hyperbook}&&&&${currentUser}');
    //# //>print('(N1100)${widget.hyperbookTitle}****${widget.hyperbook!.path}&&&&${currentUser!.displayName}');
    DocumentReference? hyperbook = localDB.getWorkingHyperbook().reference;//#widget.hyperbook;
    String hyperbookTitle = '';
    if(localDB.getWorkingHyperbook().title != null){
      hyperbookTitle = localDB.getWorkingHyperbook().title!;
    }
    String hyperbookBlurb = '';
    if(localDB.getWorkingHyperbook().blurb != null){
      hyperbookBlurb = localDB.getWorkingHyperbook().blurb!;
    }
    if (hyperbook == null){
      /*#//>print('(SU1)${cachedHyperbookList.length}');
      for(int i = 0; i < cachedHyperbookList.length; i++){
        //>print('(SU2)${cachedHyperbookList[i].hyperbook!.title}');
        if (cachedHyperbookList[i].hyperbook!.title == 'Hyperbook Tutorial'){
          hyperbook = cachedHyperbookList[i].hyperbook!.reference!;
          hyperbookTitle =  cachedHyperbookList[i].hyperbook!.title!;

          //>print('(SU3)${cachedHyperbookList[i].hyperbook!.reference!.path}');
          break;
        }
      }*/
      localDB.setTutorialAsWorkingHyperbook();
    }
    // setCachedHyperbookAndChapterListNotAsync(hyperbook!);
    //>print('(SU4)${currentUser}++++${hyperbook}****${hyperbookTitle}');
    //>print('(SU5)${currentUser!.reference!.path}<<<<${hyperbook!.path}');
    return DrawMap3(
      width: MediaQuery
          .sizeOf(context)
          .width * 1.0,
      height: MediaQuery
          .sizeOf(context)
          .height * 1.0,
      user: currentUser!.reference,
      hyperbook: hyperbook,
      isIntroductionMap: false,
      hyperbookTitle: hyperbookTitle,
      hyperbookBlurb: hyperbookBlurb,

    );
  }
}

    /*for(int i = 0; i < currentCachedConnectedUsers.length; i++){
      //>print('(MS10)${i}++++${currentCachedConnectedUsers[i].displayName}____${currentCachedConnectedUsers[i].reference!.path}');
    }
    return Title(
        title: 'map_display',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: *//*Scaffold(
          key: scaffoldKey,
          backgroundColor: const Color(0xFFF5F5F5),

          body:*//* SafeArea(
            child: Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: MediaQuery.sizeOf(context).height * 0.9,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  if (widget.hyperbook != functions.returnNull())
                     // SizedBox(
                     //    width: MediaQuery.sizeOf(context).width * 1.0,
                     //    height: MediaQuery.sizeOf(context).height * 0.95,
                     //    child:
                        DrawMap2(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: MediaQuery.sizeOf(context).height * 0.95,
                          user: currentUser!.reference,
                          hyperbook: widget.hyperbook!,
                          isIntroductionMap: false,
                          hyperbookTitle: widget.hyperbookTitle,

                        )*//*custom_widgets.GetChapters(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: MediaQuery.sizeOf(context).height * 0.95,
                          drawMapWhenComplete: true,
                          hyperbook: widget.hyperbook,
                          user: DocumentReference(path: loggedInUser!.$id), //currentUserReference,
                          hyperbookTitle: widget.hyperbookTitle,
                          editHtmlWhenComplete: false,
                          body: ' ',
                          chapter: FFAppState().currentChapter,
                          chapterTitle: ' ',
                          isIntroductionMap: false,
                          moderator: widget.moderator,
                        )*//*,
                  //                    )


                  Container(
                    width: 100.0,
                    height: 100.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          50.0, 50.0, 50.0, 50.0),
                      child: SelectionArea(
                          child: Text(
                        'Please choose Hyperbook to display',
                        style: FlutterFlowTheme.of(context).headlineMedium,
                      )),
                    ),
                  ),
                ],
              ),
            ),
          ),
    *///    )
 /*   );
  }
}
*/