//import 'dart:js_interop';
import 'dart:math';
import 'package:flutter/material.dart';
// import 'package:html_editor_enhanced/utils/utils.dart';
import 'package:http/http.dart';

// import '/backend/backend.dart';
import '../../localDB.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:hyperbook/flutter_flow/flutter_flow_theme.dart';

///import 'flutter_flow_widgets.dart';
import 'package:number_inc_dec/number_inc_dec.dart';
import 'package:hyperbook/appwrite_interface.dart';
import '../../chapter_read/chapter_read_widget.dart';
import 'package:arrow_pad/arrow_pad.dart';
import 'permissions.dart';
import 'package:infinity_view/infinity_view.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

///import 'flutter_flow_icon_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hyperbook/custom_code/widgets/appwrite_realtime_subscribe.dart';
import 'package:dotted_border/dotted_border.dart';
import '../../custom_code/widgets/toast.dart';
import '../../menu.dart';
import '/custom_code/widgets/button_change_chapter_state.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:hyperbook/login/login_widget.dart';
import 'package:hyperbook/hyperbook_display//hyperbook_display_widget.dart';
import 'package:hyperbook/chapter_display/chapter_display_widget.dart';
import 'package:hyperbook/chapter_edit/chapter_edit_widget.dart';
import 'package:hyperbook/map_display/map_display_widget.dart';

///import 'package:gap/gap.dart';

GlobalKey _keyScreen = GlobalKey();
// double _nodeSize = kDefaultNodeSize;
bool _nodeSizeHasChanged = false;
bool isDrawingMap = false;
int? _itemNumberToGoForward;
BuildContext? _mapPageContext;

enum SampleItem { itemOne, itemTwo, itemThree }

class Link {
  Link({this.start, this.end});
  final int? start;
  final int? end;
}

List<Link> links = <Link>[];

bool _enableTranslation = false;
bool _showMapControls = false;
double screenWidth = 1000;

// @JsonSerializable()
/*
class DocumentReference {
  String? path;
  DocumentReference({this.path = '0'});
// factory DocumentReference.fromJson(Map<String, dynamic> json) =>
//     _$DocumentReferenceFromJson(json);
// Map<String, dynamic> toJson() => _$DocumentReferenceToJson(this);
}
*/
/*

class Chapter {
  String? title;
  String? body;
  double? xCoord;
  double? yCoord;
  DocumentReference? reference;
  int? readStateIndex;
  double originalXCoord = 0;
  double originalYCoord = 0;
  Chapter({
    required this.title,
    required this.body,
    required this.xCoord,
    required this.yCoord,
    required this.reference,
    required this.readStateIndex,
  });
}

*/
/*
List<Chapter> currentChapterList = [
  Chapter(
    title: 'Introduction',
    body: '''
    <h3>This is a hyperbook.</h3>
    A hyperbook is an ebook composed of chapters, where the chapters are arranged neither as a simple list
    nor a a hierachy (with sections, sub-sections, etc.).  A hyperbook's chapters are an inconnected network; the links
    between chapters indicate the logical connections between the contents of the chapters, just like the
    hyperlinks connecting websites on the Internet.  The Hyperbook App automtically draws a map like this for each hyperbook,
    with chapters represented by boxes, and links shown as arrows.
    <a href="#How to read a hyperbook" target="_blank" style="background-color:black;color:white;padding:2px;
    border:2px solid grey;border-radius:5px">Click here to discover how to read a hyperbook</a>
    ''',
    xCoord: 40.0,
    yCoord: 140.0,
    reference: DocumentReference(path: 'Introduction'),
    readStateIndex: kNotVisitedIndex,
  ),
  Chapter(
    title: 'How to read a hyperbook',
    body:'''
“Begin at the beginning," the King said, very gravely, "and go on till you come to the end: then stop.” (Lewis Carroll, <i>Alice in Wonderland</i>)
For many books, like <i>Alice in Wonderland</i>, that is sound advice.  However, some books are more meaningful when read by following links from one chapter to another.
In hyperbooks, the links appear like <a href="#Chapter Colours"
target="_blank" style="background-color:black;color:white;padding:2px;
border:2px solid grey;border-radius:5px">this</a> in the text, and as arrows in the map.  Click <a href="#Chapter Colours" target="_blank" style="background-color:black;color:white;padding:2px;
border:2px solid grey;border-radius:5px">here</a> to read more about following links and how the colours of chapters change, or click <a href="#Re-arranging the map" target="_blank" style="background-color:black;color:white;padding:2px;
border:2px solid grey;border-radius:5px">here</a> to learn about re-arranging the map.
<p>
Also, you can double-click any chapter to read it.
    ''',

    xCoord: 340.0,
    yCoord: 140.0,
    reference: DocumentReference(path: 'How to read a hyperbook'),
    readStateIndex: kNotVisitedIndex,
  ),
  Chapter(
    title: 'Chapter Colours',
    body:'''
    <p>In a normal book, we mark the place where we have read to by inserting a
    slip of paper as a bookmark.&nbsp; E-book readers often have a digital
    equivalent.&nbsp; With hyperbooks, as there is no defined reading order,
    the app keeps track for you by changing the colour of each chapter to
    reflect its state as you read it. These are the states that a
    chapter can be in:
    <div style="background-color:white; text-align: left;"><p>
    <span style="font-family: 'material-icons';height:100px;">visibility_off</span><font color="#9e9e9e"> not seen</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">battery_0_bar</span><font color="#8bc34a"> visited</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">battery_3_bar</span><font color="#00bcd4"> partially read</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">battery_full</span><font color="#673ab7"> fully read</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">highlight</span><font color="#ffc107"> highlighted</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">thumb_down</span><font color="#ff9e80"> depreciated (i.e. not of interest)</font></p><p>
    <p><a href="#Choosing your colour palette" target="_blank" style="background-color:black;color:white;padding:2px;border:2px solid grey;border-radius:5px">Choosing your colour palette</a>
    <a href="#Changing the state of a chapter" target="_blank" style="background-color:black;color:white;padding:2px;border:2px solid grey;border-radius:5px">
    Changing the state of a chapter</a>
    <a href="#684a6749835905780600" target="_blank"style="background-color:black;color:white;padding:2px;border:2px solid grey;border-radius:5px">Comment by AA Milne: Comment 1</a>
     </div>
    ''',
    xCoord: 440.0,
    yCoord: 240.0,
    reference: DocumentReference(path: 'Chapter Colours'),
    readStateIndex: kNotVisitedIndex,
  ),
  Chapter(
    title: 'Re-arranging the map',
    body:'''

    ''',
    xCoord: 250.0,
    yCoord: 400.0,
    reference: DocumentReference(path: 'Re-arranging the map'),
    readStateIndex: kNotVisitedIndex,
  ),
  Chapter(
    title: 'Choosing your colour palette',
    body:'''
    <p>You can choose the colours used to represent the states that chapters
    can be in.&nbsp; To do this, click on <i>profile</i> at the bottom of most
    pages. Click on <i>Edit profile</i>, you will see this list - click on each
    icon in turn to choose a colour.</p><p>
    <div style="background-color:white; text-align: left;"><p>
    <span style="font-family: 'material-icons';height:100px;"><font size="5">visibility_off</font>&nbsp;</span>
    <font color="#9e9e9e">not seen</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">
    <font size="5">battery_0_bar</font></span>&nbsp;<font color="#8bc34a">visited</font></p><p>
    <span style="font-family: 'material-icons';height:100px;"><font size="5">battery_3_bar</font></span>&nbsp;<font color="#00bcd4">partially read</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">battery_full</span>&nbsp;<font color="#673ab7">fully read</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">highlight</span><font color="#ffc107">&nbsp;highlighted</font></p><p>
    <span style="font-family: 'material-icons';height:100px;">thumb_down</span>&nbsp;<font color="#ff9e80">depreciated</font>
    </p><p> <a href="#" target="_blank" style="background-color:black;color:white;padding:2px;border:2px solid grey;border-radius:5px">title</a><br></p>
    </div>
    ''',
    xCoord: 340.0,
    yCoord: 500.0,
    reference: DocumentReference(path: 'Choosing your colour palette'),
    readStateIndex: kNotVisitedIndex,
  ),
  Chapter(
    title: 'Changing the state of a chapter',
    body:'''
    The Hyperbook App gives each chapter a colour that shows the attention
    you have given to that chapter.  Colour
    changes sometimes happen automatically, for example, when you visit a
    chapter for the first time.  Other colour changes are under your control,
    for example, if you click the <b>highlight</b> icon
    <span style="font-family: 'material-icons';height:100px;">highlight</span>
     at the top of a chapter, the chapter's colour will change to indicate
     that you wish to return to it later.
     <p>
     It is recommended that you click the <b>partially read</b> icon
     <span style="font-family: 'material-icons';height:100px;"><font size="5">battery_3_bar</font></span>
      when you start reading each chapter; and that you click the
      <b>fully read</b> icon
       <span style="font-family: 'material-icons';height:100px;">battery_full</span>
       when you finish reading.  The <b>depreciated</b> icon can be clicked
       to indicate that you are unlikely to want to return to this chapter.




    ''',
    xCoord: 600.0,
    yCoord: 240.0,
    reference: DocumentReference(path: 'Changing the state of a chapter'),
    readStateIndex: kNotVisitedIndex,
  ),

];
*/

void Function(VoidCallback)? _pageSetState;

class DrawMap3 extends StatefulWidget {
  const DrawMap3({
    super.key,
    this.width,
    this.height,
    this.user,
    this.hyperbook,
    this.isIntroductionMap,
    required this.hyperbookTitle,
    required this.hyperbookBlurb,
  });

  final double? width;
  final double? height;
  final DocumentReference? user;
  final DocumentReference? hyperbook;
  final bool? isIntroductionMap;
  final String? hyperbookTitle;
  final String? hyperbookBlurb;

  @override
  _DrawMapState3 createState() => _DrawMapState3();
}

// List<ChaptersRecord> chapterDocs = [];

//SharedPreferences? globalSharedPrefs;
List<ItemModel>? items;
TransformationController _transformationController = TransformationController();
TextEditingController _numberInputTextController = TextEditingController();
int _previousDaysToHighlight = 0;
double xOffset = 0.0;
double yOffset = 0.0;
// int hightlightChapterIndex = 0;
const int kUserLevelNotLoggedIn = 0;
const int kUserLevelFree = 1;
const int kUserLevelPro = 2;
const int kUserLevelSupervisor = 99;

const double kAbbBarButtonSize = 40;
const double kArrowPadSize = 80;
const double mapShiftIncrement = 15.0;
// const double kDefaultNodeSize = 40.0;

const String kGuestUserDisplayName = 'Guest';

const kConectedUserNodeSizePrefLabel = 'conectedUserNodeSize';
const kConectedUserXCoordPrefLabel = 'xCoord';
const kConectedUserYCoordPrefLabel = 'yCoord';
const kConectedUserReadStateIndexPrefLabel = 'readStateIndex';

