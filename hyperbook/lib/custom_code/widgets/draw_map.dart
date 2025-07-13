// Automatic FlutterFlow imports
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

// import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import 'package:hyperbook/flutter_flow/flutter_flow_theme.dart';
import 'package:hyperbook/flutter_flow/flutter_flow_widgets.dart';
import 'package:number_inc_dec/number_inc_dec.dart';
import 'package:hyperbook/appwrite_interface.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '../../chapter_read/chapter_read_widget.dart';
import 'package:arrow_pad/arrow_pad.dart';
import 'permissions.dart';
import 'package:infinity_view/infinity_view.dart';

GlobalKey _keyScreen = GlobalKey();
// double _nodeSize = kDefaultNodeSize;
bool _nodeSizeHasChanged = false;

class Link {
  Link({this.start, this.end});
  final int? start;
  final int? end;
}

List<Link> links = <Link>[
  // Link(start: 0, end: 1),
  // Link(start: 0, end: 2),
  // Link(start: 0, end: 3),
  // Link(start: 1, end: 2),
  // Link(start: 1, end: 3),
];

bool _enableTranslation = false;
bool _showMapControls = false;

class DrawMap extends StatefulWidget {
  const DrawMap({
    super.key,
    this.width,
    this.height,
    this.user,
    this.hyperbook,
    this.isIntroductionMap,
    this.hyperbookTitle,
  });

  final double? width;
  final double? height;
  final DocumentReference? user;
  final DocumentReference? hyperbook;
  final bool? isIntroductionMap;
  final String? hyperbookTitle;

  @override
  _DrawMapState createState() => _DrawMapState();
}

// List<ChaptersRecord> chapterDocs = [];

List<ItemModel>? items;
TransformationController _transformationController = TransformationController();
TextEditingController _numberInputTextController = TextEditingController();
int _previousDaysToHighlight = 0;
double xOffset = 0.0;
double yOffset = 0.0;

class _DrawMapState extends State<DrawMap> {
  bool areChaptersLoaded = false;

  TextEditingController numberInputTextController = TextEditingController();
  TextEditingController zoomTextController = TextEditingController();
  TextEditingController nodeSizeTextController = TextEditingController();
  HyperbooksRecord? thisHyperbook;

  @override
  void initState() {
    super.initState();
    // setuptUserList(context);
    thisHyperbook = getHyperbookRecordFromCache(hyperbook: widget.hyperbook);
    _enableTranslation = true;
    items = <ItemModel>[
      // ItemModel(offset: Offset(70, 100), text: 'text1A'),
      //  ItemModel(offset: Offset(200, 100), text: 'text2A'),
      //   ItemModel(offset: Offset(200, 230), text: 'text3'),
    ];
    _previousDaysToHighlight = 0;
    //print('(NW1)${items!.length}');

    populateChapters();
    areChaptersLoaded = false;
    print('(D1000)${items!.length}');
  }

  void updateNumber(int value) {
    //%print('(N2100)${_previousDaysToHighlight}&&&&${value}');
    _previousDaysToHighlight = value;
  }

