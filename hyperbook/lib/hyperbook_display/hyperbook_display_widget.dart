import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../custom_code/widgets/toast.dart';
// import '/auth/firebase_auth/auth_util.dart';
// import '/backend/backend.dart';
//import '/backend/push_notifications/push_notifications_util.dart';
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
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:hyperbook/hyperbook_edit/hyperbook_edit_widget.dart';
export 'hyperbook_display_model.dart';
import 'dart:math';
import 'package:hyperbook/appwrite_interface.dart';
import 'package:appwrite/appwrite.dart' as appwrite;
import 'package:appwrite/models.dart' as models;

bool _iHaveRequests = false;
List<DocumentReference?> _hyperbookListRequesting = [];

class HyperbookDisplayWidget extends StatefulWidget {
  const HyperbookDisplayWidget({super.key});

  @override
  _HyperbookDisplayWidgetState createState() => _HyperbookDisplayWidgetState();
}

class _HyperbookDisplayWidgetState extends State<HyperbookDisplayWidget> {
  late HyperbookDisplayModel _model;

  TextEditingController? enteredHyperbookTitleController;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Intro? intro;
  _HyperbookDisplayWidgetState() {
    //%print('(XI3)');
    intro = Intro(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      stepCount: 9,
      maskClosable: true,
      widgetBuilder: StepWidgetBuilder.useDefaultTheme(
        texts: [
          'Click to create new hyperbook',
          'Hyperbook title',
          'Hyperbook blurb (short description)',
          'Hyperbook moderator (creator and manager(',
          'Click to edit hyperbook details',
          'Click to see hyperbook map',
          'Click for list of chapters',
          'Click to delete hyperbook',
          'Click to request access to hyperbook'
        ],
        buttonTextBuilder: (currPage, totalPage) {
          //--//////%print('(XI1)${currPage}%${totalPage}');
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
    //%print('(N703)${0}');
    super.initState();
    _model = createModel(context, () => HyperbookDisplayModel());
    enteredHyperbookTitleController = TextEditingController();
    enteredHyperbookTitleController.text = '';
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
    if (!hyperbookAppIsSubscribed) {
      subscribe();
      hyperbookAppIsSubscribed = true;
    }
  }

  void subscribe() {
    final realtime = appwrite.Realtime(client!);

    List<String> subscriptionStringList = ['databases.${databaseRef.path}.collections.${hyperbooksRef.path}.documents'];
    // for(CachedHyperbook c in cachedHyperbookList){
    //   subscriptionStringList.add('databases.${databaseRef.path}.collections.${hyperbooksRef.path}.documents.' + c.hyperbook!.reference!.path!);
    // }
    print('(NS1)${subscriptionStringList}');
    hyperbookSubscription = realtime.subscribe(subscriptionStringList);
    print(
        '(NS2)${hyperbooksRef.path}++++${hyperbookSubscription!.channels}^^^^${hyperbookSubscription!.toString()}');
    hyperbookSubscription!.stream.listen((data) async {
      print('(NS3)${data.events.length}****${data.payload.length}????${data.payload.entries}');
      // for (String x in data.events) {
      //   print('(NS4)${x}');
      // }
      String firstEvent = data.events.first;
      print('(NS4)${firstEvent}');
      for (String x in data.payload.keys) {
        print('(NS5)${x}:${data.payload[x]}');
      }
      List<String> firstEventList = firstEvent.split('.');
      String payloadOp = firstEventList.last;
      switch(payloadOp){
        case 'delete':
          for (int i = 0; i < cachedHyperbookList.length; i++) {
            print('(NS7)${cachedHyperbookList[i].hyperbook!.reference!.path}');
            if (cachedHyperbookList[i].hyperbook!.reference!.path == data.payload['\$id']) {
              print('(NS8)${data.payload['title']}');
              cachedHyperbookList.removeAt(i);
            }
          }
          break;
        case 'update':
          for (var c in cachedHyperbookList) {
            print('(N1S7)${c.hyperbook!.reference!.path}');
            if (c.hyperbook!.reference!.path == data.payload['\$id']) {
              print('(NS18)${data.payload['title']}');
              c.hyperbook = fromDatabaseHyperbookMap(docMap: data.payload);
            }
          }
          break;
        case 'create':
          print('(NS50)${data.payload}');
          HyperbooksRecord hyperbook = fromDatabaseHyperbookMap(docMap: data.payload);
          CachedHyperbook cachedH = CachedHyperbook(hyperbook, null, [], []);
          cachedHyperbookList.add(cachedH);
          print('(NS51)${cachedHyperbookList}++++${cachedHyperbookList.last.hyperbook!.title}');
          break;
        default:
          print('(N199)${payloadOp}');
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _model.dispose();
    // hyperbookDisplayscrollController!.dispose();
    print('(N6000)${hyperbookSubscription!.channels}');
    if (hyperbookAppIsSubscribed) {
      hyperbookSubscription!.close();
      hyperbookAppIsSubscribed = false;
    }
    super.dispose();
  }

  /*Future<void> getPushPermission() async {
    await FirebaseMessaging.instance.requestPermission();
  }
*/
  @override
  Widget build(BuildContext context) {
    print('(N702)${cachedHyperbookList}');
    context.watch<FFAppState>();
    // getPushPermission();
/*    List<HyperbooksRecord> visiibleHyperbookList = [];
    for (HyperbooksRecord hyperbook in hyperbookList) {
      if (isHyperbookVisible(currentUserReference, hyperbook)) {
        visiibleHyperbookList.add(hyperbook);
      }
    }
*/
    String requestedRole = '';
    void showRoleRequestDialog(
        HyperbooksRecord listViewHyperbooksRecord, String currentRole) async {
      requestedRole = currentRole;
      print('(N4100)${requestedRole}');
      await showDialog<bool>(
          context: context,
          builder: (BuildContext alertDialogContext) {
            print('(N4101)${requestedRole}');
            return AlertDialog(
                title: const Text('Request role for this hyperbook'),
                content: DropdownButton<String>(
                  key: ValueKey(widget),
                  value: requestedRole,
                  hint: const Text('Please select hyperbook role'),
                  items: kRoleList.map<DropdownMenuItem<String>>((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                      ),
                    );
                  }).toList(),
                  elevation: 2,
                  onChanged: (String? value) {
                    setState(() {
                      requestedRole = value!;
                    });

                    //%print('(N4102)$chosenRole');
                  },
                  isExpanded: true,
                  focusColor: Colors.transparent,
                ),
                actions: <Widget>[
                  TextButton(
                    onPressed: () {
                      Navigator.pop(alertDialogContext, false);
                    },
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () async {
                      // UsersRecord moderator = await UsersRecord.getDocumentOnce(
                      //     listViewHyperbooksRecord.moderator!);
                      print('(N3900)${listViewHyperbooksRecord.moderator}');
                      UsersRecord moderator = await getUser(
                          document: listViewHyperbooksRecord.moderator!);
                      /*updateConnectedUsersWithRequestedRole(
                          context,
                          listViewHyperbooksRecord.reference,
                          chosenRole,
                          listViewHyperbooksRecord.title,
                          listViewHyperbooksRecord.moderator!,
                          moderator.displayName.toString());*/
                      ConnectedUsersRecord currentConnectedUser =
                          await getRelevantConnectedUsersRecord(
                        hyperbook: listViewHyperbooksRecord,
                        user: currentUser!.reference,
                        displayName: currentUser!.displayName,
                      );
                      print('(N99)${{'status': requestedRole, 'requesting': ''}}');
                      await updateDocument(
                        collection: connectedUsersRef,
                        document: currentConnectedUser.reference,
                        data: {'requesting': requestedRole},
                      );
                      Navigator.pop(alertDialogContext, true);
                    },
                    child: const Text('Confirm'),
                  ),
                ]);
          });
    }

/*
    void showReadWriteDialogs(HyperbooksRecord listViewHyperbooksRecord) async {
      bool confirmDialogResponse = await showDialog<bool>(
            context: context,
            builder: (BuildContext alertDialogContext) {
              return AlertDialog(
                title: const Text('Request Read or Write Approval?'),
                content: const Text('Request moderator to approve access'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext, false),
                    child: const Text('Write'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext, true),
                    child: const Text('Read'),
                  ),
                ],
              );
            },
          ) ??
          false;
      if (confirmDialogResponse) {
        confirmDialogResponse = await showDialog<bool>(
              context: context,
              builder: (BuildContext alertDialogContext) {
                return AlertDialog(
                  title: const Text('Request Read Approval'),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        updateConnectedUsersWithRequestedRole(
                            listViewHyperbooksRecord.reference, chosenRole);
                        toast(context, 'Request ${chosenRole} role for hyperbook ${listViewHyperbooksRecord.title} made to moderator', ToastKind.success);
                        Navigator.pop(alertDialogContext, true);
                      },
                      child: const Text('Confirm'),
                    ),
                  ],
                );
              },
            ) ??
            false;
        if (confirmDialogResponse) {
          await updateConnectedUsers(
            listViewHyperbooksRecord.reference,
            true,
          );
        }
      } else {
        confirmDialogResponse = await showDialog<bool>(
              context: context,
              builder: (BuildContext alertDialogContext) {
                return AlertDialog(
                  title: const Text('Requsest Write approval'),
                  content: const Text('?'),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext, true),
                      child: const Text('Confirm'),
                    ),
                  ],
                );
              },
            ) ??
            false;
        if (confirmDialogResponse) {
          await updateConnectedUsers(
            listViewHyperbooksRecord.reference,
            false,
          );
        }
      }
    }
*/
    int infoCount = 0;
    _hyperbookListRequesting.clear();
    _iHaveRequests = false;
    return Title(
        title: 'hyperbook_display',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: Scaffold(
            key: scaffoldKey,
            backgroundColor: const Color(0xFFF5F5F5),
            appBar: AppBar(
              leading: BackButton(color: Colors.white),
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
                _iHaveRequests
                    ? Container(
                        width: 300,
                        child: Row(
                          children: [
                            kIconRequestsOutstandingRed,
                            Text('Requests outstanding',
                                style: TextStyle(color: Colors.white))
                          ],
                        ),
                      )
                    : Container(),
                InkWell(
                  onTap: () async {
                    intro!.start(context);
                    //%print('(XI5)');
                  },
                  child: kIconInfoStartWhite,
                ),
              ],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              child: Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: MediaQuery.sizeOf(context).height - 110,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
                child: SingleChildScrollView(
                  controller: hyperbookDisplayscrollController,
                  physics: ScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      /*£AuthUserStreamWidget(
                        builder: (BuildContext context) => SizedBox(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 20.0,
                          child: custom_widgets.Permissions(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 20.0,
                            currentColorsIntsFromDatabase: currentUserDocument
                                    ?.chapterColorsInts
                                    .toList() ??
                                <int>[],
                          ),
                        ),
                      ),*/
                      Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 30.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Container(),
                            FFButtonWidget(
                              key: intro!.keys[0],
                              tooltipMessage: 'Click to create o new hyperbook',
                              onPressed: () async {
                                final bool confirmDialogResponse =
                                    await showDialog<bool>(
                                          context: context,
                                          builder: (BuildContext
                                              alertDialogContext) {
                                            return AlertDialog(
                                              title: const Text(
                                                  'Create new hyperbook'),
                                              content: TextFormField(
                                                // key: intro!.keys[0],
                                                onChanged: (text) {
                                                  print('(N2020)${text}');
                                                },
                                                controller:
                                                    enteredHyperbookTitleController,
                                                decoration: InputDecoration(
                                                  labelText: 'Hyperbook title',
                                                  labelStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily: 'Rubik',
                                                            color: const Color(
                                                                0xFF95A1AC),
                                                          ),
                                                  hintText: 'Title',
                                                  hintStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily: 'Rubik',
                                                            color: const Color(
                                                                0xFF95A1AC),
                                                          ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide:
                                                        const BorderSide(
                                                      color: Color(0xFFDBE2E7),
                                                      width: 2.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide:
                                                        const BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 2.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide:
                                                        const BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 2.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide:
                                                        const BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 2.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .white,
                                                  contentPadding:
                                                      const EdgeInsetsDirectional
                                                          .fromSTEB(16.0, 24.0,
                                                          0.0, 24.0),
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Rubik',
                                                          color: const Color(
                                                              0xFF2B343A),
                                                        ),
                                              ),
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
                                  /*final DocumentReference
                                      hyperbooksRecordReference =
                                      HyperbooksRecord.collection.doc();*/
                                  bool foundExisitingHyperbookTitle = false;
                                  for (CachedHyperbook c
                                      in cachedHyperbookList) {
                                    if (c.hyperbook!.title ==
                                        enteredHyperbookTitleController.text) {
                                      foundExisitingHyperbookTitle = true;
                                      break;
                                    }
                                  }
                                  if (foundExisitingHyperbookTitle) {
                                    toast(
                                        context,
                                        'Hyperbook exists, please choose alternative title',
                                        ToastKind.warning);
                                    return;
                                  }
                                  String newTitle =
                                      enteredHyperbookTitleController.text;
                                  if (newTitle == '') {
                                    newTitle = getRandomString(20);
                                  }

                                  _model.createdHyperbook =
                                      await createHyperbook(
                                    moderator: currentUser!.reference,
                                    title: newTitle,
                                    blurb: '',
                                    startChapter: DocumentReference(path: '0'),
                                    nonMemberRole: kRoleNone,
                                    moderatorDisplayName:
                                        currentUser!.displayName,
                                  );
                                  _model.createdIntroductionChapter =
                                      await createChapter(
                                    title: 'Introduction',
                                    body: '',
                                    author: currentUser!.reference,
                                    xCoord: kIntroductionChapterXCoord,
                                    yCoord: kIntroductionChapterYCoord,
                                    createdTime: DateTime.now(),
                                    modifiedTime: DateTime.now(),
                                    parent: _model.createdHyperbook!.reference,
                                          authorDisplayName: currentUser!.displayName,
                                  );
                                  await createConnectedUser(
                                    user: currentUser!.reference,
                                    status: kRoleModerator,
                                    displayName: currentUser!.displayName,
                                    requesting: '',
                                    parent: _model.createdHyperbook!.reference,
                                  );
                                  await updateDocument(
                                    collection: hyperbooksRef,
                                    document:
                                        _model.createdHyperbook!.reference,
                                    data: {
                                      'startChapter': _model
                                          .createdIntroductionChapter!
                                          .reference!
                                          .path
                                    },
                                  );
                                  print(
                                      '(N4001)${_model.createdIntroductionChapter}&&&${_model.createdHyperbook}');
                                  /*£    createReadReference(
                                    hyperbooksRecordReference,
                                    //   _model.createdIntroductionChapter!);

                                    _model
                                        .createdIntroductionChapter!.reference,
                                    _model.createdIntroductionChapter!.author,
                                    _model.createdIntroductionChapter!.xCoord,
                                    _model.createdIntroductionChapter!.yCoord,
                                  );*/
                                  // invalidateHyperbookCache();
                                }

                                setState(() {});
                                if ((_model.createdHyperbook!.nonMemberRole ==
                                        null) ||
                                    (_model.createdHyperbook!.nonMemberRole ==
                                        '')) {
                                  _model.createdHyperbook!.nonMemberRole =
                                      kRoleNone;
                                }
                                print(
                                    '(N5000)${_model.createdHyperbook!.nonMemberRole}');
                                context.pushNamed(
                                  'hyperbook_edit',
                                  queryParameters: <String, String?>{
                                    'hyperbook': serializeParam(
                                      _model.createdHyperbook!.reference,
                                      ParamType.DocumentReference,
                                    ),
                                    'hyperbookTitle': serializeParam(
                                      _model.createdHyperbook!.title,
                                      ParamType.String,
                                    ),
                                    'hyperbookBlurb': serializeParam(
                                      _model.createdHyperbook!.blurb,
                                      ParamType.String,
                                    ),
                                    /*   'hyperbookType': serializeParam(
                                      _model.createdHyperbook!.type,
                                      ParamType.int,
                                    ),*/
                                    /* 'requresReaderApproval': serializeParam(
                                      _model.createdHyperbook!
                                          .requiresReaderApproval,
                                      ParamType.String,
                                    ),*/
                                    'nonMemberRole': serializeParam(
                                      _model.createdHyperbook!.nonMemberRole,
                                      ParamType.String,
                                    ),
                                    'startChapter': serializeParam(
                                      _model.createdHyperbook!.startChapter,
                                      ParamType.DocumentReference,
                                    ),
                                    /* 'collaboratorPriviledges': serializeParam(
                                      _model.createdHyperbook!
                                          .collabratorPriviledges,
                                      ParamType.String,
                                    ),*/
                                    /*   'requiresWriterApproval': serializeParam(
                                      _model.createdHyperbook!
                                          .requiresWriterApproval,
                                      ParamType.String,
                                    ),*/
                                    'moderator': serializeParam(
                                      _model.createdHyperbook!.moderator,
                                      ParamType.DocumentReference,
                                    ),
                                  }.withoutNulls,
                                );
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
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: cachedHyperbookList.length,
                          itemBuilder:
                              (BuildContext context, int listViewIndex) {
                            final HyperbooksRecord listViewHyperbooksRecord =
                                cachedHyperbookList[listViewIndex].hyperbook!;
                            bool ifUserCanSeeHyperbook = canUserSeeHyperbook(currentUser!.reference,
                                listViewHyperbooksRecord);
                            print(
                                '(N231)${ifUserCanSeeHyperbook}@@@@${cachedHyperbookList[listViewIndex].hyperbook!.title}%%%${cachedHyperbookList.length}£££${listViewIndex}');
                            bool iHaveConnectedUser = false;
                            String? currentRole =
                                listViewHyperbooksRecord.nonMemberRole;
                            if (listViewHyperbooksRecord.moderator ==
                                currentUser!.reference) {
                              iHaveConnectedUser = true;
                            } else {
                              for (ConnectedUsersRecord c
                                  in cachedHyperbookList[listViewIndex]
                                      .connectedUserList) {
                                if (c.user == currentUser!.reference) {
                                  iHaveConnectedUser = true;
                                  currentRole = c.status;
                                  break;
                                }
                              }
                            }
                            bool iAmModerator =
                                (listViewHyperbooksRecord.moderator!.path ==
                                    currentUser!.reference!.path);
                            List<ConnectedUsersRecord> connectedUserList = [];
                            print(
                                '(N3100)${iAmModerator}====${cachedHyperbookList.length}%%%%%%${cachedHyperbookList}?????${listViewHyperbooksRecord.reference}');
                            if (iAmModerator) {
                              for (CachedHyperbook v in cachedHyperbookList) {
                                if (v.hyperbook!.reference ==
                                    listViewHyperbooksRecord.reference) {
                                  print('(N3110)${v.hyperbook!.title}');
                                  connectedUserList = v.connectedUserList!;
                                  print(
                                      '(N3120)${v.connectedUserList!.length}////${v.connectedUserList}');
                                  for (ConnectedUsersRecord c
                                      in v.connectedUserList!) {
                                    //%print(
                                    //   '(N3130)${c.status}%%%${c.requesting}¤¤¤¤${c}');
                                    if (c.requesting != '') {
                                      _iHaveRequests = true;
                                      _hyperbookListRequesting
                                          .add(v.hyperbook!.reference);
                                      break;
                                    }
                                  }
                                }
                              }
                            }

                            infoCount++;
                            if (true /*iHaveConnectedUser*/) {
                              return ifUserCanSeeHyperbook
                                  ? Material(
                                      color: Colors.transparent,
                                      elevation: 5.0,
                                      child: Container(
                                        margin: EdgeInsets.all(5),
                                        padding: EdgeInsets.all(5),
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        // height: 110.0,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5)),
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
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium,
                                                ),
                                                Text(
                                                  listViewHyperbooksRecord
                                                      .title!,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              key: infoCount == 1
                                                  ? intro!.keys[2]
                                                  : UniqueKey(),
                                              children: <Widget>[
                                                SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: Text(
                                                    'Blurb: ${listViewHyperbooksRecord.blurb}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              key: infoCount == 1
                                                  ? intro!.keys[3]
                                                  : UniqueKey(),
                                              children: <Widget>[
                                                Text(
                                                  'Moderator: ${listViewHyperbooksRecord.moderatorDisplayName}',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium,
                                                ),
                                                /*custom_widgets
                                                    .DisplayHyperbookModerator(
                                                  moderator:
                                                      listViewHyperbooksRecord
                                                          .moderator,
                                                ),*/
                                              ],
                                            ),
                                            Row(
                                              children: <Widget>[
                                                isUserTheModerator(
                                                        currentUser!.reference!,
                                                        listViewHyperbooksRecord)
                                                    ? FlutterFlowIconButton(
                                                        key: infoCount == 1
                                                            ? intro!.keys[4]
                                                            : UniqueKey(),
                                                        tooltipMessage:
                                                            'Hyperbook settings',
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderRadius: 30.0,
                                                        borderWidth: 1.0,
                                                        buttonSize: 40.0,
                                                        icon: kIconSettings,
                                                        onPressed: () async {
                                                          FFAppState()
                                                              .update(() {
                                                            FFAppState()
                                                                    .currentHyperbook =
                                                                listViewHyperbooksRecord
                                                                    .reference;
                                                          });
                                                          //%print(
                                                          //    '(N62)$listViewHyperbooksRecord');
                                                          await loadCachedChaptersReadReferencesCachedHyperbookIndex(
                                                              hyperbook: listViewHyperbooksRecord!.reference,
                                                              user: currentUser
                                                          );
                                                          context.pushNamed(
                                                            'hyperbook_edit',
                                                            queryParameters:
                                                                <String,
                                                                    String?>{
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
                                                                ParamType
                                                                    .String,
                                                              ),
                                                              'hyperbookBlurb':
                                                                  serializeParam(
                                                                listViewHyperbooksRecord
                                                                    .blurb,
                                                                ParamType
                                                                    .String,
                                                              ),
                                                              'nonMemberRole':
                                                                  serializeParam(
                                                                listViewHyperbooksRecord
                                                                    .nonMemberRole,
                                                                ParamType
                                                                    .String,
                                                              ),
                                                              'startChapter':
                                                                  serializeParam(
                                                                listViewHyperbooksRecord
                                                                    .startChapter,
                                                                ParamType
                                                                    .DocumentReference,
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
                                                        currentUser!.reference,
                                                        listViewHyperbooksRecord)
                                                    ? FlutterFlowIconButton(
                                                        key: infoCount == 1
                                                            ? intro!.keys[5]
                                                            : UniqueKey(),
                                                        tooltipMessage:
                                                            'Go to hyperbook map',
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderRadius: 0.0,
                                                        borderWidth: 1.0,
                                                        buttonSize: 40.0,
                                                        icon: kIconHyperbookMap,
                                                        onPressed: () async {
                                                          FFAppState()
                                                              .update(() {
                                                            FFAppState()
                                                                    .currentHyperbook =
                                                                listViewHyperbooksRecord
                                                                    .reference;
                                                          });
                                                          /*£await createMissingReadReferences(
                                                              listViewHyperbooksRecord,
                                                              false,
                                                              false);*/
                                                          await loadCachedChaptersReadReferencesCachedHyperbookIndex(
                                                              hyperbook: listViewHyperbooksRecord!.reference,
                                                              user: currentUser
                                                          );
                                                          context.pushNamed(
                                                            'map_display',
                                                            queryParameters:
                                                                <String,
                                                                    String?>{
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
                                                                ParamType
                                                                    .String,
                                                              ),

                                                                  'startChapter':
                                                                  serializeParam(
                                                                    listViewHyperbooksRecord
                                                                        .startChapter,
                                                                    ParamType
                                                                        .DocumentReference,
                                                                  ),

                                                            }.withoutNulls,
                                                          );
                                                        },
                                                      )
                                                    : Container(),
                                                canUserReadHyperbook(
                                                        currentUser!.reference,
                                                        listViewHyperbooksRecord)
                                                    ? FlutterFlowIconButton(
                                                        key: infoCount == 1
                                                            ? intro!.keys[6]
                                                            : UniqueKey(),
                                                        tooltipMessage:
                                                            'Go to list of chapters of this hyperbook',
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderRadius: 0.0,
                                                        borderWidth: 1.0,
                                                        buttonSize: 40.0,
                                                        icon: kIconList,
                                                        onPressed: () async {
                                                          FFAppState()
                                                              .update(() {
                                                            FFAppState()
                                                                    .currentHyperbook =
                                                                listViewHyperbooksRecord
                                                                    .reference;
                                                          });
                                                          /*£      await createMissingReadReferences(
                                                              listViewHyperbooksRecord,
                                                              false,
                                                              false);*/
                                                          await loadCachedChaptersReadReferencesCachedHyperbookIndex(
                                                              hyperbook: listViewHyperbooksRecord!.reference,
                                                              user: currentUser
                                                          );
                                                          context.pushNamed(
                                                            'chapter_display',
                                                            queryParameters:
                                                                <String,
                                                                    String?>{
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
                                                                ParamType
                                                                    .String,
                                                                  ),
                                                                    'authorDisplayName':
                                                                    serializeParam(
                                                                    listViewHyperbooksRecord.moderatorDisplayName,
                                                                    ParamType
                                                                        .String,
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
                                                        tooltipMessage:
                                                            'Delete this hyperbook',
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderRadius: 0.0,
                                                        borderWidth: 1.0,
                                                        buttonSize: 40.0,
                                                        icon: kIconDelete,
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
                                                            List<DocumentReference>
                                                                chapterList =
                                                                [];
                                                            List<DocumentReference>
                                                                conectedUserList =
                                                                [];
                                                            (
                                                              chapterList,
                                                              conectedUserList
                                                            ) = getCachedChapterListConnectedUserListFromHyperbook(
                                                                hyperbook:
                                                                    listViewHyperbooksRecord
                                                                        .reference!);
                                                            print(
                                                                '(ND2)${listViewHyperbooksRecord.title}++++${chapterList.length}****${conectedUserList.length}');
                                                            for (DocumentReference c
                                                                in chapterList) {
                                                              await deleteDocument(
                                                                  collection:
                                                                      chaptersRef,
                                                                  document: c);
                                                            }
                                                            for (DocumentReference c
                                                                in conectedUserList) {
                                                              await deleteDocument(
                                                                  collection:
                                                                      connectedUsersRef,
                                                                  document: c);
                                                            }

                                                            await deleteDocument(
                                                                collection:
                                                                    hyperbooksRef,
                                                                document:
                                                                    listViewHyperbooksRecord
                                                                        .reference!);

                                                            toast(
                                                                context,
                                                                'Hyperbook deleted',
                                                                ToastKind
                                                                    .success);
                                                            invalidateHyperbookCache();
                                                          }
                                                        },
                                                      )
                                                    : Container(),
                                                (_iHaveRequests &&
                                                        (_hyperbookListRequesting
                                                            .contains(
                                                                listViewHyperbooksRecord
                                                                    .reference)))
                                                    ? FlutterFlowIconButton(
                                                        //  key: infoCount == 1
                                                        //      ? intro!.keys[7]
                                                        //      : UniqueKey(),
                                                        tooltipMessage:
                                                            'Requests outstanding',
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderRadius: 0.0,
                                                        borderWidth: 1.0,
                                                        buttonSize: 40.0,
                                                        icon:
                                                            kIconRequestsOutstandingRed,
                                                        onPressed: () async {
                                                          await Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (BuildContext
                                                                        context) =>
                                                                    HyperbookEditWidget(
                                                                  hyperbook:
                                                                      listViewHyperbooksRecord
                                                                          .reference,
                                                                  hyperbookTitle:
                                                                      listViewHyperbooksRecord
                                                                          .title,
                                                                  hyperbookBlurb:
                                                                      listViewHyperbooksRecord
                                                                          .blurb,
                                                                  /*                                        hyperbookTypeNumber:
                                                                      listViewHyperbooksRecord
                                                                          .type,*/
                                                                  startChapter:
                                                                      listViewHyperbooksRecord
                                                                          .startChapter,
                                                                  moderator:
                                                                      listViewHyperbooksRecord
                                                                          .moderator,
                                                                  nonMemberRole:
                                                                      listViewHyperbooksRecord
                                                                          .nonMemberRole,
                                                                ),
                                                              ));
                                                        },
                                                      )
                                                    : Container(),
                                                canUserRequestHyperbook(
                                                        currentUser!.reference,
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
                                                        icon: kIconRequest,
                                                        onPressed: () async {
                                                          //  showReadWriteDialogs(listViewHyperbooksRecord);
                                                          print(
                                                              '(N41XX)${currentRole}');
                                                          showRoleRequestDialog(
                                                              listViewHyperbooksRecord,
                                                              currentRole!);
                                                        },
                                                      )
                                                    : Container(),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : Container();
                              //  } else {
                              //    return Container();
                              //  }
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )));
  }
}
