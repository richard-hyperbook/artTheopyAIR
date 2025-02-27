// Automatic FlutterFlow imports
import 'dart:convert';

import 'package:file_picker/file_picker.dart';
// import '../../flutter_flow/upload_media.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:html_editor_enhanced/html_editor.dart';

import '/backend/backend.dart';
import '/chapter_edit/chapter_edit_model.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/upload_data.dart';
import '../../backend/firebase_storage/storage.dart';
import 'permissions.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/random_data_util.dart' as random_data;

export '/chapter_edit/chapter_edit_model.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:hyperbook/backend/push_notifications/push_notifications_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_intro/flutter_intro.dart';
import 'package:hyperbook/custom_code/widgets/toast.dart';

final HtmlEditorController controller = HtmlEditorController();

class HtmlEditorClass extends StatefulWidget {
  const HtmlEditorClass({
    super.key,
    this.width,
    this.height,
    this.title,
    this.chapter,
    this.body,
    this.hyperbook,
    this.hyperbookTitle,
  });

  final double? width;
  final double? height;
  final String? title;
  final DocumentReference? chapter;
  final String? body;
  final DocumentReference? hyperbook;
  final String? hyperbookTitle;

  @override
  _HtmlEditorClassState createState() => _HtmlEditorClassState();
}

class _HtmlEditorClassState extends State<HtmlEditorClass> {
  String result = '';
  final HtmlEditorController controller = HtmlEditorController();
  String? dropDownValue;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  ChaptersRecord? chapterToLinkTo;
  bool isMediaUploading = false;
  String uploadedFileUrl = '';
  late ChapterEditModel _model;

  String? output = 'XXX';