  String arrowPadValue = '';
  Widget insertArrowPad(Function externalSetState) {
    if (_showMapControls) {
      return ArrowPad(
          padding: const EdgeInsets.all(8.0),
          height: kArrowPadSize,
          width: kArrowPadSize,
          iconColor: Colors.white,
          innerColor: FlutterFlowTheme.of(context).primary,
          outerColor: FlutterFlowTheme.of(context).secondary,
          splashColor: FlutterFlowTheme.of(context).accent1,
          hoverColor: FlutterFlowTheme.of(context).accent2,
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
            print('(AP1)${xOffset}:${yOffset}');
            for (int i = 0; i < items!.length; i++) {
              items![i] = items![i].copyWithNewOffset(Offset(
                  items![i].offset!.dx + xOffset,
                  items![i].offset!.dy + yOffset));
            }
            externalSetState(() {});
          });
    } else {
      return Container();
    }
  }

  Widget insertZoomControl(Function externalSetState) {
    if (_showMapControls) {
      final centerX = MediaQuery.sizeOf(context).width * 0.5;
      final centerY = MediaQuery.sizeOf(context).height * 0.5;

      actionZoomChange(int value) {
        double changeMulipyer = zoomChangeMultiplyer;
        if (value < 0) {
          changeMulipyer = 1.0 / zoomChangeMultiplyer;
        }
        print('(AP20)$changeMulipyer}');
        for (int i = 0; i < items!.length; i++) {
          items![i] = items![i].copyWithNewOffset(Offset(
              (items![i].offset!.dx - centerX) * changeMulipyer + centerX,
              (items![i].offset!.dy - centerY) * changeMulipyer + centerY));
        }
        externalSetState(() {});
      }

      return SizedBox(
          width: 80,
          height: 60,
          child: Container(
            width: 100,
            child: NumberInputPrefabbed.directionalButtons(
              initialValue: 0,
              onIncrement: (value) {
                actionZoomChange(1);
              },
              onDecrement: (value) {
                actionZoomChange(-1);
              },
              isInt: true,
              scaleHeight: 0.8,
              controller: zoomTextController,
              style: TextStyle(fontSize: 0.1),
            ),
          ));
    } else {
      return Container();
    }
  }

  Widget insertRecentHighlightControl() {
    return Container(
      width: 400,
      height: 100,
      child: Wrap(
        children: [
          Text('Indicate changes more recent than '),
          Container(
            width: 70,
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
          Text(' days'),
        ],
      ),
    );
  }

  Widget insertNodeSizeControl() {
    setCachedConnectedUsersList(widget.hyperbook!);
    int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    print('(PR20)${connectedUserIndex}');
    return Container(
      width: 400,
      height: 100,
      child: Wrap(
        children: [
          Text('Set size of nodes in map  '),
          Container(
            width: 100,
            child: NumberInputPrefabbed.directionalButtons(
              initialValue:
                  currentCachedConnectedUsers[connectedUserIndex!].nodeSize!,
              onChanged: (value) {
                currentCachedConnectedUsers[connectedUserIndex].nodeSize =
                    value.toDouble();
                _nodeSizeHasChanged = true;
              },
              onIncrement: (value) {
                currentCachedConnectedUsers[connectedUserIndex].nodeSize =
                    value.toDouble();
                _nodeSizeHasChanged = true;
              },
              onDecrement: (value) {
                print('(N3910)${value}');
                currentCachedConnectedUsers[connectedUserIndex].nodeSize =
                    value.toDouble();
                _nodeSizeHasChanged = true;
              },
              isInt: true,
              scaleHeight: 0.8,
              controller: nodeSizeTextController,
            ),
          ),
          Text(' pixels'),
        ],
      ),
    );
  }

  Widget insertMapSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FFButtonWidget(
        tooltipMessage: 'Click to save the current layout of the map',
        onPressed: () async {
          /*£
          final List<ReadReferencesRecord> readReferenceList =
              await queryReadReferencesRecordOnce(
            parent: widget.user,
            queryBuilder: (ReadReferencesRecord) => ReadReferencesRecord.where(
                'hyperbook',
                isEqualTo: widget.hyperbook),
          );
          */
          isDrawingMap = true;
          for (int i = 0; i < items!.length; i++) {
            items![i] = items![i].copyWithNewOffset(Offset(
                items![i].offset!.dx /*+ xOffset*/,
                items![i].offset!.dy /*+ yOffset*/));
            for (ReadReferencesRecord rr in currentCachedReadReferenceList) {
              print(
                  '(N299A)${rr.reference!.path}%%%%%%${items![i].chapter!.path}');
              if (rr.chapter!.path == items![i].chapter!.path) {
                /* final Map<String, dynamic> readReferencesUpdateData =
                    createReadReferencesRecordData(
                  xCoord: items![i].offset!.dx,
                  yCoord: items![i].offset!.dy,
                );*/
                //await rr.reference.update(readReferencesUpdateData);
                print(
                    '(N299B)${rr.reference!.path}%%%%%%${items![i].offset!.dx}');
                if (currentUser!.userLevel != kUserLevelNotLoggedIn) {
                  await updateDocument(
                      collection: readReferencesRef,
                      document: rr.reference,
                      data: {
                        'xCoord': items![i].offset!.dx,
                        'yCoord': items![i].offset!.dy,
                      });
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
                  print('(N300A)${i}');
                }
                print('(N300B)${rr}');
              }
              DocumentReference? moderator = thisHyperbook!.moderator;
              print('(N30X)${widget.user}++++${moderator}');
              if (widget.user!.path == moderator!.path) {
                /*final Map<String, dynamic> chaptersUpdateData =
                  createChaptersRecordData(
                xCoord: items![i].offset!.dx,
                yCoord: items![i].offset!.dy,
              );
              //%print(
              //    '(N301)$i@${items![i].text}%${items![i].chapter}?$chaptersUpdateData');
              await items![i].chapter!.update(chaptersUpdateData);*/
                await updateDocument(
                    collection: chaptersRef,
                    document: items![i].chapter!,
                    data: {
                      'xCoord': items![i].offset!.dx,
                      'yCoord': items![i].offset!.dy,
                    });
              }
            }
          }
          int? connectedUserIndex =
              getCurrentConnectedUserIndex(widget.hyperbook!);
          print(
              '(N3900B)${_nodeSizeHasChanged}££££${currentCachedConnectedUsers[connectedUserIndex!].nodeSize}&&&&${connectedUserIndex}++++${currentCachedConnectedUsers[connectedUserIndex!].reference!.path}');
          DocumentReference connectedUser;
          if (currentCachedConnectedUsers[connectedUserIndex] != null) {
            _nodeSizeHasChanged = false;
            if (currentUser!.userLevel != kUserLevelNotLoggedIn) {
              await updateDocument(
                collection: connectedUsersRef,
                document:
                    currentCachedConnectedUsers[connectedUserIndex].reference,
                data: {
                  'nodeSize':
                      currentCachedConnectedUsers[connectedUserIndex].nodeSize,
                },
              );
            } else {
              globalSharedPrefs!.setDouble(
                  widget.hyperbook!.path! +
                      '.' +
                      kConectedUserNodeSizePrefLabel,
                  currentCachedConnectedUsers[connectedUserIndex].nodeSize!);
            }
          }
          isDrawingMap = false;
          setState(() {});
          context.pop();
        },
        text: 'Save',
        options: FFButtonOptions(
          width: 120.0,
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

  Widget insertMapCancelButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FFButtonWidget(
        onPressed: () async {
          setState(() {});
          context.pop();
        },
        text: 'Cancel',
        options: FFButtonOptions(
          width: 120.0,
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

  Widget insertShowMapControls(Function localSetState) {
    return SizedBox(
      width: 350,
      child: CheckboxListTile(
        title: Text('Show map controls'),
        isError: false,
        tristate: false,
        value: _showMapControls,
        onChanged: (bool? value) {
          localSetState(() {
            _showMapControls = value!;
          });
        },
      ),
    );
  }

  Widget makeScreen() {
    print('(RA1A)${0}');
    //populateChapters();
    setCachedConnectedUsersList(widget.hyperbook!);
    int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
    print('(RA1B)${connectedUserIndex}&&&&${_nodeSizeHasChanged}');
    if (connectedUserIndex == null) {
      return Center(child: Text('Hyperbook map not available'));
    }
    if (currentCachedConnectedUsers[connectedUserIndex!] == null) {
      if (!_nodeSizeHasChanged) {
        currentCachedConnectedUsers[connectedUserIndex].nodeSize =
            kDefaultNodeSize;
      }
    } else {
      /* if (!_nodeSizeHasChanged) {
            currentCachedConnectedUsers[connectedUserIndex].nodeSize =
            currentCachedConnectedUsers[connectedUserIndex].nodeSize!;
      }*/
    }
    print(
        '(RA1C)${connectedUserIndex}@@@@${currentCachedConnectedUsers[connectedUserIndex].nodeSize}****${currentCachedConnectedUsers[connectedUserIndex].reference!.path}');
    return Scaffold(
      //   key: _keyScreen,

      //   body:
      //  InfinityView(
      //    shouldTranslate: _enableTranslation,
      //  translationTest: (details){
      //   //%print('(N1002)${_enableTranslation}%${details.localFocalPoint}');
      //    return  _enableTranslation;
      //   },

      body:
          /*InteractiveViewer(
      scaleEnabled: false,
      panEnabled: true,
      //constrained: false,
      transformationController: _transformationController,
      // boundaryMargin: const EdgeInsets.all(20.0),
      boundaryMargin: const EdgeInsets.all(double.infinity),
      minScale: 0.05,
      maxScale: 3.0,
      clipBehavior: Clip.none,

      child: */

          SizedBox(
        height: 500,
        width: 2000,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            CustomPaint(
              size: const Size(double.infinity, double.infinity),
              painter: CurvedPainter(
                  //  links: links,//links.map((item) => item.offset!).toList(),
                  ),
            ),
            ..._buildItems(),
            Positioned(
              left: 0,
              top: 0,
              child: insertArrowPad(setState),
            ),
            Positioned(
              left: 0,
              top: 0,
              child: widget.isIntroductionMap!
                  ? Container()
                  : SizedBox(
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
                            //%print('(D10-1)');
                            showDialog<ChaptersRecord>(
                              context: context,
                              builder: (context) {
                                bool chapterCreateRequested = false;
                                return StatefulBuilder(
                                    builder: (context, setState) {
                                  return AlertDialog(
                                      title: Text('Map preferences'),
                                      content: SingleChildScrollView(
                                        child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              insertShowMapControls(setState),
                                              insertNodeSizeControl(),
                                              insertRecentHighlightControl(),
                                              insertMapCancelButton(),
                                              insertMapSaveButton(),
                                            ]),
                                      ));
                                });
                              },
                            );
                          }),
                    ),
            ),
            Positioned(
              left: -50,
              top: 100,
              child: widget.isIntroductionMap!
                  ? Container(child: Text('XXX'))
                  : insertZoomControl(setState),
            )
          ],
        ),
      ),
      //   )
      //)
    );
  }

  void populateChapters(
      //   DocumentReference? parent
      ) {
    // List<ChaptersRecord> chapterList =
    //     await queryChaptersRecordOnce(parent: parent);
    // List<ReadReferencesRecord> readReferenceList = [];
    //     await queryReadReferencesRecordOnce(parent: widget.user);

    //+//%print('(C87-0)$chapterList');
    //+//%print('(C87-1)$readReferenceList');
    areChaptersLoaded = true;
    for (int i = 0; i < currentCachedChapterList.length; i++) {
      final ChaptersRecord chapter = currentCachedChapterList[i];

      final List<Color> defaultColors = <Color>[
        Colors.grey,
        Colors.lime,
        Colors.lightBlue,
        Colors.blue,
        Colors.amber,
        Colors.blueGrey,
      ];

      double x = currentCachedChapterList[i].xCoord!;
      double y = currentCachedChapterList[i].yCoord!;
      DateTime createdTime =
          currentCachedChapterList[i].createdTime ?? DateTime.now();
      DateTime modifiedTime =
          currentCachedChapterList[i].modifiedTime ?? DateTime.now();
      final String title = currentCachedChapterList[i].title!;
      final DocumentReference chapterRef =
          currentCachedChapterList[i].reference!;
      final String body = currentCachedChapterList[i].body!;
      Color color = Colors.grey;
      // final bool isStartChapter = currentCachedChapterList[i].isStartChapter!;
      String chapterSymbol = ' ';
      // chapterSymbol = currentCachedChapterList[i].chapterSymbol!;
      int state = 0;
      DocumentReference? readReference;
      print(
          '(D69-40)${currentCachedReadReferenceList.length}****${currentCachedChapterList!.length}');

      for (int j = 0; j < currentCachedReadReferenceList.length; j++) {
        if (currentUser!.userLevel == kUserLevelNotLoggedIn) {
          double? xCoord = globalSharedPrefs!.getDouble(
                  currentCachedReadReferenceList[j].reference!.path! +
                      '.' +
                      kConectedUserXCoordPrefLabel) ??
              currentCachedReadReferenceList[j].xCoord;
          if (xCoord != null) {
            currentCachedReadReferenceList[j].xCoord = xCoord;
          }
          double? yCoord = globalSharedPrefs!.getDouble(
                  currentCachedReadReferenceList[j].reference!.path! +
                      '.' +
                      kConectedUserYCoordPrefLabel) ??
              currentCachedReadReferenceList[j].yCoord;
          if (yCoord != null) {
            currentCachedReadReferenceList[j].yCoord = yCoord;
          }
          int? readStateIndex = globalSharedPrefs!.getInt(
                  currentCachedReadReferenceList[j].reference!.path! +
                      '.' +
                      kConectedUserReadStateIndexPrefLabel) ??
              currentCachedReadReferenceList[j].readStateIndex;
          if (readStateIndex != null) {
            currentCachedReadReferenceList[j].readStateIndex = readStateIndex;
          }
          print(
              '(PR1)${j}****${xCoord}!!!!${yCoord}????${currentCachedReadReferenceList[j].reference!.path}++++${readStateIndex}');
        }

        print(
            '(D69-30)${currentCachedReadReferenceList[j].chapter!.path}*${chapter.reference!.path}<<<<${currentCachedReadReferenceList[j].readStateIndex}%%%%${currentUser!.reference!.path}');
        if (currentCachedReadReferenceList[j].chapter!.path ==
            chapter.reference!.path) {
          readReference = currentCachedReadReferenceList[j].reference;
          state = currentCachedReadReferenceList[j].readStateIndex!;
          x = currentCachedReadReferenceList[j].xCoord!;
          y = currentCachedReadReferenceList[j].yCoord!;
          //<<<>>>>
          if ((FFAppState().chosenColors == null) ||
              (FFAppState().chosenColors.isEmpty)) {
            FFAppState().chosenColors = List.from(defaultColors);
          }
          color = FFAppState().chosenColors[state];
          print(
              '(D69-1)$state*$j£$color****${x}&&&&${y}||||${state}^^^^${color}');
          break;
        }
      }

      bool isStartChapter =
          (thisHyperbook!.startChapter!.path == chapterRef.path);
      print('(PR3)${chapterRef.path}');
      int? connectedUserIndex = getCurrentConnectedUserIndex(widget.hyperbook!);
      print('(PR4)${connectedUserIndex}@@@@${currentCachedConnectedUsers}');
      double actualNodeSize =
          currentCachedConnectedUsers[connectedUserIndex!].nodeSize!;
      print('(PR5)${connectedUserIndex}____${actualNodeSize}');
      items!.add(ItemModel(
        offset: Offset(x, y),
        text: title,
        chapter: chapterRef,
        body: body,
        color: color,
        chapterState: state,
        readReference: readReference,
        borderRadius: isStartChapter ? (actualNodeSize * 0.5) : 0,
        chapterSymbol: chapterSymbol,
        createdTime: createdTime,
        modifiedTime: modifiedTime,
      ));
    }
    //%print('(D43-1)${links.length}');
    links.clear();
    for (int i = 0; i < currentCachedChapterList.length; i++) {
      print('(D43-0)${i}£${currentCachedChapterList[i].reference!.path}');
      int stringPos = 0;
      final String body = currentCachedChapterList[i].body!;
      int subStartPos = 0;
      int subEndPos = 0;
      while (stringPos != -1) {
        String targetRef = '';
        subStartPos = body.indexOf('#', stringPos);
        if (subStartPos != -1) {
          subEndPos = body.indexOf('"', subStartPos);
          if (subEndPos != -1) {
            targetRef = body.substring(subStartPos + 1, subEndPos);
            for (int j = 0; j < currentCachedChapterList.length; j++) {
              print(
                  '(D43-1A)${i}%${j}£${currentCachedChapterList[j].reference!.path!.length}&&&&${targetRef.length}|${currentCachedChapterList[j].reference!.path.runtimeType}====${targetRef.characters}<<<<');
              print(
                  '(D43-1B)${currentCachedChapterList[j].reference!.path == targetRef}%%%%${(currentCachedChapterList[j].reference!.path).toString().compareTo(targetRef)}++++${currentCachedChapterList[j].reference!.path.toString() == targetRef}');
              if (currentCachedChapterList[j].reference!.path == targetRef) {
                links.add(Link(start: i, end: j));
                print('(D43-2)${links.length}');
                break;
              }
            }
            print('(D43-3)$subEndPos');
            subStartPos = subEndPos;
          }
          print('(D43-4)$subEndPos');
          if (subEndPos > 0) {
            stringPos = subEndPos;
          } else {
            stringPos = -1;
          }
          print('(D43-5)$subEndPos');
        } else {
          stringPos = -1;
        }
        print('(D43-6)$subEndPos');
      }
      print('(D43-7)$subEndPos');
    }
    print('(D43-8)${links.length}');

    return;
  }

  Function onDragStart(int index) => (double x, double y) {
        //%print('(D23-1)$x*$y?${Offset(x, y)}');
        setState(() {
          items![index] = items![index].copyWithNewOffset(Offset(x, y));
        });
      };

  @override
  Widget build(BuildContext context) {
    // populateChapters();
    print('NN91Build draw_map');

    return makeScreen();
  }

  List<Widget> _buildItems() {
    final List<Widget> res = <Widget>[];
    print('(D21)${items!.length}');
    items!.asMap().forEach((int ind, ItemModel item) {
      print('(D26)${item.text}#${item.offset}@');
      res.add(_Item(
        onDragStart: onDragStart(ind),
        offset: item.offset,
        text: item.text,
        chapterReference: item.chapter,
        body: item.body,
        color: item.color,
        hyperbook: widget.hyperbook,
        chapterState: item.chapterState,
        readReference: item.readReference,
        borderRadius: item.borderRadius,
        chapterSymbol: item.chapterSymbol,
        hyperbookTitle: widget.hyperbookTitle,
        // chapter: item.
        chapterAuthor: item.chapterAuthor,
        chapterXCoord: item.chapterXCoord,
        chapterYCoord: item.chapterYCoord,
        createdTime: item.createdTime,
        modifiedTime: item.modifiedTime,
      ));
    });
    //%print('(D22)$res%$items');
    return res;
  }
}