Color primary = Colors.blueGrey;
Color secondary = Colors.yellow;
Color accent1 = Colors.green;
Color accent2 = Colors.red;

const double kPhonewWidthThreashold = 650;
// const double kIntroductionChapterXCoord = 50.1;
// const double kIntroductionChapterYCoord = 100.2;
// const double kMinRandomXCoord = 20;
// const double kMinRandomYCoord = 20;
// const double kMaxRandomXCoord = 300;
// const double kMaxRandomYCoord = 300;
const double zoomChangeMultiplyer = 1.1;
const double kDefaultNodeWidth = 350;
const double kXFocus = 100;
const double kYFocus = 100;

const int kNotVisitedIndex = 0;
const int kVisitedIndex = 1;
const int kPartiallyReadIndex = 2;
const int kFullyReadIndex = 3;
const int kHighlightedIndex = 4;
const int kDepreciatedIndex = 5;
const String kNotVisitedString = 'Not visited';
const String kVisitedString = 'Visited';
const String kPartiallyReadString = 'Partially read';
const String kFullyReadString = 'Fully Read';
const String kHighlightedString = 'Highlighted';
const String kDepreciatedString = 'Depreciated';
const String kAwaitingApprovalString = 'Awaiting approval';
const double kScreenPadding = 20;
const double kButtonHeight = 22;
const FFButtonOptions kButtonOptions = FFButtonOptions(height: kButtonHeight);
const double kBoxSizeWidthFactor = 40.0; //50.0;
const double kBoxSizeHeightFactor = 40.0; //20.0;
double _collapsedBoxWidth = 75.0;
double _collapsedBoxHeight = 75.0;
const double kMinBoxWidth = 300.0;
const double kMinBoxHeight = 200.0;
const double kButtonBoxWidth = 160;
const double kButtonBoxHeight = kButtonHeight * 6;

const kStandardDuration = Duration(milliseconds: 500);

final List<Color> readStateColors = [
  Color.lerp(Colors.grey, Colors.white, 0.9)!,
  Color.lerp(Colors.green, Colors.white, 0.7)!,
  Color.lerp(Colors.blue, Colors.white, 0.7)!,
  Colors.blue,
  Colors.amber,
  Color.lerp(Colors.brown, Colors.orange, 0.3)!,
];

double nodeSize = 40;
// DocumentReference chapterClicked = DocumentReference(path: '');

class _DrawMapState3 extends State<DrawMap3> with TickerProviderStateMixin {
  bool areChaptersLoaded = false;

  TextEditingController numberInputTextController = TextEditingController();
  TextEditingController zoomTextController = TextEditingController();
  TextEditingController nodeSizeTextController = TextEditingController();
  HyperbooksRecord? thisHyperbook;
  List<AnimationController> _controllers = [];
  //# int? _currentCachedHyperbookIndex;
  //# HyperbooksRecord? _currentHyperbooksRecord;