  Intro? intro;
  _HtmlEditorClassState() {
    //%print('(XI3)');
    intro = Intro(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      stepCount: 8,
      maskClosable: true,
      widgetBuilder: StepWidgetBuilder.useDefaultTheme(
        texts: [
          '\nClick to see list of chapters',
          '\nClick to see hyperbook map',
          'Edit text of chapter',
          'Click to save chapter',
          'Click to change title of chapter',
          'Click to insert a link here to another existing chapter',
          'Click to create a new chapter and insert a link here',
          'Click to insert an image here',


        ],
        buttonTextBuilder: (currPage, totalPage) {
          //%print('(XI1)${currPage}%${totalPage}');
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
    _model = createModel(context, () => ChapterEditModel());


    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  Future<void> getOutput() async {
    output = await controller.getText();
  }

  Widget insertSaveButton() {
    return Padding(
      key: intro!.keys[3],
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
        style: TextButton.styleFrom(
            backgroundColor: FlutterFlowTheme.of(context).alternate),
        onPressed: () async {
          FFAppState().currentChapter = widget.chapter;
          FFAppState().currentBody = await controller.getText();
          FFAppState().currentChapterTitle = titleController.text;
          final Map<String, dynamic> chaptersCreateData =
              createChaptersRecordData(
            title: FFAppState().currentChapterTitle,
            body: FFAppState().currentBody,
          );
          //%print('(D501-1)${FFAppState().currentChapter}');
          final Map<String, dynamic> chaptersUpdateData =
              createChaptersRecordData(
            body: FFAppState().currentBody,
                modifiedTime: DateTime.now(),
                title: FFAppState().currentChapterTitle,
          );
          //%print('(D720A)${FFAppState().currentChapter}@${chaptersUpdateData}');

          await FFAppState().currentChapter!.update(chaptersUpdateData);
          //%print('(D720B)${<DocumentReference<Object?>>[currentUserReference!]}');
          toast(context, 'Chapter ${FFAppState().currentChapterTitle} of hyperbook ${widget.hyperbookTitle} saved', ToastKind.success);
       /*   ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Chapter saved',
              ),
            ),
          ); */
          String? token = await FirebaseMessaging.instance.getToken();
          //%print('(N401)${token}');
          // dV9wq9m2SC6NrV9Bz4P2rc:APA91bHWAukGfNCjwSrTT43G5iRw0r4QzwlhnjmglHF_Yk8r5WdeAELAp_kKpTeuZKTaM5abnbuk9WRRxsV_XqfkqC-4h5debTT916UNc7ciBpEagtdNkG4
        },
        child: Text('Save', style: TextStyle(color: FlutterFlowTheme.of(context).primaryColor)),
      ),
    );
  }

  Widget insertNewChapter() {
    return Padding(
      key: intro!.keys[6],
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
          style: TextButton.styleFrom(
              backgroundColor: FlutterFlowTheme.of(context).primaryColor),
          //   FFButtonWidget(
          onPressed: () async {
            showDialog<ChaptersRecord>(
                context: context,
                builder: (context) {
                  bool chapterCreateRequested = false;
                  return StatefulBuilder(
                    builder: (context, setState) {
                      return PointerInterceptor(
                          child: AlertDialog(
                        content: SingleChildScrollView(
                          child: Column(children: [
                            SizedBox(
                              width: 150,
                              child: textInputField(context, 'Chapter title',
                                  'Unknown', newTitleController),
                            ),
                            SizedBox(
                              width: 150,
                              child: textInputField(
                                  context,
                                  'Link caption',
                                  'If blank, the chapter title will be used',
                                  linkController),
                            ),
                          ]),
                        ),
                        title: const Text('Link to new chapter'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () async {
                              Map<String, dynamic> chaptersCreateData =
                                  createChaptersRecordData(
                                title: newTitleController.text,
                                body: '',
                                author: currentUserReference,
                                xCoord: random_data.randomDouble(10.0, 500.0),
                                yCoord: random_data.randomDouble(10.0, 1000.0),
                                chapterSymbol: ' ',
                                awaitingApproval: false,
                                isStartChapter: false,
                                    createdTime: DateTime.now(),
                                    modifiedTime: DateTime.now(),

                              );
                              DocumentReference doc = ChaptersRecord.createDoc(
                                  FFAppState().currentHyperbook!);
                              await doc.set(chaptersCreateData);
                              chapterToLinkTo =
                                  ChaptersRecord.getDocumentFromData(
                                      chaptersCreateData, doc);
                              String linkText = linkController.text;
                              if (linkController.text == '') {
                                linkText = chapterToLinkTo!.title;
                              }
                              controller.insertHtml(before +
                                  chapterToLinkTo!.reference.path +
                                  middle +
                                  linkText +
                                  after);
                              //%print('(N29)${controller.getText()}');
                              invalidateHyperbookCache();
                              context.pop();
                            },
                            child: const Text('Create Link'),
                          ),
                        ],
                      ));
                    },
                  );
                });
          },
          child: Text('Insert link to new chapter',
              style: TextStyle(color: Colors.white))),
    );
  }

  //=================================================

  Widget insertChangeTitleOLD() {
    return Padding(
      key: intro!.keys[4],
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
          style: TextButton.styleFrom(
              backgroundColor: FlutterFlowTheme.of(context).primaryColor),
          //   FFButtonWidget(
          onPressed: () async {
            showDialog<ChaptersRecord>(
                context: context,
                builder: (context) {
                  bool chapterCreateRequested = false;
                  return StatefulBuilder(
                    builder: (context, setState) {
                      return PointerInterceptor(
                          child: AlertDialog(
                        content: SingleChildScrollView(
                          child: Column(children: [
                            SizedBox(
                              width: 150,
                              child: textInputField(
                                  context,
                                  FFAppState().currentChapterTitle,
                                  FFAppState().currentChapterTitle,
                                  newTitleController),
                            ),
                            /* SizedBox(
                              width: 150,
                              child: textInputField(
                                  context,
                                  'Blurb',
                                  'If blank, the chapter title will be used',
                                  newBlurbController),
                            ),*/
                          ]),
                        ),
                        title: const Text('Change chapter title'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () async {
                              //%print('(N80)${FFAppState().currentChapter}');
                              FFAppState().currentChapterTitle =
                                  newTitleController.text;
                              final Map<String, dynamic> chaptersUpdateData =
                                  createChaptersRecordData(
                                title: newTitleController.text,
                                // blurb: newBlurbController,
                              );
                              //%print(
                                //  '(N81)${FFAppState().currentChapterTitle}%%%%%${FFAppState().currentChapter}');
                              await FFAppState()
                                  .currentChapter!
                                  .update(chaptersUpdateData);
                              toast(context, 'Chapter ${FFAppState().currentChapterTitle} of hyperbook ${widget.hyperbookTitle} saved', ToastKind.success);
                              setState((){});
                              //%print('(N33)${controller.getText()}');
                              context.pop();
                            },
                            child: const Text('Change chapter title'),
                          ),
                        ],
                      ));
                    },
                  );
                });
          },
          child: Text('Change chapter title',
              style: TextStyle(color: Colors.white))),
    );
  }

  Widget insertChangeTitle() {
    return Padding(
      key: intro!.keys[4],
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: 150,
              child: textInputField(
                  context,
                  'New chspter titile',
                  FFAppState().currentChapterTitle,
                  newTitleController),
            ),
          ),

          TextButton(
              style: TextButton.styleFrom(
                  backgroundColor: FlutterFlowTheme.of(context).primaryColor),
              //   FFButtonWidget(

                onPressed: () async {
                  //%print('(N80)${FFAppState().currentChapter}');
                  FFAppState().currentChapterTitle =
                      newTitleController.text;
                  final Map<String, dynamic> chaptersUpdateData =
                  createChaptersRecordData(
                    title: newTitleController.text,
                    // blurb: newBlurbController,
                  );
                  //%print(
                  //  '(N81)${FFAppState().currentChapterTitle}%%%%%${FFAppState().currentChapter}');
                  await FFAppState()
                      .currentChapter!
                      .update(chaptersUpdateData);
                  toast(context, 'Chapter ${FFAppState().currentChapterTitle} of hyperbook ${widget.hyperbookTitle} saved', ToastKind.success);
                  setState((){});
                  //%print('(N33)${controller.getText()}');
                  context.pop();
                },
              child: Text('Change chapter title',
                  style: TextStyle(color: Colors.white))),
        ],
      ),
    );
  }

  Widget insertChapterDropdown() {
    return Padding(
      key: intro!.keys[5],
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
          style: TextButton.styleFrom(
              backgroundColor: FlutterFlowTheme.of(context).primaryColor),
          //   FFButtonWidget(
          onPressed: () async {
            showDialog<ChaptersRecord>(
                context: context,
                builder: (context) {
                  bool chapterCreateRequested = false;
                  return StatefulBuilder(
                    builder: (context, setState) {
                      return PointerInterceptor(
                          child: AlertDialog(
                        content: SingleChildScrollView(
                          child: Column(children: [
                            SizedBox(
                              width: 150,
                              child: textInputField(
                                  context,
                                  'Link caption',
                                  'If blank, the chapter title will be used',
                                  linkController),
                            ),
                            dropdownWidget(),
                          ]),
                        ),
                        title: const Text('Link to chapter'),
                        actions: <Widget>[
                          /*  () async {
                      DocumentReference doc =
                      ChaptersRecord.createDoc(
                      FFAppState().currentHyperbook!);
                        await doc.set(createChaptersRecordData(
                          title: linkController.text,
                          body: '',
                          author: currentUserReference,
                          xCoord: random_data.randomDouble(10.0, 500.0),
                          yCoord:
                          random_data.randomDouble(10.0, 1000.0),
                          chapterSymbol: ' ',
                          awaitingApproval: false,
                          isStartChapter: false,
                        )
                        );*/

                          TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              String linkText = linkController.text;
                              if (linkController.text == '') {
                                linkText = chapterToLinkTo!.title;
                              }
                              controller.insertHtml(before +
                                  chapterToLinkTo!.reference.path +
                                  middle +
                                  linkText +
                                  after);
                              //%print('(D29-3)${controller.getText()}');
                              context.pop();
                            },
                            child: const Text('Create Link'),
                          ),
                        ],
                      ));
                    },
                  );
                });
          },
          child: Text('Insert link to chapter',
              style: TextStyle(color: Colors.white))),
    );
  }

  Widget insertImageButton() {
    return Padding(
      key: intro!.keys[7],
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
        style: TextButton.styleFrom(
            backgroundColor: FlutterFlowTheme.of(context).primaryColor),
        //   FFButtonWidget(
        onPressed: () async {
          const selectedMedia = null;
          if (selectedMedia != null) {
            final List<String> downloadUrls = <String>[];
            try {} finally {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              isMediaUploading = false;
            }
            if (downloadUrls.length == selectedMedia.length) {
              setState(() => uploadedFileUrl = downloadUrls.first);
            } else {
              setState(() {});
              return;
            }
          }

          final Map<String, dynamic> usersUpdateData = createUsersRecordData(
            photoUrl: uploadedFileUrl,
          );
          //%print('(D700)$uploadedFileUrl');
          controller.insertNetworkImage(uploadedFileUrl, filename: 'IMAGE');
        },
        child: const Text(
          'Insert Image',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  TextEditingController titleController = TextEditingController();
  TextEditingController linkController = TextEditingController();
  TextEditingController newTitleController = TextEditingController();
  TextEditingController newBlurbController = TextEditingController();

  Widget dropdownWidget() {
    List<DropdownMenuEntry<ChaptersRecord>> listOfEntries = [];
    for (var chapter in chapterList) {
      listOfEntries.add(DropdownMenuEntry(
        value: chapter,
        label: chapter.title,
      ));
    }
    return PointerInterceptor(
        child: DropdownMenu(
      inputDecorationTheme: InputDecorationTheme(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          constraints: BoxConstraints.tight(const Size.fromHeight(40)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          )),
      //key: GlobalKey(),
      dropdownMenuEntries: listOfEntries,
      onSelected: (ChaptersRecord? value) {
        setState(() {
          chapterToLinkTo = value;
        });
      },
    ));
  }

  Widget textInputField(BuildContext context, String label, String hint,
      TextEditingController controller) {
    //%print('(D20)$label');
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: FlutterFlowTheme.of(context).bodyText1.override(
              fontFamily: 'Overpass',
              color: FlutterFlowTheme.of(context).primaryColor,
            ),
        hintText: hint,
        hintStyle: FlutterFlowTheme.of(context).bodyText1.override(
              fontFamily: 'Overpass',
              color: FlutterFlowTheme.of(context).primaryColor,
            ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: FlutterFlowTheme.of(context).primaryColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: FlutterFlowTheme.of(context).primaryColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: FlutterFlowTheme.of(context).warning,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: FlutterFlowTheme.of(context).primaryColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: FlutterFlowTheme.of(context).white,
        contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 24, 0, 24),
      ),
      style: FlutterFlowTheme.of(context).bodyText1.override(
            fontFamily: 'Overpass',
            color: const Color(0xFF2B343A),
          ),
    );
  }

  Widget insertSettingsButton(){
    return FlutterFlowIconButton(
        tooltipMessage: 'Chapter settings',
        borderColor: Colors.white,
        borderRadius: 30,
        borderWidth: 1,
        buttonSize: 40,
        icon: kIconSettingsWhite,
        onPressed: () async {
          //%print('(D10-1)');
          showDialog<ChaptersRecord>(
            context: context,
            builder: (context) {
              bool chapterCreateRequested = false;
            //  return StatefulBuilder(builder: (context, setState) {
                return PointerInterceptor(
                  child:AlertDialog(
                    title: Text('Editor settings'),
                    content: SingleChildScrollView(
                      child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Divider(),
                            insertChangeTitle(),
                            Divider(),
                            insertChapterDropdown(),
                            Divider(),
                            insertNewChapter(),
                            Divider(),
                            insertImageButton(),
                          ]),
                    )));
              });
            },
          );
  }

  @override
  Widget build(BuildContext context) {
    //%print('(D1)');
    FFAppState().currentChapter = widget.chapter;
    //currentVisibleChapter = widget.chapter;
    return Title(
        title: 'chapterEdit',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
            onTap: () =>
                FocusScope.of(context).requestFocus(_model.unfocusNode),
            child: Scaffold(
              //  key: scaffoldKey,
                backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
                appBar: AppBar(
                  leading: BackButton(color: Colors.white),
                  backgroundColor: FlutterFlowTheme.of(context).primary,
                  title: Text(
                    'Edit Chapter: ' + widget.title!,
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          fontFamily: 'Rubik',
                          color: Colors.white,
                          fontSize: 22.0,
                        ),
                  ),
                  actions: <Widget>[
                    FlutterFlowIconButton(
                      key: intro!.keys[0],
                      tooltipMessage: 'Click to see list of chapters',
                      borderColor: Colors.transparent,
                      borderRadius: 30.0,
                      borderWidth: 1.0,
                      buttonSize: 60.0,
                      icon: kIconList,
                      onPressed: () async {
                        context.pushNamed(
                          'chapter_display',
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
                      tooltipMessage: 'Click to see hyperbook map',
                      borderColor: Colors.transparent,
                      borderRadius: 30.0,
                      borderWidth: 1.0,
                      buttonSize: 60.0,
                      icon: kIconHyperbookMap,
                      onPressed: () async {
                        //%print('(N1101)${widget.hyperbookTitle}');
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
                    insertSettingsButton(),
                    insertSaveButton(),
                    InkWell(
                      onTap: () async {
                        //  //%print('(XI5)${intro!.stepCount}');
                        intro!.start(context);
                      },
                      child: kIconInfoStartWhite,
                    ),

                  ],
                  centerTitle: false,
                  elevation: 2.0,
                ),
                body: SafeArea(
                    child: SingleChildScrollView(
                        child: Column(children: <Widget>[
                  Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: MediaQuery.sizeOf(context).height * 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          if (!kIsWeb) {
                            controller.clearFocus();
                          }
                        },
                        child: SingleChildScrollView(
                          child: Column(
                            key: intro!.keys[2],
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              HtmlEditor(
                                controller: controller,
                                htmlEditorOptions: HtmlEditorOptions(
                                  //hint: 'Your text here...',
                                  shouldEnsureVisible: true,
                                  initialText: widget.body,
                                  autoAdjustHeight: false,
                                ),
                                htmlToolbarOptions: HtmlToolbarOptions(
                                  toolbarPosition: ToolbarPosition.aboveEditor,
                                  //by default
                                  toolbarType: ToolbarType.nativeScrollable,
                                  //by default
                                ),
                                // otherOptions: OtherOptions(height: 550),
                                callbacks: Callbacks(
                                  onBeforeCommand: (String? currentHtml) {
                                    //%print('html before change is $currentHtml');
                                  },
                                  onChangeContent: (String? changed) {
                                    //%print('content changed to $changed');
                                  },
                                  onImageUploadError: (FileUpload? file,
                                      String? base64Str, UploadError error) {
                                    //%print(describeEnum(error));
                                    //%print(base64Str ?? '');
                                    if (file != null) {
                                      //%print(file.name);
                                      //%print(file.size);
                                      //%print(file.type);
                                    }
                                  },
                                  onNavigationRequestMobile: (String url) {
                                    //%print(url);
                                    return NavigationActionPolicy.ALLOW;
                                  },
                                ),
                              ),
                              SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Wrap(
                                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [

                                   Text('XXX')
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ))
                ])
                    )
                )
            )
        )
    );
  }
}