class _Item extends StatelessWidget {
  const _Item({
    this.offset,
    this.onDragStart,
    this.text,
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
  });

  // final double? size = 40;
  final Offset? offset;
  final Function? onDragStart;
  final String? text;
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

  _handleDrag(details) {
    // final positionScreen = _keyScreen.currentContext!.findRenderObject()!.localToGlobal(Offset.zero);

    print('(D23-0)$details£${details.globalPosition}');
    final x = details.globalPosition.dx /*+ xOffset*/;
    final y = details.globalPosition.dy - 100 /*+ yOffset*/;
    onDragStart!(x, y);
  }

  bool highlightChapter(DateTime modifiedTime) {
    int days = DateTime.now().difference(modifiedTime).inDays;
    print('(N2110)${days}#${DateTime.now()}&${modifiedTime}');
    return (days < _previousDaysToHighlight);
  }

  @override
  Widget build(BuildContext context) {
    print('(D27)$text++++${hyperbook!}%%%%${hyperbook!.path}^^^^${offset!.dy}');
    bool isRecentChangesZero = _previousDaysToHighlight == 0;
    int? connectedUserIndex = getCurrentConnectedUserIndex(hyperbook!);
    double nodeSize = kDefaultNodeSize;
    if (currentUser!.userLevel == kUserLevelNotLoggedIn) {
      double? localNodeSize = globalSharedPrefs!
          .getDouble(hyperbook!.path! + '.' + kConectedUserNodeSizePrefLabel);
      if (localNodeSize == null) {
        nodeSize = currentCachedConnectedUsers[connectedUserIndex!].nodeSize!;
      } else {
        currentCachedConnectedUsers[connectedUserIndex!].nodeSize = localNodeSize;
        nodeSize = localNodeSize;
      }
    } else {
      nodeSize = currentCachedConnectedUsers[connectedUserIndex!].nodeSize!;
    }
    return Positioned(
      left: offset!.dx - nodeSize / 2 /*+ xOffset*/,
      top: offset!.dy - nodeSize / 2 /*+ yOffset*/,
      child: GestureDetector(
          onPanStart: (details) {
            //%print('(N1000)${details}');
            _enableTranslation = false;
            _handleDrag(details);
          },
          onPanUpdate: (details) {
            //%print('(N1001)${details}%${_transformationController.value}');
            _handleDrag(details);
            _enableTranslation = true;
          },
          onDoubleTap: () async {
            print('(NN30)${FFAppState().chosenColors.toList()}');
            await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => ChapterReadWidget(
                    chapterReference: chapterReference,
                    title: text,
                    body: body,
                    hyperbook: hyperbook,
                    chapterState: chapterState,
                    readReference: readReference,
                    chosenColors: FFAppState().chosenColors.toList(),
                    hyperbookTitle: hyperbookTitle,
                    chapterAuthor: chapterAuthor,
                    chapterXCoord: chapterXCoord,
                    chapterYCoord: chapterYCoord,
                  ),
                )).then((_) {
              //%print('(D1001)');
            });
          },
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                MouseRegion(
                  cursor: SystemMouseCursors.precise,
                  child: Container(
                    width: nodeSize,
                    height: nodeSize,
                    decoration: BoxDecoration(
                      color: color,
                      border: Border.all(
                        color: Colors.black,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(borderRadius!),
                    ),
                    child: Center(
                      child: Container(
                        width: nodeSize! - 8.0,
                        height: nodeSize! - 8.0,
                        child: Text(
                          chapterSymbol!,
                          textAlign: TextAlign.center,
                        ),
                        decoration: BoxDecoration(
                          color: color,
                          border: Border.all(
                            color: isRecentChangesZero
                                ? Colors.transparent
                                : highlightChapter(
                                        modifiedTime ?? DateTime.now())
                                    ? Colors.black
                                    : Colors.transparent,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(borderRadius!),
                        ),
                      ),
                    ),
                  ),
                ),
                Text(text!),
              ])),
    );
  }
}