  @override
  void initState() {
    super.initState();
    //setuptUserList(context);
    _mapPageContext = context;
    thisHyperbook = getHyperbookRecordFromCache(hyperbook: widget.hyperbook);

    _enableTranslation = true;
    items = <ItemModel>[];
    _previousDaysToHighlight = 0;
    print('(NW1)${items!.length}');

    populateChapters();
    areChaptersLoaded = false;
    _pageSetState = setState;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('(AB1)${/*chapterClicked.path*/ localDB.getWorkingChapter()}');
      if ((localDB.getWorkingChapter() != null) &&
          (localDB.getWorkingChapter()!.reference!.path != '')) {
        for (int i = 0; i < items!.length; i++) {
          if (items![i].chapter!.path ==
              localDB.getWorkingChapter()!.reference!.path) {
            print(
                '(AB2)${localDB.getWorkingChapter()!.reference!.path}____${i}++++${items![i].title}');
            items![i].animationController!.forward();
            break;
          }
        }
      }
    });
  }

  @override
  void dispose() {
    for (int i = 0;
        i <
            localDB
                .getWorkingReadReferenceList() /*#currentCachedReadReferenceList*/
                .length;
        i++) {
      if (i < _controllers.length) {
        _controllers[i].dispose();
      }
    }
    print('(WC100A)${localDB.getWorkingReadReferenceList().length}');
    super.dispose();
    // chapterClicked = DocumentReference(path: '');
    localDB.setWorkingChapter(null);
  }

  void updateNumber(int value) {
    //%//>//>print('(N2100)${_previousDaysToHighlight}&&&&${value}');
    _previousDaysToHighlight = value;
  }

  String arrowPadValue = '';

  Widget insertArrowPad(Function externalSetState) {
    if (_showMapControls) {
      primary = Colors.blueGrey;
      FlutterFlowTheme.of(context).primary;
      secondary = Colors.blueGrey;
      FlutterFlowTheme.of(context).secondary;
      accent1 = Colors.blueGrey;
      FlutterFlowTheme.of(context).accent1;
      accent2 = Colors.blueGrey;
      FlutterFlowTheme.of(context).accent2;
      return Tooltip(
        message: 'Click arrows to move map',
        child: ArrowPad(
          padding: const EdgeInsets.all(8.0),
          height: kArrowPadSize,
          width: kArrowPadSize,
          iconColor: Colors.white,
          innerColor: primary,
          outerColor: secondary,
          splashColor: accent1,
          hoverColor: accent2,
          clickTrigger: ClickTrigger.onTapUp,
          onPressed: (direction) {
            xOffset = 0;
            yOffset = 0;
            switch (direction) {
              case PressDirection.up:
                {
                  yOffset = -mapShiftIncrement;
                  break;
                }
                ;
              case PressDirection.right:
                {
                  xOffset = mapShiftIncrement;
                  break;
                }
                ;
              case PressDirection.down:
                {
                  yOffset = mapShiftIncrement;
                  break;
                }
                ;
              case PressDirection.left:
                {
                  xOffset = -mapShiftIncrement;
                  break;
                }
                ;
              default:
                {
                  break;
                }
            }
            // //>//>print('(AP1)${xOffset}:${yOffset}');
            for (int i = 0; i < items!.length; i++) {
              items![i] = items![i].copyWithNewOffset(
                Offset(
                  items![i].offset!.dx + xOffset,
                  items![i].offset!.dy + yOffset,
                ),
              );
            }
            externalSetState(() {});
          },
        ),
      );
    } else {
      return Container();
    }
  }

  Widget insertZoomControl(Function externalSetState) {
    if (_showMapControls) {
      final centerX = screenWidth * 0.5;
      final centerY = MediaQuery.sizeOf(context).height * 0.5;

      actionZoomChange(int value) {
        double changeMulipyer = zoomChangeMultiplyer;
        if (value < 0) {
          changeMulipyer = 1.0 / zoomChangeMultiplyer;
        }
        //>//>print('(AP20)${value}++++$changeMulipyer}');
        for (int i = 0; i < items!.length; i++) {
          items![i] = items![i].copyWithNewOffset(
            Offset(
              (items![i].offset!.dx - centerX) * changeMulipyer + centerX,
              (items![i].offset!.dy - centerY) * changeMulipyer + centerY,
            ),
          );
        }
        externalSetState(() {});
      }

      return SizedBox(
        width: 80,
        height: 60,
        child: Container(
          width: 100,
          child: Tooltip(
            message: 'Click to zoom map',
            child: NumberInputPrefabbed.directionalButtons(
              initialValue: 0,
              onIncrement: (value) {
                //>//>print('(AP21inc)');
                actionZoomChange(1);
              },
              onDecrement: (value) {
                //>//>print('(AP21Adec');
                actionZoomChange(-1);
              },
              isInt: true,
              scaleHeight: 0.8,
              controller: zoomTextController,
              style: TextStyle(fontSize: 0.1),
            ),
          ),
        ),
      );
    } else {
      return Container();
    }
  }

  Widget insertRecentIdentifyControl() {
    return Container(
      width: 400,
      height: 60,
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Changes more  '),
              Text('recent than '),
            ],
          ),
          SizedBox(
              width: 90,
              height: 60,
              child: Container(
                width: 100,
                child: Tooltip(
                  message: 'Set number of days past to identify',
                  child: NumberInputPrefabbed.directionalButtons(
                    initialValue: _previousDaysToHighlight,
                    onChanged: (value) {
                      updateNumber(value.toInt());
                    },
                    onIncrement: (value) {
                      updateNumber(value.toInt());
                    },
                    onDecrement: (value) {
                      updateNumber(value.toInt());
                    },
                    isInt: true,
                    scaleHeight: 0.8,
                    controller: numberInputTextController,
                  ),
                ),
              )),
          Text(' days'),
        ],
      ),
    );
  }

  void setNodeSize(int intNodeSize) async {
    //# setCachedConnectedUsersList(widget.hyperbook!);
    //# int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    /*#currentCachedConnectedUsers[connectedUserIndex!].nodeSize =
        intNodeSize.toDouble();*/
    await localDB.updateConnectedUser(
      cp: kAttConnectedUserNodeSize,
      value: intNodeSize.toDouble(),
      contextualSetState: setState,
    );
    nodeSize = intNodeSize.toDouble();
    _nodeSizeHasChanged = true;
  }

  Widget insertNodeSizeControl() {
    //#setCachedConnectedUsersList(widget.hyperbook!);
    //# int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    // nodeSize = currentCachedConnectedUsers[connectedUserIndex!].nodeSize!;
    // //>//>print('(PR20)${connectedUserIndex}****${currentCachedConnectedUsers[connectedUserIndex!].reference!.path}____${nodeSize}');
    return Container(
      width: 400,
      height: 60,
      child: Row(
        children: [
          Text('Size of nodes  '),
          SizedBox(
            width: 90,
            child: NumberInputPrefabbed.directionalButtons(
              fractionDigits: 0,
              initialValue: localDB.getWorkingConnectedUser()!.nodeSize!,
              onChanged: (value) {
                setNodeSize(value.toInt());
              },
              onIncrement: (value) {
                setNodeSize(value.toInt());
              },
              onDecrement: (value) {
                //>//>print('(N3910)${value}');
                setNodeSize(value.toInt());
              },
              isInt: true,
              // scaleHeight: 0.8,
              // scaleWidth: 2.0,
              controller: nodeSizeTextController,
            ),
          ),
        ],
      ),
    );
  }

  Widget insertMapSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: FFButtonWidget(
        tooltipMessage: 'Click to save the current layout of the map',
        onPressed: () async {
          await mapSave();
          context.pop();
        },
        text: 'Save',
        options: FFButtonOptions(
          width: kMapPreferenceButtonWidth,
          height: 40.0,
          padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Rubik',
                color: Colors.white,
                fontSize: 12.0,
              ),
          elevation: 0.0,
          borderSide: const BorderSide(
            color: Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  Future<void> mapSave() async {
    // await chapterChapterSubscription!.close();
    // await chapterReadReferenceSubscription!.close();
    // print(
    //     '(MM1)${chapterChapterSubscription!.channels.length}++++${chapterReadReferenceSubscription!.channels.length}');
    isDrawingMap = true;
    await readReferenceUnsubscribe();
    await chapterUnsubscribe();
    DocumentReference? moderator = thisHyperbook!.moderator;
    print(
        '(MM3)${items!.length}&&&&${items![0].offset!.dx}>>>>${localDB.getWorkingReadReferenceList().length}');
    for (int i = 0; i < items!.length; i++) {
      items![i] = items![i].copyWithNewOffset(Offset(
          items![i].offset!.dx /*+ xOffset*/,
          items![i].offset!.dy /*+ yOffset*/));
      for (ReadReferencesRecord rr in localDB.getWorkingReadReferenceList()) {
        //>//>print('(N299A)${rr.reference!.path}%%%%%%${items![i].chapter!.path}');
        if (rr.chapter!.path == items![i].chapter!.path) {
          print(
              '(N299B)${currentUser!.userLevel}!!!!${rr.reference!.path}%%%%%%${items![i].chapterState}****${rr.readStateIndex}');
          if (currentUser!.userLevel != kUserLevelNotLoggedIn) {
            double? oldX = rr.xCoord;
            double diffX = (items![i].offset!.dx - oldX!).abs();
            double? oldY = rr.yCoord;
            double diffY = (items![i].offset!.dy - oldY!).abs();
            //>//>print('(SM1)${items![i].offset!.dx}++++${oldX}####${diffX}');
            if ((diffX > kMapNodeMoveMinChange) ||
                (diffY >
                    kMapNodeMoveMinChange) /*|| (rr.readStateIndex != items![i].)*/) {
              print(
                  '(SM2A)${i}++++${diffX}####${diffY}____${rr.readStateIndex}');
              await localDB.updateReadReference(
                readReferenceIndex:
                    localDB.getReadReferenceIndex(rr.reference!),
                rp: kAttrReadReferenceXCoord,
                value: items![i].offset!.dx,
              );
              await localDB.updateReadReference(
                readReferenceIndex:
                    localDB.getReadReferenceIndex(rr.reference!),
                rp: kAttrReadReferenceYCoord,
                value: items![i].offset!.dy,
              );
              await localDB.updateReadReference(
                readReferenceIndex:
                    localDB.getReadReferenceIndex(rr.reference!),
                rp: kAttrReadReferenceReadStateIndex,
                value: rr.readStateIndex,
                contextualSetState: setState,
              );
              /*#await updateDocument(
                  collection: readReferencesRef,
                  document: rr.reference,
                  data: {
                    'xCoord': items![i].offset!.dx,
                    'yCoord': items![i].offset!.dy,
                    'readStateIndex': rr.readStateIndex,
                  });*/
              if (widget.user!.path == moderator!.path) {
                await localDB.updateChapter(
                  chapterIndex: localDB.getReadReferenceIndex(rr.reference!),
                  cp: kAttChapterXCoord,
                  value: items![i].offset!.dx,
                  contextualSetState: setState,
                );
                await localDB.updateChapter(
                  chapterIndex: localDB.getReadReferenceIndex(rr.reference!),
                  cp: kAttChapterYCoord,
                  value: items![i].offset!.dy,
                  contextualSetState: setState,
                );
                /*#await updateDocument(
                    collection: chaptersRef,
                    document: items![i].chapter!,
                    data: {
                      'xCoord': items![i].offset!.dx,
                      'yCoord': items![i].offset!.dy,
                    });*/
              }
            }
          } else {
            globalSharedPrefs!.setDouble(
                rr.reference!.path! + '.' + kConectedUserXCoordPrefLabel,
                items![i].offset!.dx);
            globalSharedPrefs!.setDouble(
                rr.reference!.path! + '.' + kConectedUserYCoordPrefLabel,
                items![i].offset!.dy);
            globalSharedPrefs!.setInt(
                rr.reference!.path! +
                    '.' +
                    kConectedUserReadStateIndexPrefLabel,
                items![i].chapterState!);
            //>//>print('(N300A)${i}++++${items![i].chapterState!}');
          }
          //>//>print('(N300B)${rr}');
        }

        // //>//>print('(N30X)${widget.user}++++${moderator}');
      }
    }

    // int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    //  //>//>print('(N3900C)${_nodeSizeHasChanged}££££${currentCachedConnectedUsers[connectedUserIndex!].nodeSize}&&&&${connectedUserIndex}++++${currentCachedConnectedUsers[connectedUserIndex!].reference!.path}');
    DocumentReference connectedUser;
    if (/*#currentCachedConnectedUsers[connectedUserIndex!]*/ localDB
            .getWorkingConnectedUser() !=
        null) {
      _nodeSizeHasChanged = false;
      if (currentUser!.userLevel != kUserLevelNotLoggedIn) {
        await localDB.updateConnectedUser(
          connectedUserIndex: localDB.getConnectedUserIndex(connectedUsersRef),
          cp: kAttConnectedUserNodeSize,
          value: localDB.getWorkingConnectedUser()!.nodeSize,
          contextualSetState: setState,
        );
        /*#await updateDocument(
          collection: connectedUsersRef,
          document: localDB.getWorkingConnectedUser().reference,
          data: {
            'nodeSize':
            localDB.getWorkingConnectedUser().nodeSize,
          },
        );*/
      } else {
        globalSharedPrefs!.setDouble(
            widget.hyperbook!.path! + '.' + kConectedUserNodeSizePrefLabel,
            localDB.getWorkingConnectedUser()!.nodeSize!);
      }
    }
    isDrawingMap = false;
    toast(context, 'Map saved', ToastKind.success);
    setState(() {});
  }

  Widget insertMapCancelButton() {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: FFButtonWidget(
        onPressed: () async {
          setState(() {});
          context.pop();
        },
        text: 'Cancel',
        options: FFButtonOptions(
          width: kMapPreferenceButtonWidth,
          height: 40.0,
          padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Rubik',
                color: Colors.white,
                fontSize: 12.0,
              ),
          elevation: 0.0,
          borderSide: const BorderSide(
            color: Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  Widget insertShowMapControls(BuildContext context, Function localSetState) {
    return SizedBox(
      width: 250,
      child: CheckboxListTile(
        contentPadding: EdgeInsets.all(0),
        title: Text('Show map controls'),
        isError: false,
        tristate: false,
        value: _showMapControls,
        onChanged: (bool? value) {
          localSetState(() {
            _showMapControls = value!;
          });
          localSetState(() {});
          context.pop();
        },
      ),
    );
  }

  Widget insertResetMap(Function localSetState) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: FFButtonWidget(
        onPressed: () async {
          for (int i = 0; i < items!.length; i++) {
            // print(
            //     '(RM1)${items![i].offset!.dx}++++${items![i].offset!.dy}====${currentCachedChapterList[i].xCoord}????${currentCachedChapterList[i].yCoord}');
            items![i] = items![i].copyWithNewOffset(Offset(
              localDB.getWorkingChapterList()[i].xCoord!,
              localDB.getWorkingChapterList()[i].yCoord!,
            ));
          }
          setState(() {});
          context.pop();
        },
        text: 'Reset map',
        options: FFButtonOptions(
          width: kMapPreferenceButtonWidth,
          height: 40.0,
          padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Rubik',
                color: Colors.white,
                fontSize: 12.0,
              ),
          elevation: 0.0,
          borderSide: const BorderSide(
            color: Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  Widget insertAllInScreen() {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: FFButtonWidget(
        text: 'All on screen',
        onPressed: () async {
          for (int i = 0; i < items!.length; i++) {
            if (items![i].offset!.dx < 0) {
              items![i] = items![i].copyWithNewOffset(
                Offset(kScreenPadding, items![i].offset!.dy),
              );
            }
            if (items![i].offset!.dx > screenWidth) {
              items![i] = items![i].copyWithNewOffset(
                Offset(
                  screenWidth - kScreenPadding,
                  items![i].offset!.dy,
                ),
              );
            }
            if (items![i].offset!.dy < 0) {
              items![i] = items![i].copyWithNewOffset(
                Offset(items![i].offset!.dx, kScreenPadding),
              );
            }
            if (items![i].offset!.dy > MediaQuery.sizeOf(context).height) {
              items![i] = items![i].copyWithNewOffset(
                Offset(
                  items![i].offset!.dx,
                  MediaQuery.sizeOf(context).height - kScreenPadding,
                ),
              );
            }
          }
          // populateChapters();
          setState(() {});
          context.pop();
        },
        options: FFButtonOptions(
          width: kMapPreferenceButtonWidth,
          height: 40.0,
          padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Rubik',
                color: Colors.white,
                fontSize: 12.0,
              ),
          elevation: 0.0,
          borderSide: const BorderSide(
            color: Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  Widget makeScreen() {
    //>//>print('(RA1A)${0}');
    // for (int i = 0; i < currentCachedConnectedUsers.length; i++) {
    // print(
    //     '(MS3)${i}++++${currentCachedConnectedUsers[i].displayName}____${currentCachedConnectedUsers[i].reference!.path}');
    // }
    //populateChapters();
    // setCachedConnectedUsersList(widget.hyperbook!);
    // int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    // //>//>print('(RA1B)${connectedUserIndex}&&&&${_nodeSizeHasChanged}');
    // if (connectedUserIndex == null) {
    //   return Center(child: Text('Hyperbook map not available'));
    // }
    List<Widget> bItems = _buildItems();
    //#setCachedConnectedUsersList(widget.hyperbook!);
    //#int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    // //>//>print('(RA1B)${connectedUserIndex}&&&&${_nodeSizeHasChanged}');
    if (localDB.getWorkingConnectedUser() == null) {
      return Container();
       /* Center(
          child: Text(
        'Hyperbook map not available',
        style: FlutterFlowTheme.of(context).bodySmall.override(
              fontFamily: 'Rubik',
              color: Colors.black,
              // fontSize: 12.0,
            ),*/
      // ));
    }
    if (localDB.getWorkingConnectedUser() == null) {
      if (!_nodeSizeHasChanged) {
        localDB.getWorkingConnectedUser()!.nodeSize = kDefaultNodeSize;
      }
    } else {
      /* if (!_nodeSizeHasChanged) {
            currentCachedConnectedUsers[connectedUserIndex].nodeSize =
            currentCachedConnectedUsers[connectedUserIndex].nodeSize!;
      }*/
    }
    _pageSetState = setState;
    print(
        '(1TQ1B)${_pageSetState}&&&&${localDB.getWorkingConnectedUser()!.nodeSize!}');
    _collapsedBoxWidth = localDB.getWorkingConnectedUser()!.nodeSize!;
    _collapsedBoxHeight =
        localDB.getWorkingConnectedUser()!.nodeSize! + kHeightMapTitle;
    //>//>print('(NS10)${_collapsedBoxWidth}¬¬¬¬${_collapsedBoxHeight}');

    List<Widget> bbItems = _buildItems();
    for (int i = 0; i < bbItems.length; i++) {
      //>//>print('(TQ87)${i};;;;${(bbItems[i] as _Item).title}');
    }
    // HyperbooksRecord _currentHyperbooksRecord = cachedHyperbookList[_currentCachedHyperbookIndex]; cc
    String? hyperbookBlurb =
        localDB.getWorkingHyperbook() /*#_currentHyperbooksRecord!*/ .blurb;
    if (hyperbookBlurb != null) {
      if (hyperbookBlurb.length > kMaxBlurbLengthOnMap) {
        hyperbookBlurb =
            hyperbookBlurb.substring(0, kMaxBlurbLengthOnMap) + '...';
      }
    }

    MenuDetails mapMenuDetails = MenuDetails(menuLabelList: [
      'Minimize all',
      'Save Map',
      'Map settings',
      'Login',
      'Hyperbook list',
      'Chapter list'
    ], menuIconList: [
      kIconMinimizeAll,
      kIconSave,
      kIconSettings,
      kIconLogin,
      kIconHyperbooks,
      kIconList,
    ], menuColorList: [
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
    ], menuTargets: [
      (context) {
        minimizeAll();
      },
      (context) {
        mapSave();
      },
      (context) {
        showMapSettings(context, setState);
      },
      (context) {
        // context.goNamedAuth('login', context.mounted);
        Navigator.push(
            context,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: LoginWidget(),
            ));
      },
      (context) async {
        // context.goNamedAuth('hyperbook_display', context.mounted);
        await localDB.loadLocalDB(user: currentUser!.reference);
        Navigator.push(
            context,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: HyperbookDisplayWidget(),
            ));
      },
      (context) {
        /*#     int currentCachedHyperbookIndex =
            getCurrentCachedHyperbookIndex(hyperbook: widget.hyperbook!)!;
        HyperbooksRecord currentHyperbooksRecord =
            cachedHyperbookList[currentCachedHyperbookIndex].hyperbook!;*/
/*        context.pushNamed(
          'chapter_display',
          queryParameters: <String, String?>{
            'hyperbook': serializeParam(
              widget.hyperbook,
              ParamType.DocumentReference,
            ),
            'hyperbookTitle': serializeParam(
              localDB.getWorkingHyperbook().title,
              ParamType.String,
            ),
            'authorDisplayName': serializeParam(
              localDB.getWorkingHyperbook().moderatorDisplayName,
              ParamType.String,
            ),
          }.withoutNulls,
        );*/
        Navigator.push(
            context,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: const ChapterDisplayWidget(),
            ));
      },
    ]);
    String? message = currentUser!.userMessage;
    bool showMessage = ((message != null) && (message != ''));
    List<String> splitMessage = [];
    if (showMessage) {
      splitMessage = message.split(kMessageSpitCharacter);
      if (message.contains(kMessageSpitCharacter)) {
        int? maxVersionNumberToDisplayMessage = int.tryParse(splitMessage[0]);
        if (maxVersionNumberToDisplayMessage != null) {
          if (versionNumber < maxVersionNumberToDisplayMessage) {
            message = splitMessage[2];
          } else {
            showMessage = false;
            message = '';
          }
        }
      }
    }
    //>//>print('(MU30)${showMessage}++++${message}<<<<${splitMessage}');
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: screenWidth,
          height: MediaQuery.sizeOf(context).height,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              /*          showLogoEtcOnMap
                  ? Positioned(
                      left: 10,
                      top: 10,
                      child: (!_showMapControls)
                          ? Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SvgPicture.asset(
                                    'assets/images/hyperbooklogosvg10.svg',
                                    width: 60,
                                    height: 60,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Hyperbook App',
                                        style: TextStyle(fontSize: 25)),
                                    Text(
                                        'Double-click "Introduction" to get started')
                                  ],
                                ),
                              ],
                            )
                          : Container(),
                    ) : */
              Positioned(
                  left: 15,
                  top: 3,
                  child: Container(
                    // color: Colors.lime,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.hyperbookTitle!,
                            style: TextStyle(
                                fontSize: 25, fontWeight: FontWeight.bold)),
                        Text(''),
                        Text(hyperbookBlurb!),
                      ],
                    ),
                  )),
              CustomPaint(
                size: const Size(double.infinity, double.infinity),
                painter: CurvedPainter(
                    //  links: links,//links.map((item) => item.offset!).toList(),
                    ),
              ),

              Positioned(
                left: screenWidth - 60,
                top: 10,
                child: GestureDetector(
                  onTap: () async {
                    /*#await loadCachedChaptersReadReferencesCachedHyperbookIndex(
                        hyperbook: tutorialHyperbook, user: currentUser);*/
                    await localDB.setTutorialAsWorkingHyperbook();
                    toast(context, 'Please wait while Hyperbook Tutorial loads',
                        ToastKind.success);
                    /*context.pushNamed(
                      'map_display',
                      queryParameters: <String, String?>{
                        'hyperbook': serializeParam(
                          localDB.getWorkingHyperbook().reference,
                          ParamType.DocumentReference,
                        ),
                        'hyperbookTitle': serializeParam(
                          localDB.getWorkingHyperbook().title,
                          ParamType.String,
                        ),
                        'hyperbookBlurb': serializeParam(
                          localDB.getWorkingHyperbook().blurb,
                          ParamType.String,
                        ),
                      }.withoutNulls,
                    );*/
                    Navigator.push(
                        context,
                        PageTransition(
                          type: kStandardPageTransitionType,
                          duration: kStandardTransitionTime,
                          reverseDuration: kStandardReverseTransitionTime,
                          child: const MapDisplayWidget(),
                        ));
                  },
                  child: SvgPicture.asset(
                    'assets/images/hyperbooklogosvg10.svg',
                    width: 40,
                    height: 40,
                  ),
                ),
              ),
              Positioned(
                  left: screenWidth - 100,
                  top: 10,
                  child: insertMenu(context, mapMenuDetails, setState)),
              Positioned(
                  left: screenWidth - 140,
                  top: 10,
                  child: insertOutstandingRequestsButton(context)),
              Positioned(
                left: 0,
                top: MediaQuery.sizeOf(context).height - 120,
                child: insertArrowPad(setState),
              ),
              ...bbItems,
              Positioned(
                left: -50,
                top: MediaQuery.sizeOf(context).height - 160,
                child: insertZoomControl(setState),
              ),

              Positioned(
                  left: 20,
                  top: 20,
                  child: showMessage
                      ? Container(
                          width: 400,
                          height: 350,
                          decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 8.0,
                                  color: Color(0x88000000),
                                  offset: Offset(0.0, 2.0),
                                )
                              ],
                              border: Border.all(width: 1, color: Colors.black),
                              color: Colors.white),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: SizedBox(
                              height: 200,
                              width: 250,
                              child: Column(children: [
                                Text(
                                  'Hyperbook Message',
                                  style: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        fontFamily: 'Rubik',
                                        color: Colors.black,
                                        // fontSize: 12.0,
                                      ),
                                ),
                                SizedBox(height: 20),
                                SingleChildScrollView(
                                  child: Text(
                                    message!,
                                    maxLines: 10,
                                    overflow: TextOverflow.ellipsis,
                                    style: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          fontFamily: 'Rubik',
                                          color: Colors.black,
                                          fontSize: 12.0,
                                        ),
                                  ),
                                ),
                                SizedBox(height: 20),
                                FFButtonWidget(
                                  text: 'Cancel',
                                  onPressed: () {
                                    currentUser!.userMessage = '';
                                    setState(() {});
                                  },
                                  options: kButtonOptions,
                                ),
                                SizedBox(height: 20),
                                FFButtonWidget(
                                  text: 'Acknowledged',
                                  onPressed: () {
                                    currentUser!.userMessage = '';
                                    updateDocument(
                                      collection: usersRef,
                                      document: currentUser!.reference,
                                      data: {kAttrUserUserMessage: ''},
                                    );
                                    toast(context, 'Message Acknowledged',
                                        ToastKind.success);
                                    setState(() {});
                                  },
                                  options: kButtonOptions,
                                ),
                                SizedBox(height: 30),
                              ]),
                            ),
                          ))
                      : Container())

              // Positioned(
              //     left: screenWidth - 60,
              //     top: 20,
              //     child: insertMinimizeAllIconButton()),
            ],
          ),
        ),
      ),
    );
  }

  Widget insertButtonBox() {
    return Container(
      height: kButtonBoxHeight,
      width: kButtonBoxWidth,
      padding: EdgeInsets.all(5),
      color: Colors.lightBlue,
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        runSpacing: 10,
        spacing: 10,
        children: [
          FFButtonWidget(
            text: 'All on screen',
            onPressed: () async {
              for (int i = 0; i < items!.length; i++) {
                if (items![i].offset!.dx < 0) {
                  items![i] = items![i].copyWithNewOffset(
                    Offset(0, items![i].offset!.dy),
                  );
                }
                if (items![i].offset!.dx > screenWidth) {
                  items![i] = items![i].copyWithNewOffset(
                    Offset(
                      screenWidth - kScreenPadding,
                      items![i].offset!.dy,
                    ),
                  );
                }
                if (items![i].offset!.dy < 0) {
                  items![i] = items![i].copyWithNewOffset(
                    Offset(items![i].offset!.dx, 0),
                  );
                }
                if (items![i].offset!.dy > MediaQuery.sizeOf(context).height) {
                  items![i] = items![i].copyWithNewOffset(
                    Offset(
                      items![i].offset!.dx,
                      MediaQuery.sizeOf(context).height - kScreenPadding,
                    ),
                  );
                }
              }
              // populateChapters();
              setState(() {});
            },
            options: kButtonOptions,
          ),
        ],
      ),
    );
  }

