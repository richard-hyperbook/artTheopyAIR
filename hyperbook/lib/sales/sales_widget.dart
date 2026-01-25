import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// import '/auth/firebase_auth/auth_util.dart';
// import '/backend/backend.dart';
// import '/backend/firebase_storage/storage.dart';
import '../localDB.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'sales_model.dart';
import 'package:hyperbook/appwrite_interface.dart';
import 'package:appwrite/models.dart' as models;
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:hyperbook/conditional.dart';
export 'sales_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

import '/../custom_code/widgets/toast.dart';
import 'package:hyperbook/map_display/map_display_widget.dart';
import 'package:hyperbook/hyperbook_edit/hyperbook_edit_widget.dart';
import 'package:hyperbook/chapter_display/chapter_display_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';

class SalesWidget extends StatefulWidget {
  const SalesWidget({super.key});

  @override
  _SalesWidgetState createState() => _SalesWidgetState();
}

class _SalesWidgetState extends State<SalesWidget> {
  late SalesModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SalesModel());

    _model.textController ??=
        TextEditingController(text: currentUserDisplayName);

   /* _controller = VideoPlayerController.asset(
        // 'assets/videos/bee.mp4',
        'assets/videos/woodland1.mov')
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
*/
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        // 'https://tin.syi.mybluehost.me/images/woodland7.mp4',
        'https://fra.cloud.appwrite.io/v1/storage/buckets/6976480a000f753c7f66/files/69764845002270220aa0/view?project=696ddda6001b28f2352e&mode=admin',
      ),
    )
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });


    _controller.setLooping(true);
    _controller.play();

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const kItemMargin = 20;
    const double kSection1Height = 700;
    const double kPanelTop = 70;
    const double kPanelWidthProportion = 0.9;
    final double kPanelWidth =
        MediaQuery.sizeOf(context).width * kPanelWidthProportion;
    const double kPanelHeight = kSection1Height * 0.7;
    final double kPanelLeft =
        ((1.0 - kPanelWidthProportion) / 2) * MediaQuery.sizeOf(context).width;
    final double kBlurbLeft = kPanelLeft + kItemMargin;
    final double kBlurbTop = kPanelTop + kItemMargin;
    final double kBlurbWidth = 600;
    final double kBlurbHeight = kPanelHeight - kItemMargin;
    final TextStyle kPanelTextStyle =
        FlutterFlowTheme.of(context).headlineSmall.override(
              fontFamily: 'Rubik',
              color: Colors.black,

            );
    final double kLogoWidth = 130;
    final double kLogoHeight = 130;
    final double kLogoLeft = kPanelLeft + kPanelWidth - kItemMargin - kItemMargin - kLogoWidth;
    final double kLogoTop = kBlurbTop;
    final double kMapWidth = 200;
    final double kMapHeight = 200;
    final double kMapLeft = kBlurbLeft;
    final double kMapTop = 400;

    context.watch<FFAppState>();
    return Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.black,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              _controller.value.isPlaying
                  ? _controller.pause()
                  : _controller.play();
            });
          },
          child: Icon(
            _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
          ),
        ),
        appBar: AppBar(
          leading: BackButton(color: Colors.white),
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Text(
            'Hyperbook App',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Rubik',
                  color: Colors.white,
                  fontSize: 22.0,
                ),
          ),
          actions: [
            GestureDetector(
              onTap: () async {
                //# await loadCachedChaptersReadReferencesCachedHyperbookIndex(
                //#     hyperbook: tutorialHyperbook, user: currentUser);
                localDB.setTutorialAsWorkingHyperbook();
                toast(context, 'Please wait while Hyperbook Tutorial loads',
                    ToastKind.success);

                localDB.setTutorialAsWorkingHyperbook();
                Navigator.push(
                    context,
                    PageTransition(
                      type: kStandardPageTransitionType,
                      duration: kStandardTransitionTime,
                      reverseDuration: kStandardReverseTransitionTime,
                      child: MapDisplayWidget(),
                    ));
              },
              child: SvgPicture.asset(
                'assets/images/hyperbooklogosvg10.svg',
                width: 40,
                height: 40,
              ),
            ),
          ],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: kSection1Height,
                  child: Stack(children: [
                    Positioned(
                        left: 0,
                        top: 0,
                        child: SingleChildScrollView(
                          physics: ScrollPhysics(),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 0.99,
                            height: MediaQuery.sizeOf(context).height * 0.99,
                            child: _controller.value.isInitialized
                                ? AspectRatio(
                                    aspectRatio: _controller.value.aspectRatio,
                                    child: VideoPlayer(_controller),
                                  )
                                : Container(),
                          ),
                        )),
                    Positioned(
                      left: kPanelLeft,
                      top: kPanelTop,
                      child: Container(
                        width: kPanelWidth,
                        height: kPanelHeight,
                        color: Colors.white.withAlpha(128),
                      ),
                    ),
                    Positioned(
                      left: kLogoLeft,
                      top: kLogoTop,
                      child: SvgPicture.asset(
                        'assets/images/hyperbooklogosvg10.svg',
                        width: kLogoWidth,
                        height: kLogoHeight,
                      ),
                    ),
                    Positioned(
                      left: kBlurbLeft,
                      top: kBlurbTop,
                      child: Container(
                        width: kBlurbWidth,
                        height: kBlurbHeight,
                        child: Text(
                         // 'A hyperbook is a document that is not constrained to a linear or hierarchical structure.  The creative process can be individual or collaborative, the Hyperbook App supplies all that is needed to ensure that the writing and reading of hyperbooks is productive and intuitive.',
                         'A hyperbook is an online document composed of chapters.  In contrast to most electronic documents, it is not organised as either as a linear stream, nor as a hierarchy (with sections, subsections, etc.). Rather, the chapters of a hyperbook appear a as a network where each chapter is represented as a node (usually a small square) and the connections between chapters are shown as arrows.',
                          style: kPanelTextStyle,
                        ),
                      ),
                    ),

                    Positioned(
                      left: kMapLeft,
                      top: kMapTop,
                      child: Image.network(
                       // 'assets/images/Map4.png',
                       //  'https://tin.syi.mybluehost.me/images/Map4.png',
                        'https://fra.cloud.appwrite.io/v1/storage/buckets/69764619000a02b4adae/files/6976464200277abd2680/view?project=696ddda6001b28f2352e&mode=admin',
                        width: kMapWidth,
                        height: kMapHeight,
                      ),
                    ),


                  ])),
              Container(height: 500, color: Colors.amber),
            ],
          ),
        ));
  }
}