class CurvedPainter extends CustomPainter {
  // CurvedPainter({this.offsets});
  // final List<Offset>? offsets;
//  CurvedPainter({));
  // final List<Link>? links;

  @override
  void paint(Canvas canvas, Size size) {
    print('(XH14A)$links%');
    if (links.isNotEmpty) {
      links.asMap().forEach((int index, Link link) {
        // if (index == 0) return;
        final Offset o2 =
            items![links[index].start!].offset! /*+ Offset(xOffset, yOffset)*/;
        final Offset o1 =
            items![links[index].end!].offset! /*+ Offset(xOffset, yOffset*/;
        print('(D42)$o1*$o2&$index?$link');
        canvas.drawLine(
          o1,
          o2,
          Paint()
            ..color = Colors.black
            ..strokeWidth = 2,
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
          ..strokeWidth = 4.0;
        canvas.drawLine(const Offset(0.0, 0.0), const Offset(10.0, 5.0), paint);
        canvas.drawLine(
            const Offset(0.0, 0.0), const Offset(10.0, -5.0), paint);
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
  });

  final Offset? offset;
  final String? text;
  final DocumentReference? chapter;
  final String? body;
  final Color? color;
  final int? chapterState;
  final DocumentReference? readReference;
  final double? borderRadius;
  final String? chapterSymbol;
  final DocumentReference? chapterAuthor;
  final double? chapterXCoord;
  final double? chapterYCoord;
  final DateTime? createdTime;
  final DateTime? modifiedTime;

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
    );
  }
}