/*
  Widget insertMapPreferencesIconButton() {
    return SizedBox(
      width: 40,
      height: 40,
      child: FlutterFlowIconButton(
          tooltipMessage: 'Map preferences',
          borderColor: Colors.black,
          borderRadius: 30,
          borderWidth: 1,
          buttonSize: 60,
          icon: kIconSettings,
          onPressed: () async {
            //%//>//>print('(D10-1)');
         */

  void showMapSettings(BuildContext context, Function externalSetState) {
    showDialog<ChaptersRecord>(
      context: context,
      builder: (context) {
        bool chapterCreateRequested = false;
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
              title: Text('Map Settings'),
              titleTextStyle: TextStyle(fontSize: 15, color: Colors.black),
              contentPadding: EdgeInsets.all(10),
              titlePadding: EdgeInsets.all(15),
              content: SingleChildScrollView(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      insertShowMapControls(context, externalSetState),
                      insertNodeSizeControl(),
                      insertRecentIdentifyControl(),
                      Column(
                        children: [
                          Row(
                            children: [
                              insertResetMap(externalSetState),
                              insertAllInScreen(),
                            ],
                          ),
                          Row(
                            children: [
                              insertMapCancelButton(),
                              insertMapSaveButton(),
                            ],
                          ),
                        ],
                      ),
                    ]),
              ));
        });
      },
    );
  }

  void minimizeAll() async {
    print('(WC100B)');
    // chapterClicked = DocumentReference(path: '');
    await localDB.setWorkingChapter(null);
    for (int i = 0; i < items!.length; i++) {
      await items![i].animationController!.reverse();
    }
    await localDB.setWorkingChapter(null);
    // chapterClicked = DocumentReference(path: '');
    setState(() {});
  }

  Widget insertMinimizeAllIconButton() {
    return SizedBox(
      width: 40,
      height: 40,
      child: FlutterFlowIconButton(
          tooltipMessage: 'Minimize all nodes',
          borderColor: Colors.black,
          borderRadius: 30,
          borderWidth: 1,
          buttonSize: 60,
          icon: kIconMinimizeAll,
          onPressed: () async {
            minimizeAll();
          }),
    );
  }

  void populateChapters() {
    areChaptersLoaded = true;
    print('(WC100D)');
    // localDB.setWorkingChapter(null);
    // localDB.setWorkingReadReference(null);
    items!.clear();
    for (int i = 0; i < localDB.getWorkingChapterList().length; i++) {
      final ChaptersRecord chapter = localDB.getWorkingChapterList()[i];
      double x = localDB.getWorkingChapterList()[i].xCoord!;
      double y = localDB.getWorkingChapterList()[i].yCoord!;
      DateTime createdTime =
          localDB.getWorkingChapterList()[i].createdTime ?? DateTime.now();
      DateTime modifiedTime =
          localDB.getWorkingChapterList()[i].modifiedTime ?? DateTime.now();
      final String title = localDB.getWorkingChapterList()[i].title!;
      final DocumentReference chapterRef =
          localDB.getWorkingChapterList()[i].reference!;
      final String body = localDB.getWorkingChapterList()[i].body!;
      final DocumentReference author =
          localDB.getWorkingChapterList()[i].author!;
      Color color = Colors.grey;
      // final bool isStartChapter = currentCachedChapterList[i].isStartChapter!;
      String chapterSymbol = ' ';
      // chapterSymbol = currentCachedChapterList[i].chapterSymbol!;
      int state = 0;
      DocumentReference? readReference;
      // print(
      //     '(D69-40)${currentCachedReadReferenceList.length}****${currentCachedChapterList!.length}');
      for (int j = 0; j < localDB.getWorkingReadReferenceList().length; j++) {
        if (currentUser!.userLevel == kUserLevelNotLoggedIn) {
          //>//>print('(SU7)${globalSharedPrefs}');
          double? xCoord = globalSharedPrefs!.getDouble(
                  localDB.getWorkingReadReferenceList()[j].reference!.path! +
                      '.' +
                      kConectedUserXCoordPrefLabel) ??
              localDB.getWorkingReadReferenceList()[j].xCoord;
          if (xCoord != null) {
            localDB.getWorkingReadReferenceList()[j].xCoord = xCoord;
          }
          double? yCoord = globalSharedPrefs!.getDouble(
                  localDB.getWorkingReadReferenceList()[j].reference!.path! +
                      '.' +
                      kConectedUserYCoordPrefLabel) ??
              localDB.getWorkingReadReferenceList()[j].yCoord;
          if (yCoord != null) {
            localDB.getWorkingReadReferenceList()[j].yCoord = yCoord;
          }
          int? readStateIndex = globalSharedPrefs!.getInt(
                  localDB.getWorkingReadReferenceList()[j].reference!.path! +
                      '.' +
                      kConectedUserReadStateIndexPrefLabel) ??
              localDB.getWorkingReadReferenceList()[j].readStateIndex;
          //>print(
          //>    '(SU60)${j}>>>>${localDB.getWorkingReadReferenceList()[j].reference!.path!}----${readStateIndex}????${FFAppState().chosenColors}');
          if (readStateIndex != null) {
            localDB.getWorkingReadReferenceList()[j].readStateIndex =
                readStateIndex;
          }
          // print(
          //     '(PR1)${j}****${xCoord}!!!!${yCoord}????${currentCachedReadReferenceList[j].reference!.path}++++${readStateIndex}');
        }

        // print(
        //     '(D69-30)${currentCachedReadReferenceList[j].chapter!.path}*${chapter.reference!.path}<<<<${currentCachedReadReferenceList[j].readStateIndex}%%%%${currentUser!.reference!.path}');
        if (localDB.getWorkingReadReferenceList()[j].chapter!.path ==
            chapter.reference!.path) {
          readReference = localDB.getWorkingReadReferenceList()[j].reference;
          state = localDB.getWorkingReadReferenceList()[j].readStateIndex!;
          x = localDB.getWorkingReadReferenceList()[j].xCoord!;
          y = localDB.getWorkingReadReferenceList()[j].yCoord!;
          //<<<>>>>
          if ((FFAppState().chosenColors == null) ||
              (FFAppState().chosenColors.isEmpty)) {
            FFAppState().chosenColors = List.from(readStateColors);
          }
          color = FFAppState().chosenColors[state];
          print(
              '(RR2)${j}++++${localDB.getWorkingReadReferenceList()[j].reference!.path}~~~~${state}^^^^${color}');

          //>print(
          //>   '(D69-1)$state*$j£$color****${x}&&&&${y}||||${state}^^^^${color}');
          break;
        }
      }
      /*if(readReference == null){
        localDB.createLocalDBReadReference(
          hyperbook: localDB.getWorkingHyperbook().reference,
          chapter:
        );
      }*/
      // //>//>print('(PR3A)${thisHyperbook}@@@@${chapterRef.path}');
      // //>//>print('(PR3B)${thisHyperbook!.startChapter}');
      // //>//>print('(PR3C)${thisHyperbook!.startChapter!.path}');
      bool isStartChapter =
          (thisHyperbook!.startChapter!.path == chapterRef.path);

      //int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
      // //>//>print('(PR4)${connectedUserIndex}@@@@${currentCachedConnectedUsers}');
      double actualNodeSize = localDB.getWorkingConnectedUser()!.nodeSize!;
      //>//>print('(RR3)${readReference}====${title}++++${i}');

      items!.add(ItemModel(
        offset: Offset(x, y),
        text: title,
        chapter: chapterRef,
        body: body,
        color: color,
        chapterState: state,
        readReference: readReference,
        borderRadius: /*isStartChapter ? (actualNodeSize * 0.5) :*/ 0,
        chapterSymbol: chapterSymbol,
        createdTime: createdTime,
        modifiedTime: modifiedTime,
        title: title,
        chapterAuthor: author,
        animationController: AnimationController(
            duration: const Duration(milliseconds: 1000), vsync: this),
        itemNumber: i,
      ));
      //> print(
      //>    '(TQA70)${items!.last.itemNumber}++++${items!.last.animationController}');
    }

    //%//>//>print('(D43-1)${links.length}');
    links.clear();
    for (int i = 0; i < localDB.getWorkingChapterList().length; i++) {
      int stringPos = 0;
      int subStartPos = 0;
      int subEndPos = 0;
      String body = localDB.getWorkingChapterList()[i].body!;
      while (stringPos != -1) {
        String targetRef = '';
        subStartPos = body.indexOf('#', stringPos);
        if (subStartPos != -1) {
          subEndPos = body.indexOf('"', subStartPos);
          if (subEndPos != -1) {
            targetRef = body.substring(subStartPos + 1, subEndPos);
            for (int j = 0; j < localDB.getWorkingChapterList().length; j++) {
              // print(
              //   '(D43-1A)${i}%${j}£${currentCachedChapterList[j].reference!.path!.length}&&&&${targetRef.length}|${currentCachedChapterList[j].reference!.path.runtimeType}====${targetRef.characters}<<<<',
              // );
              // print(
              //   '(D43-1B)${currentCachedChapterList[j].reference!.path == targetRef}%%%%${(currentCachedChapterList[j].reference!.path).toString().compareTo(targetRef)}++++${currentCachedChapterList[j].reference!.path.toString() == targetRef}',
              // );
              if (localDB.getWorkingChapterList()[j].reference!.path ==
                  targetRef) {
                links.add(Link(start: i, end: j));
                // //>//>print('(D43-2)${links.length}');
                break;
              }
            }
            // //>//>print('(D43-3)$subEndPos');
            subStartPos = subEndPos;
          }
          // //>//>print('(D43-4)$subEndPos');
          if (subEndPos > 0) {
            stringPos = subEndPos;
          } else {
            stringPos = -1;
          }
          // //>//>print('(D43-5)$subEndPos');
        } else {
          stringPos = -1;
        }
        // //>//>print('(D43-6)$subEndPos');
      }
      // //>//>print('(D43-7)$subEndPos');
    }
    // //>//>print('(D43-8)${links.length}');

    return;
  }

  Function onDragStart(int index) => (double x, double y) {
        // //>//>print('(D23-1)${chapterClicked.path}++++$x*$y?${Offset(x, y)}');
        /*  if ((chapterClicked == null) ||
            (chapterClicked.path == null) ||
            (chapterClicked.path!.length < 10)) {*/
        setState(() {
          items![index] = items![index].copyWithNewOffset(Offset(x, y));
        });
        /* }*/
      };

  @override
  Widget build(BuildContext context) {
    _mapPageContext = context;
    /*#   _currentCachedHyperbookIndex =
        getCurrentCachedHyperbookIndex(hyperbook: widget.hyperbook!);
    _currentHyperbooksRecord =
        cachedHyperbookList[_currentCachedHyperbookIndex!].hyperbook!;
*/
    //>//>print('(SU20)${chapterHasBeenEdited}****${widget.hyperbook!.path}');

    print('(UM3)${chapterHasBeenEdited}');

    if (chapterHasBeenEdited) {
      populateChapters();
      chapterHasBeenEdited = false;
    }
    //>//>print('NN91Build draw_map');
    screenWidth = MediaQuery.sizeOf(context).width;
    return makeScreen();
  }

  List<Widget> _buildItems() {
    final List<Widget> res = <Widget>[];
    void addToRes(int index) {
      //>//>print('(TQ2)${index}++++${items![index].title}');
      ItemModel item = items![index];
      res.add(
        _Item(
          onDragStart: onDragStart(index),
          offset: item.offset,
          title: item.title,
          chapterReference: item.chapter,
          body: item.body,
          color: item.color,
          hyperbook: widget.hyperbook,
          chapterState: item.chapterState,
          readReference: item.readReference,
          borderRadius: item.borderRadius,
          chapterSymbol: null,
          //item.chapterSymbol,
          hyperbookTitle: widget.hyperbookTitle,
          // chapter: item.
          chapterAuthor: item.chapterAuthor,
          chapterXCoord: item.chapterXCoord,
          chapterYCoord: item.chapterYCoord,
          createdTime: item.createdTime,
          modifiedTime: item.modifiedTime,
          globalSetState: setState,
          animationController: item.animationController,
          itemNumber: index,
          hyperbookBlurb: widget.hyperbookBlurb,
        ),
      );
    }

    int expandedItemIndex = 0;
    int itemCount = 0;
    expandedItemIndex = -1;
    // print(
    //     '(TQ1A)${items!.length}++++${expandedItemIndex}####${chapterClicked.path}');
    // items!.asMap().forEach((int ind, ItemModel item) {
    // //>//>print('(D26)${item.title}#${item.offset}@');
    // List<ItemModel> itemsRev = items!.reversed.toList();
    // for (int i = 0; i < items!.length; i++) {
    for (int i = 0; i < items!.length; i++) {
      ItemModel item = items![i];
      if ((localDB.getWorkingChapter() != null) &&
          (item.chapter!.path == /*chapterClicked!.path*/
              localDB.getWorkingChapter()!.reference!.path)) {
        expandedItemIndex = i;
      } else {
        addToRes(i);
        //>//>print('(TQ84A)${i}++++${(res.last as _Item).title}');
      }
    }
    if (expandedItemIndex != -1) {
      addToRes(expandedItemIndex);
      //>//>print('(TQ84B)${expandedItemIndex}++++${(res.last as _Item).title}');
    }
    //>//>print('(TQ81)${_itemNumberToGoForward}');
    for (int i = 0; i < res.length; i++) {
      //>//>print('(TQ85)${i}----${(res[i] as _Item).title}');
    }
    if (_itemNumberToGoForward != null) {
      //>//>print('(TQ82)${_itemNumberToGoForward}====${res.length}');
      /*for (int i = 0; i < res.length; i++) {

        Widget w = res[_itemNumberToGoForward!];
        //>//>print('(TQ9C)${w}');
        _Item r = w as _Item;
        //>//>print('(TQ9D)${r}');
        int? x = r.itemNumber;
        //>//>print('(TQ(E)${x}');
        if (x == _itemNumberToGoForward) {
          a = r.animationController;
          //>//>print('(TQ9F)${a}');
          break;
        }
      }
      if (a != null) {
        a.forward();
        //>//>print('(TQ9E)${_itemNumberToGoForward}');
        _itemNumberToGoForward = null;
      }*/
      //>//>print('(TQ83)${items}');
      // //>//>print('(TQ84)${items![_itemNumberToGoForward!]}');
      // items![_itemNumberToGoForward!].animationController!.forward();
      // //>//>print('(TQ85)${items![_itemNumberToGoForward!].animationController}');
    }
    return res;
  }
}

// bool heightWidthFlag = false;
bool borderRadius = false;
bool heartbeatFlag = false;
bool translateFlag = false;
bool aflag = false;

class _Item extends StatelessWidget {
  _Item({
    this.offset,
    this.onDragStart,
    this.title,
    this.chapterReference,
    this.body,
    this.color,
    this.hyperbook,
    this.chapterState,
    this.readReference,
    this.borderRadius,
    this.chapterSymbol,
    this.hyperbookTitle,
    this.chapter,
    this.chapterAuthor,
    this.chapterXCoord,
    this.chapterYCoord,
    this.createdTime,
    this.modifiedTime,
    this.globalSetState,
    this.animationController,
    required this.itemNumber,
    required this.hyperbookBlurb,
  });

  // final double? size = 40;
  final Offset? offset;
  final Function? onDragStart;
  final String? title;
  final DocumentReference? chapterReference;
  final String? body;
  final Color? color;
  final DocumentReference? hyperbook;
  final int? chapterState;
  final DocumentReference? readReference;
  final double? borderRadius;
  final String? chapterSymbol;
  final String? hyperbookTitle;
  final ChaptersRecord? chapter;
  final DocumentReference? chapterAuthor;
  final double? chapterXCoord;
  final double? chapterYCoord;
  final DateTime? createdTime;
  final DateTime? modifiedTime;
  final Function? globalSetState;
  final AnimationController? animationController;
  final int? itemNumber;
  final String? hyperbookBlurb;

  // Color? localColor;

  _handleDrag(details) {
    // final positionScreen = _keyScreen.currentContext!.findRenderObject()!.localToGlobal(Offset.zero);

    // //>//>print('(D23-0)$details££££${details.globalPosition}');
    //>//>print('(CN6)${title}');
    final x = details.globalPosition.dx /*+ xOffset*/;
    final y = details.globalPosition.dy /* - 100 */ /*+ yOffset*/;
    onDragStart!(x, y);
  }

  bool identifyRecentlightChapter(DateTime modifiedTime) {
    //>//>print('(CN5)${title}');
    int days = DateTime.now().difference(modifiedTime).inDays;
    // //>//>print('(N2110)${days}####${DateTime.now()}&&&&${modifiedTime}');
    return (days < _previousDaysToHighlight);
  }

/*  void animateHeightWidth(DocumentReference chapterReference) {
    globalSetState!(() {
      chapterClicked = chapterReference;
      // animatedWithHeight = Text("");
      // heightWidthFlag = !heightWidthFlag;
      for (int i = 0; i < currentCachedChapterList.length; i++) {
        ReadReferencesRecord? readReference = getReadReferenceFromChapter(
            chapter: currentCachedChapterList[i].reference,
            user: currentUser!.reference);
        if (readReference!.reference!.path == chapterClicked.path) {
          readReference.readStateIndex = kVisitedIndex;
          break;
        }
      }

      for (int i = 0; i < items!.length; i++) {
        if ((items![i].chapter!.path == chapterClicked.path) &&
            (items![i].color == FFAppState().chosenColors[kNotVisitedIndex])) {
          items![i].color = FFAppState().chosenColors[kVisitedIndex];
          ReadReferencesRecord? readReference = getReadReferenceFromChapter(
              chapter: chapterClicked, user: currentUser!.reference);
          setCurrentCachedReadReferenceIndex(
              readReference: readReference!.reference!);
          updateDocument(
              collection: readReferencesRef,
              document: readReference.reference!,
              data: {
                'readStateIndex': kVisitedIndex,
              });
          print(
            '(HW3B2)${i}++++${chapterClicked.path}%%%%${currentCachedReadReferenceIndex}',
          );
          currentCachedReadReferenceList[currentCachedReadReferenceIndex!]
              .readStateIndex = kVisitedIndex;
          break;
        }
      }
      //>//>print('(DT1B)${chapterClicked!.path}');
    });
  }*/

  double widthOfBox(int textLength) {
    //>//>print('(CN4)${title}');
    double doubleTextLength = textLength.toDouble();
    double factor = sqrt(doubleTextLength) * kBoxSizeWidthFactor;
    if (factor < kMinBoxWidth) {
      factor = kMinBoxWidth;
    }
    return factor;
  }

  double heightOfBox(int textLength) {
    //>//>print('(CN3)${title}');
    double doubleTextLength = textLength.toDouble();
    double factor = sqrt(doubleTextLength) * kBoxSizeHeightFactor;
    if (factor < kMinBoxHeight) {
      factor = kMinBoxHeight;
    }
    return factor;
  }
/*
  int? getCurrentReadReferenceIndex() {
    //>//>print('(CN2)${title}');
    for (int i = 0; i < localDB.getWorkingChapterList().length; i++) {
      if (chapterClicked.path ==
          localDB.getWorkingChapterList()[i].reference!.path) {
        ReadReferencesRecord? readReference = getReadReferenceFromChapter(
            user: currentUser!.reference,
            chapter: localDB.getWorkingChapterList()[i].reference);
        return i;
      }
    }
    return null;
  }
*/
/*

  void setCurrentReadReferenceReadStateIndex(int readStateIndex, Function? localSetState) async {
    print(
        '(SM33)${readStateIndex}<<<<${getCurrentReadReferenceIndex()}>>>>${chapterClicked.path}');
    int? readReferenceIndex = getCurrentReadReferenceIndex();
    if (readReferenceIndex != null) {
      localDB.getWorkingReadReferenceList()[readReferenceIndex].readStateIndex =
          readStateIndex;
      for (int i = 0; i < items!.length; i++) {
        if (items![i].chapter!.path == chapterClicked.path) {
          items![i].color = FFAppState().chosenColors[readStateIndex];
          await localDB.updateReadReference(
            readReferenceIndex: localDB.getReadReferenceIndex(readReference!),
            rp: kAttrReadReferenceReadStateIndex,
            value: readStateIndex,
            contextualSetState: localSetState,
          );
          */
/*  updateDocument(
              collection: readReferencesRef,
              document: readReference,
              data: {
                'readStateIndex': readStateIndex,
              });*/ /*

          globalSetState!(() {});
          break;
        }
      }
    }
  }
*/

  double calculateBoxWidth(DocumentReference chapterReference) {
    double x =
        (localDB.getWorkingChapter()!.reference!.path == chapterReference.path)
            ? widthOfBox(body!.length)
            : _collapsedBoxWidth;
    //>//>print('(CBW)$x');
    return x;
  }

  double calculateBoxHeight(DocumentReference chapterReference) {
    double x =
        (localDB.getWorkingChapter()!.reference!.path == chapterReference.path)
            ? heightOfBox(body!.length)
            : _collapsedBoxHeight;
    //>//>print('(CBH)$x');
    return x;
  }

  changeChapterStateInMenuMap(int newState) async {
    //>//>print('(ME3A)${localDB.getWorkingReadReference()}');
    //>//>print('(ME3B)${localDB.getWorkingReadReference()!.reference!.path}');

    changeChapterState(
      context: _mapPageContext,
      chapter: chapterReference,
      hyperbook: hyperbook,
      readReference: readReference,
      user: currentUser?.reference,
      newState: newState,
      ifExistNoChange: false,
      ifReadNewChapter: false,
      existingState: chapterState,
      localSetState: globalSetState,
    );
    //# setCurrentCachedReadReferenceIndex(readReference: readReference!);
    //# //>//>print('(ME4)${newState}***${currentCachedReadReferenceIndex}');
    //>//>print('(RR1)${readReference}++++${chapterReference}');
    await localDB.setWorkingReadReference(readReference);
    // localColor = FFAppState().chosenColors[newState];

    localDB.getWorkingReadReference()!.readStateIndex = newState;
    chapterHasBeenEdited = true;
    globalSetState!(() {});
    //>//>print('(ME5)${newState}');
  }

  void minimizeAllChapter() async {
    print('(WC100C)');
    await localDB.setWorkingChapter(null);
    // chapterClicked = DocumentReference(path: '');
    for (int i = 0; i < items!.length; i++) {
      await items![i].animationController!.reverse();
    }
    localDB.setWorkingChapter(null);
    if (_pageSetState != null) {
      _pageSetState!(() {});
    }

    // chapterClicked = DocumentReference(path: '');
  }

  Widget nodeContents(BuildContext context) {
    // localColor = color;
    //>//>print('(CN1)${title}****${chapter}');

    bool userIsAbleToWriteChapter = canUserWriteChapter(
      user: currentUser!.reference,
      hyperbook: localDB
          .getWorkingHyperbook(), //#cachedHyperbookList[currentCachedHyperbookIndex!].hyperbook,
      chapter: chapterReference,
      // chapterAuthor: chapterAuthor,
      // chapterXCoord: chapter!.xCoord,
      // chapterYCoord: chapter!.yCoord,
    );

    bool ableToComment = canUserCommentChapter(
      user: currentUser!.reference,
      hyperbookLocalDB: /*#cachedHyperbookList[currentCachedHyperbookIndex!]*/
          localDB.hyperbooklocalDBList[localDB.getHyperbookIndex(hyperbook!)!],
      // chapterAuthor: chapterAuthor,
      chapter: chapterReference,
      // chapterXCoord: chapterXCoord,
      // chapterYCoord: chapterYCoord,
    );

    Widget insertMinimizeAll() {
      return FlutterFlowIconButton(
        enabled: true,
        fillColor: Colors.white,
        tooltipMessage: 'Minimize all',
        borderColor: FlutterFlowTheme.of(context).primary,
        borderRadius: 30,
        borderWidth: 1,
        buttonSize: 40,
        onPressed: () {
          minimizeAllChapter();
          globalSetState!(() {});
        },
        icon: kIconMinimizeAll,
        // tooltip: 'Show menu',
      );
    }

    MenuDetails chapterMapMenuDetails = MenuDetails(menuLabelList: [
      'Read full screen',
      'Login',
      'Chapter list',
      'Hyperbook list',
      userIsAbleToWriteChapter ? 'Edit chapter' : '',
      ableToComment ? 'Add comment' : '',
      'Minimize all',
      'Not visited',
      'Visited',
      'Partially read',
      'Fully read',
      'Highlighted',
      'Depreciated',
    ], menuIconList: [
      kIconFitScreen,
      kIconLogin,
      kIconList,
      kIconHyperbooks,
      kIconEditChapter,
      ableToComment ? kIconPostComment : kIconMinimize,
      kIconMinimizeAll,
      kIconNotVisited,
      kIconVisited,
      kIconPariallyRead,
      kIconFullyRead,
      kIconHighlighted,
      kIconDepreciated,
    ], menuColorList: [
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      kDefaultColor,
      FFAppState().chosenColors[kNotVisitedIndex],
      FFAppState().chosenColors[kVisitedIndex],
      FFAppState().chosenColors[kPartiallyReadIndex],
      FFAppState().chosenColors[kFullyReadIndex],
      FFAppState().chosenColors[kHighlightedIndex],
      FFAppState().chosenColors[kDepreciatedIndex],
    ], menuTargets: [
      (context) async {
        await localDB.setWorkingChapter(chapterReference);
        Navigator.push(
            context,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: const ChapterReadWidget(),
            ));
        /*Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => ChapterReadWidget(
                chapterReference: chapterReference,
                title: title,
                body: body,
                hyperbook: hyperbook,
                chapterState: chapterState,
                readReference: readReference,
                chosenColors: FFAppState().chosenColors.toList(),
                hyperbookTitle: hyperbookTitle,
                chapterAuthor: chapterAuthor,
                chapterXCoord: chapterXCoord,
                chapterYCoord: chapterYCoord,
                hyperbookBlurb: hyperbookBlurb,
              ),
            )).then((_) {
          //%//>//>print('(D1001A)');
        });*/
      },
      (context) {
        // context.goNamedAuth('login', context.mounted);
        Navigator.push(
            context,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: LoginWidget(),
            ));
      },
      (context) {
        /*#       int currentCachedHyperbookIndex =
            getCurrentCachedHyperbookIndex(hyperbook: hyperbook!)!;
        HyperbooksRecord currentHyperbooksRecord =
            cachedHyperbookList[currentCachedHyperbookIndex].hyperbook!;*/
        /* context.pushNamed(
          'chapter_display',
          queryParameters: <String, String?>{
            'hyperbook': serializeParam(
              hyperbook,
              ParamType.DocumentReference,
            ),
            'hyperbookTitle': serializeParam(
              localDB.getWorkingHyperbook().title,
              ParamType.String,
            ),
            'authorDisplayName': serializeParam(
              localDB.getWorkingHyperbook().moderatorDisplayName,
              ParamType.String,
            ),
          }.withoutNulls,
        );*/
        Navigator.push(
            context,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: const ChapterDisplayWidget(),
            ));
      },
      (context) async {
        // context.goNamedAuth('hyperbook_display', context.mounted);
        await localDB.loadLocalDB(user: currentUser!.reference);
        Navigator.push(
            context!,
            PageTransition(
              type: kStandardPageTransitionType,
              duration: kStandardTransitionTime,
              reverseDuration: kStandardReverseTransitionTime,
              child: HyperbookDisplayWidget(),
            ));
      },
      (context) {
        if (userIsAbleToWriteChapter) {
/*          context.pushNamed(
            'chapterEdit',
            queryParameters: <String, String?>{
              'chapter': serializeParam(
                chapterReference,
                ParamType.DocumentReference,
              ),
              'title': serializeParam(
                title,
                ParamType.String,
              ),
              'body': serializeParam(
                body,
                ParamType.String,
              ),
              'hyperbookTitle': serializeParam(
                hyperbookTitle,
                ParamType.String,
              ),
              'hyperbook': serializeParam(
                hyperbook,
                ParamType.DocumentReference,
              ),
              'user': serializeParam(
                currentUser!.reference,
                ParamType.DocumentReference,
              ),
            }.withoutNulls,
          );*/
          Navigator.push(
              context,
              PageTransition(
                type: kStandardPageTransitionType,
                duration: kStandardTransitionTime,
                reverseDuration: kStandardReverseTransitionTime,
                child: const ChapterEditWidget(),
              ));
        }
      },
      (context) {
        if (ableToComment) {
          custom_widgets.showCommentDialog(
            context,
            hyperbook!,
            chapterReference!,
            body!,
            globalSetState!,
            hyperbookTitle!,
            hyperbookBlurb!,
          );
        }
      },
      (context) {
        minimizeAllChapter();
        globalSetState!(() {});
      },
      (context) async {
        changeChapterStateInMenuMap(kNotVisitedIndex);
      },
      (context) async {
        changeChapterStateInMenuMap(kVisitedIndex);
      },
      (context) async {
        changeChapterStateInMenuMap(kPartiallyReadIndex);
      },
      (context) async {
        changeChapterStateInMenuMap(kFullyReadIndex);
      },
      (context) async {
        changeChapterStateInMenuMap(kHighlightedIndex);
      },
      (context) async {
        changeChapterStateInMenuMap(kDepreciatedIndex);
      },
    ]);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Column(
            children: [
              (kPhonewWidthThreashold > screenWidth)
                  ? Text(title!,
                      overflow: TextOverflow.fade,
                      /*style: Theme.of(context).textTheme.subhead*/
                      style: TextStyle(fontStyle: FontStyle.italic))
                  : Container(),
              Container(
                // color: Colors.amber,
                // width: double.maxFinite,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    (kPhonewWidthThreashold <= screenWidth)
                        ? Text(title!,
                            overflow: TextOverflow.fade,
                            style: TextStyle(fontStyle: FontStyle.italic))
                        : Container(),
                    SizedBox(width: 30),
                    insertMinimizeAll(),
                    SizedBox(width: 30),
                    insertMenu(context, chapterMapMenuDetails, globalSetState!),
                  ],
                ),
              ),
            ],
          ),
          Container(
            width: kDefaultNodeWidth,
            margin: const EdgeInsets.only(top: 5.0),
            child: HtmlWidget(
              body!,
              onTapUrl: (String value) async {
                print('(HW1)${value}++++');
                String targetRef = value.substring(1);
                /*for (int i = 0;
                    i < localDB.getWorkingChapterList().length;
                    i++) {
                  // print(
                  //   '(HW2)${i}????${targetRef}++++${currentCachedChapterList[i].reference!.path}',
                  // );
                  if (targetRef ==
                      localDB.getWorkingChapterList()[i].reference!.path) {
                    // chapterClicked =
                    //     localDB.getWorkingChapterList()[i].reference!;
                    // print(
                    //   '(HW3A)${i}++++${chapterClicked.path}',
                    // );
                    // break;
                  }
                  for (int i = 0; i < items!.length; i++) {
                    // print(
                    //   '(HW3AA)${i}++++${items![i].chapter!.path}&&&&$items![i].color}',
                    // );
                    if ((items![i].chapter!.path ==
                            localDB
                                .getWorkingChapterList()[i]
                                .reference!
                                .path) &&
                        (items![i].color ==
                            FFAppState().chosenColors[kNotVisitedIndex])) {
                      items![i].color =
                          FFAppState().chosenColors[kVisitedIndex];
                      DocumentReference? readReference =
                          getReadReferenceFromChapter(
                              chapter:
                                  localDB.getWorkingChapterList()[i].reference,
                              user: currentUser!.reference);
                      */ /*#setCurrentCachedReadReferenceIndex(
                          readReference: readReference!.reference!);
                      */ /*
                      localDB.setWorkingReadReference(readReference);
                      */ /*#currentCachedReadReferenceList[
                              currentCachedReadReferenceIndex!]*/ /*
                      localDB.getWorkingReadReference()!.readStateIndex =
                          kVisitedIndex;
                      print(
                        '(HW3B1)${i}++++${localDB.getWorkingReadReference()!.readStateIndex}%%%%${readReference!.path}',
                      );


                      // break;
                    }
                  }*/
                for (int i = 0; i < items!.length; i++) {
                  if ((items![i].chapter!.path == targetRef) &&
                      (items![i].color ==
                          FFAppState().chosenColors[kNotVisitedIndex])) {
                    items![i].color = FFAppState().chosenColors[kVisitedIndex];
                    // //>//>print('(HW3C)${i}++++${targetRef}');
                    // break;
                  }
                }
                globalSetState!(() {});
                /*}*/
                items![itemNumber!]
                    .animationController!
                    .reverse()
                    .then((dynamic value2) async {
                  //>//>print('(OH1)${value}');
                  String correctedValue = value.replaceAll('#', '/');
                  //  var doc = DocumentReference()/*£_firestore.doc(correctedValue)*/;
                  //>//>print('(OH2)$correctedValue');
                  int chapterIndex = -1;
                  if ((localDB.getWorkingChapterList() != null) &&
                      (localDB.getWorkingChapterList().isNotEmpty)) {
                    for (int i = 0;
                        i < localDB.getWorkingChapterList().length;
                        i++) {
                      //>print(
                      //>   '(OH3)${i}^${localDB.getWorkingChapterList()[i].reference!.path}*');
                      if (value ==
                          ('#${localDB.getWorkingChapterList()[i].reference!.path}')) {
                        chapterIndex = i;
                        break;
                      }
                    }
                  }
                  DocumentReference chapter =
                      localDB.getWorkingChapterList()[chapterIndex].reference!;
                  //>//>print('(OH4)${chapter!.path}');
                  // chapterClicked = chapter;
                  await localDB.setupWorkingChapter(chapterReference: chapter);
                  /*localDB.setWorkingChapter(chapter);
                  localDB.setWorkingChapter(chapter);*/
                  // int? index = localDB.getWorkingChapterIndex();
                  //>//>print('(OH5)${chapterIndex}');
                  _pageSetState!(() {});
                  items![chapterIndex].animationController!.forward();
                });
                return true;
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double smallLogo = 80;
    double bigLogo = 2000;
    final Size biggest = Size(
        screenWidth, MediaQuery.sizeOf(context).height); //constraints.biggest;
    RelativeRect r = RelativeRect.fromSize(
      Rect.fromLTWH(30, 30, bigLogo, bigLogo),
      biggest,
    );
    //>print(
    // '(D27)${chapterClicked.path}----${_collapsedBoxWidth}++++${_collapsedBoxHeight}????${chapterClicked!.path == chapterReference!.path}^^^^${widthOfBox(body!.length)}');
    //> '(D27A)${r}++++${title}????${localDB.getWorkingChapter()}----${color}');
    bool isRecentChangesZero = _previousDaysToHighlight == 0;
    // double nodeSize = kDefaultNodeSize;
    //>//>print('(ME7)${color}');
    return PositionedTransition(
      rect: RelativeRectTween(
        begin: RelativeRect.fromSize(
          Rect.fromLTWH(
              offset!.dx - _collapsedBoxWidth / 2,
              offset!.dy /*+ kHeightMapTitle*/ /*+ (_collapsedBoxHeight / 2)*/,
              _collapsedBoxWidth,
              _collapsedBoxHeight),
          biggest,
        ),
        end: RelativeRect.fromSize(
          Rect.fromLTWH(30, 30, bigLogo, bigLogo),
          biggest,
        ),
      ).animate(
          CurvedAnimation(parent: animationController!, curve: Curves.easeIn)),
      child: Tooltip(
        message: 'Chapter: ${title}',
        child: GestureDetector(
          onPanStart: (details) {
            //>//>print('(DT5)${details}');
            _enableTranslation = false;
            _handleDrag(details);
          },
          onPanUpdate: (details) {
            //>//>print('(DT6)${details}%${_transformationController.value}');
            _handleDrag(details);
            _enableTranslation = true;
          },
          /* onTap: () async {
            //>//>print('(DT7)${_transformationController.value}');
            chapterClicked = chapterReference!;
            _itemNumberToGoForward = itemNumber;
            _pageSetState!(() {});
          },*/
          onDoubleTap: () async {
            // onDoubleTap: () async {

            bool goToFullScreen = ((localDB.getWorkingChapter() != null) &&
                (localDB.getWorkingChapter()!.reference!.path ==
                    chapterReference!.path));
            await localDB.setupWorkingChapter(
                chapterReference: chapterReference);
            print(
                '(DT1A)${localDB.getWorkingChapter()!.reference!.path}++++${localDB.getWorkingReadReference()!.reference!.path}');
            if ((localDB.getWorkingReadReference() != null) &&
                (localDB.getWorkingReadReference()!.readStateIndex ==
                    kNotVisitedIndex)) {
              await changeChapterState(
                  context: context,
                  chapter: localDB.getWorkingReadReference()!.reference,
                  hyperbook: hyperbook,
                  readReference: localDB.getWorkingReadReference()!.reference,
                  user: currentUser!.reference,
                  newState: kVisitedIndex,
                  ifExistNoChange: false,
                  ifReadNewChapter: false,
                  existingState:
                      localDB.getWorkingReadReference()!.readStateIndex,
                  localSetState: null /*_pageSetState*/);
            }
/*
            await localDB.setWorkingChapter(chapterReference!);
            DocumentReference? localReadReference = getReadReferenceFromChapter(
                chapter: localDB.getWorkingChapter()!.reference,
                user: currentUser!.reference);
            print(
                '(DT1X)${localDB.getWorkingChapter()!.reference}....${localReadReference}----${localDB.getWorkingChapter()!.reference!.path}');
            if (localReadReference == null) {
              localReadReference = await localDB.createLocalDBReadReference(
                  chapter: chapterReference,
                  hyperbook: localDB.getWorkingHyperbook().reference,
                  readStateIndex: kNotVisitedIndex,
                  xCoord: localDB.getWorkingChapter()!.xCoord,
                  yCoord: localDB.getWorkingChapter()!.yCoord,
                  parent: currentUser!.reference);
            }
            print(
                '(DT1Y)${localReadReference};;;;${localDB.getWorkingChapter()!.reference}....${localReadReference}----${localDB.getWorkingChapter()!.reference!.path}');
            localDB.setWorkingReadReference(localReadReference);*/
            print(
                '(DT1Z)${localDB.getWorkingReadReference()!.reference!.path}}');

            if (goToFullScreen) {
              showLogoEtcOnMap = false;
              // //>//>print('(DT1AA)${chapterClicked.path}++++${readReference!.path}');
              print(
                  '(TQ20)${chapterReference!.path},,,,${_itemNumberToGoForward}');
              await Navigator.push(
                  context,
                  PageTransition(
                      type: kStandardPageTransitionType,
                      duration: kStandardTransitionTime,
                      reverseDuration: kStandardReverseTransitionTime,
                      child: ChapterReadWidget()));
              /*MaterialPageRoute(
                    builder: (BuildContext context) =>*/ /* ChapterReadWidget(
                      chapterReference: chapterReference,
                      title: title,
                      body: body,
                      hyperbook: hyperbook,
                      chapterState: chapterState,
                      readReference: readReference,
                      chosenColors: FFAppState().chosenColors.toList(),
                      hyperbookTitle: hyperbookTitle,
                      chapterAuthor: chapterAuthor,
                      chapterXCoord: chapterXCoord,
                      chapterYCoord: chapterYCoord,
                      hyperbookBlurb: hyperbookBlurb,
                    ),
                  )).then((_) {
                //%//>//>print('(D1001)');
              });*/
            } else {
              // chapterClicked = chapterReference!;
              _itemNumberToGoForward = itemNumber;

              print(
                  '(DT101)${chapterReference!.path},,,,${_itemNumberToGoForward}');
              print('(TQ201)');
              _pageSetState!(() {});
              print('(Dt102)${animationController}');
              animationController!.reset();
              print('(DT103)${animationController}');
              await animationController!.forward();
              print('(DT104)${animationController}');
              //globalSetState!(() {});
            }
          },
          child: //Container(width: 50, height: 50, color: Colors.amber)

              Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Flexible(
                child: MouseRegion(
                  cursor: SystemMouseCursors.precise,
                  child: DottedBorder(
                    options: RectDottedBorderOptions(
                      dashPattern: identifyRecentlightChapter(modifiedTime!)
                          ? [10, 5]
                          : [1, 0],
                      padding: EdgeInsets.all(2),
                      color: /*localColor ?? */ color!, //color!,
                      strokeWidth: kMapNodeBorderWidth,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white, //color,
                        // border: Border.all(color: color!, width: 5),
                        // borderRadius: BorderRadius.circular(borderRadius!),
                      ),
                      child: FittedBox(
                          fit: BoxFit.cover, child: nodeContents(context)),
                      // nodeContents(context)
                    ),
                  ),
                ),
              ),
              Expanded(
                  child: Text(
                title!,
                overflow: TextOverflow.visible,
                softWrap: false,
                style: TextStyle(fontStyle: FontStyle.italic),
              )),
            ],
          ),
        ),
      ),
      // ),
    );
  }
}

class CurvedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // //>//>print('(XH14A)$links%');
    if (links.isNotEmpty) {
      links.asMap().forEach((int index, Link link) {
        // if (index == 0) return;
        /*final*/ Offset o2 =
            items![links[index].start!].offset! /*+ Offset(xOffset, yOffset)*/;
        /*final*/ Offset o1 =
            items![links[index].end!].offset! /*+ Offset(xOffset, yOffset*/;
        // //>//>print('(D42)$o1*$o2&$index?$link');
        o2 = Offset(o2.dx - 10, o2.dy);
        o1 = Offset(o1.dx - 10, o1.dy);

        canvas.drawLine(
          o1,
          o2,
          Paint()
            ..color = Colors.black
            ..strokeWidth = 1,
        );
        final double x1 = o1.dx;
        final double y1 = o1.dy;
        final double x2 = o2.dx;
        final double y2 = o2.dy;
        final double xDiff = x2 - x1;
        final double yDiff = y2 - y1;
        final double angle = atan2(yDiff, xDiff);
        final double transx = (x1 + x2) * 0.5;
        final double transy = (y1 + y2) * 0.5;
        canvas.translate(transx, transy);
        canvas.rotate(angle);
        final Paint paint = Paint()
          ..color = Colors.black
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0;
        canvas.drawLine(const Offset(0.0, 0.0), const Offset(10.0, 5.0), paint);
        canvas.drawLine(
          const Offset(0.0, 0.0),
          const Offset(10.0, -5.0),
          paint,
        );
        canvas.rotate(-angle);
        canvas.translate(-transx, -transy);
      });
    }
  }

  @override
  bool shouldRepaint(CurvedPainter oldDelegate) => true;
}

class ItemModel {
  ItemModel({
    this.offset,
    this.text,
    this.chapter,
    this.body,
    this.color,
    this.chapterState,
    this.readReference,
    this.borderRadius,
    this.chapterSymbol,
    this.chapterAuthor,
    this.chapterXCoord,
    this.chapterYCoord,
    this.createdTime,
    this.modifiedTime,
    this.title,
    this.animationController,
    required this.itemNumber,
  });

  final Offset? offset;
  final String? text;
  final DocumentReference? chapter;
  final String? body;
  Color? color;
  final int? chapterState;
  final DocumentReference? readReference;
  final double? borderRadius;
  final String? chapterSymbol;
  final DocumentReference? chapterAuthor;
  final double? chapterXCoord;
  final double? chapterYCoord;
  final DateTime? createdTime;
  final DateTime? modifiedTime;
  final String? title;
  final AnimationController? animationController;
  final int? itemNumber;

  ItemModel copyWithNewOffset(Offset offset) {
    return ItemModel(
      offset: offset,
      text: text,
      chapter: chapter,
      body: body,
      color: color,
      chapterState: chapterState,
      readReference: readReference,
      borderRadius: borderRadius,
      chapterSymbol: chapterSymbol,
      chapterAuthor: chapterAuthor,
      chapterXCoord: chapterXCoord,
      chapterYCoord: chapterYCoord,
      createdTime: createdTime,
      modifiedTime: modifiedTime,
      title: title,
      animationController: animationController,
      itemNumber: itemNumber,
    );
  }
}
