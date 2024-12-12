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
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '../../backend/firebase_storage/storage.dart';
import 'permissions.dart';

export '/chapter_edit/chapter_edit_model.dart';

class HtmlEditorClass extends StatefulWidget {
  const HtmlEditorClass({
    super.key,
    this.width,
    this.height,
    this.title,
    this.chapter,
    this.body,
    // this.hyperbook,
  });

  final double? width;
  final double? height;
  final String? title;
  final DocumentReference? chapter;
  final String? body;
  // final DocumentReference? hyperbook;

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

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChapterEditModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  Future<void> getOutput() async {
    output = await controller.getText();
  }

  Widget insertImageButton() {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 0, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TextButton(
            style: TextButton.styleFrom(
                backgroundColor: FlutterFlowTheme.of(context).primaryColor),
            //   FFButtonWidget(
            onPressed: () async {
              const selectedMedia = null;
              //  selectedMedia = await selectMediaWithSourceBottomSheet(
              // context: context,
              // allowPhoto: true,
              // );
              if (selectedMedia != null
                  //&&
                  // selectedMedia.every(
                  // (m) => validateFileFormat(m.storagePath, context))
                  ) {
                //  setState(() => isMediaUploading = true);
                final List<String> downloadUrls = <String>[];
                try {
                  // showUploadMessage(
                  // context,
                  // 'Uploading file...',
                  // showLoading: true,
                  // );
                  // downloadUrls = (await Future.wait(
                  // selectedMedia.map(
                  // (m) async => await uploadData(m.storagePath, m.bytes),
                  // ),
                  // ))
                  // .where((u) => u != null)
                  // .map((u) => u!)
                  // .toList();
                } finally {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  isMediaUploading = false;
                }
                if (downloadUrls.length == selectedMedia.length) {
                  setState(() => uploadedFileUrl = downloadUrls.first);
                  // showUploadMessage(context, 'Success!');
                } else {
                  setState(() {});
                  // showUploadMessage(context, 'Failed to upload media');
                  return;
                }
              }

              final Map<String, dynamic> usersUpdateData = createUsersRecordData(
                photoUrl: uploadedFileUrl,
              );
              //  await currentUserReference!.update(usersUpdateData);
              print('(D700)$uploadedFileUrl');
              controller.insertNetworkImage(uploadedFileUrl, filename: 'IMAGE');
            },
            child: const Text(
              'Insert Image',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  TextEditingController titleController = TextEditingController();
  TextEditingController linkController = TextEditingController();

  Widget textInputField(
      String label, String hint, TextEditingController controller) {
    print('(D20)$label');
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: FlutterFlowTheme.of(context).bodyText1.override(
              fontFamily: 'Overpass',
              color: const Color(0xFF95A1AC),
            ),
        hintText: hint,
        hintStyle: FlutterFlowTheme.of(context).bodyText1.override(
              fontFamily: 'Overpass',
              color: const Color(0xFF95A1AC),
            ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFFDBE2E7),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFFDBE2E7),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0x00000000),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0x00000000),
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

  @override
  Widget build(BuildContext context) {
    print('(D1)');
    titleController.text = widget.title!;

    return GestureDetector(
        onTap: () {
          print('(D2)');
          if (!kIsWeb) {
            controller.clearFocus();
          }
        },
        child: Container(
            //   child: SingleChildScrollView(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
              const SizedBox(height: 10),
              SizedBox(
                height: 40,
                child: Row(children: <Widget>[
                  Expanded(
                    flex: 8,
                    child: textInputField(
                        'Title', 'Chapter title...', titleController),
                  ),
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.blueGrey),
                      onPressed: () async {
                        FFAppState().currentBody = await controller.getText();
                        FFAppState().currentChapterTitle = titleController.text;
                        final Map<String, dynamic> chaptersCreateData = createChaptersRecordData(
                          title: FFAppState().currentChapterTitle,
                          body: FFAppState().currentBody,
                        );
                        print('(D501-1)${FFAppState().currentChapter}');
                        // print('(D501)${widget.chapter}');
                        // DocumentReference c = widget.chapter!;
                        // String cs = c.path;
                        // DocumentReference h = widget.hyperbook!;
                        // String hs = h.path;
                        // String hcs = '/' + hs + '/' + cs;
                        // print('(D507)${widget.chapter!.path}£${widget.chapter!.id}*${widget.chapter!.parent}');
                        // print('(D508)${c}£${cs}*${h}@${hs}!${hcs}');
                        // DocumentReference hc = ChaptersRecord.(hcs);
                        // print('(D509)${hc}');
                        final Map<String, dynamic> chaptersUpdateData = createChaptersRecordData(
                          title: FFAppState().currentChapterTitle,
                          body: FFAppState().currentBody,
                        );
                        print('(D720)$chaptersUpdateData');
                        await FFAppState()
                            .currentChapter!
                            .update(chaptersUpdateData);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Chapter saved',
                              // style:
                              // FlutterFlowTheme.of(context)
                              //     .bodyText1.override(
                              //   color: Colors.white,
                              // ),
                            ),
                            // backgroundColor:
                            // FlutterFlowTheme.of(context)
                            //     .cerise,
                            // action: SnackBarAction(
                            //   label: 'OK',
                            //   textColor: Color(0x00000000),
                            //   onPressed: () async {
                            //     context.pop();
                            //   },
                            // ),
                          ),
                        );
                      },
                      child:
                          const Text('Save', style: TextStyle(color: Colors.white)),
                    ),
                  )
                ]),
              ),
              // Expanded(  child:
              HtmlEditor(
                controller: controller,
                htmlEditorOptions: HtmlEditorOptions(
                  hint: 'Your text here...',
                  shouldEnsureVisible: true,
                  initialText: widget.body,
                  darkMode: false,
                  spellCheck: true,
                ),
                htmlToolbarOptions: HtmlToolbarOptions(
                  onButtonPressed:
                      (ButtonType type, bool? status, Function? updateStatus) {
                    return true;
                  },
                  onDropdownChanged: (DropdownType type, dynamic changed,
                      Function(dynamic)? updateSelectedItem) {
                    print(
                        "dropdown '${describeEnum(type)}' changed to $changed");
                    return true;
                  },
                  mediaLinkInsertInterceptor:
                      (String url, InsertFileType type) {
                    print('(D712)$url');
                    return true;
                  },
                  // mediaUploadInterceptor:
                  //     (PlatformFile file, InsertFileType type) async {
                  //   print(file.name); //filename
                  //   print(file.size); //size in bytes
                  //   print(file.extension); //file extension (eg jpeg or mp4)
                  //   return true;
                  // },

                  mediaUploadInterceptor:
                      (PlatformFile file, InsertFileType type) async {
                    print('(D710)$file&%$type');
                    if (type == InsertFileType.image) {
                      final String base64Data = base64.encode(file.bytes!);
                      final String base64Image =
                          '''<img src="data:image/${file.extension};base64,$base64Data" data-filename="${file.name}" width="50"/>''';
                      controller.insertHtml(base64Image);
                      print('(D711)$base64Image');
                    }
                    return false;
                  },
                ),
                otherOptions: OtherOptions(
                  height: MediaQuery.of(context).size.height * 0.6,
                ),
                callbacks: Callbacks(onBeforeCommand: (String? currentHtml) {
                  print('html before change is $currentHtml');
                }, onChangeContent: (String? changed) {
                  print('content changed to $changed');
                }, onChangeCodeview: (String? changed) {
                  print('code changed to $changed');
                }, onChangeSelection: (EditorSettings settings) {
                  print('parent element is ${settings.parentElement}');
                  print('font name is ${settings.fontName}');
                }, onDialogShown: () {
                  print('dialog shown');
                }, onEnter: () {
                  print('enter/return pressed');
                }, onFocus: () {
                  print('editor focused');
                }, onBlur: () {
                  print('editor unfocused');
                }, onBlurCodeview: () {
                  print('codeview either focused or unfocused');
                }, onInit: () {
                  print('init');
                },
                    //this is commented because it overrides the default Summernote handlers
                    /*onImageLinkInsert: (String? url) {
                    print(url ?? "unknown url");
                  },
                  onImageUpload: (FileUpload file) async {
                    print(file.name);
                    print(file.size);
                    print(file.type);
                    print(file.base64);
                  },*/
                    onImageUploadError: (FileUpload? file, String? base64Str,
                        UploadError error) {
                  print('(D713)${describeEnum(error)}');
                  print(base64Str ?? '');
                  if (file != null) {
                    print(file.name);
                    print(file.size);
                    print(file.type);
                  }
                }, onKeyDown: (int? keyCode) {
                  print('$keyCode key downed');
                  print(
                      'current character count: ${controller.characterCount}');
                }, onKeyUp: (int? keyCode) {
                  print('$keyCode key released');
                }, onMouseDown: () {
                  print('mouse downed');
                }, onMouseUp: () {
                  print('mouse released');
                }, onNavigationRequestMobile: (String url) {
                  print(url);
                  return NavigationActionPolicy.ALLOW;
                }, onPaste: () {
                  print('pasted into editor');
                }, onScroll: () {
                  print('editor scrolled');
                }),
                plugins: <Plugins>[
                  SummernoteAtMention(
                      getSuggestionsMobile: (String value) {
                        final List<String> mentions = <String>['test1', 'test2', 'test3'];
                        return mentions
                            .where((String element) => element.contains(value))
                            .toList();
                      },
                      mentionsWeb: <String>['test1', 'test2', 'test3'],
                      onSelect: (String value) {
                        print(value);
                      }),
                ],
              ),
              //        ),
              Padding(
                padding: const EdgeInsets.all(1.0),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor: Colors.blueGrey),
                        onPressed: () {
                          controller.undo();
                        },
                        child:
                            const Text('Undo', style: TextStyle(color: Colors.white)),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor: Colors.blueGrey),
                        onPressed: () {
                          controller.clear();
                        },
                        child: const Text('Reset',
                            style: TextStyle(color: Colors.white)),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor:
                                FlutterFlowTheme.of(context).primaryColor),
                        onPressed: () {
                          controller.redo();
                        },
                        child: const Text(
                          'Redo',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor:
                                FlutterFlowTheme.of(context).primaryColor),
                        onPressed: () {
                          controller.disable();
                        },
                        child: const Text('Disable',
                            style: TextStyle(color: Colors.white)),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor:
                                FlutterFlowTheme.of(context).primaryColor),
                        onPressed: () async {
                          controller.enable();
                        },
                        child: const Text(
                          'Enable',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),

                      /*      TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: FlutterFlowTheme.of(context).primaryColor),
                onPressed: () {
                  controller.insertNetworkImage(
                      'https://www.google.com/images/branding/googlelogo/2x/googlelogo_color_92x30dp.png',
                      filename: 'Google network image');
                },
                child: Text(
                  'Insert network image',
                  style: TextStyle(color: Colors.white),
                ),
              ), */

                      FFButtonWidget(
                        onPressed: () async {
                          final List<SelectedFile>? selectedMedia =
                              await selectMediaWithSourceBottomSheet(
                            context: context,
                            allowPhoto: true,
                          );
                          if (selectedMedia != null &&
                              selectedMedia.every((SelectedFile m) =>
                                  validateFileFormat(m.storagePath, context))) {
                            setState(() => _model.isDataUploading = true);
                            List<FFUploadedFile> selectedUploadedFiles = <FFUploadedFile>[];

                            List<String> downloadUrls = <String>[];
                            try {
                              selectedUploadedFiles = selectedMedia
                                  .map((SelectedFile m) => FFUploadedFile(
                                        name: m.storagePath.split('/').last,
                                        bytes: m.bytes,
                                        height: m.dimensions?.height,
                                        width: m.dimensions?.width,
                                        blurHash: m.blurHash,
                                      ))
                                  .toList();

                              downloadUrls = (await Future.wait(
                                selectedMedia.map(
                                  (SelectedFile m) async =>
                                      uploadData(m.storagePath, m.bytes),
                                ),
                              ))
                                  .where((String? u) => u != null)
                                  .map((String? u) => u!)
                                  .toList();
                            } finally {
                              _model.isDataUploading = false;
                            }
                            if (selectedUploadedFiles.length ==
                                    selectedMedia.length &&
                                downloadUrls.length == selectedMedia.length) {
                              setState(() {
                                _model.uploadedLocalFile =
                                    selectedUploadedFiles.first;
                                _model.uploadedFileUrl = downloadUrls.first;
                                controller
                                    .insertNetworkImage(downloadUrls.first);
                              });
                            } else {
                              setState(() {});
                              return;
                            }
                          }
                        },
                        text: 'Insert photo<>',
                        options: FFButtonOptions(
                          height: 40,
                          padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
                          iconPadding:
                              const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                          color: FlutterFlowTheme.of(context).primary,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    fontFamily: 'Rubik',
                                    color: Colors.white,
                                  ),
                          elevation: 3,
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ]),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                child: Form(
                  key: formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Row(
                    children: <Widget>[
                      Expanded(
                          flex: 5,
                          child: textInputField(
                              'Link caption',
                              'If blank, the chapter title will be used',
                              linkController)),
                      Expanded(
                        flex: 5,
                        child: DropdownButton<ChaptersRecord>(
                          value: chapterToLinkTo,
                          hint: const Text('Please select chapter'),
                          items: chapterList
                              .map<DropdownMenuItem<ChaptersRecord>>(
                                  (ChaptersRecord item) {
                            return DropdownMenuItem<ChaptersRecord>(
                              value: item,
                              child: Text(
                                item.title,
                                // style: FlutterFlowTheme.bodyText1,
                              ),
                            );
                          }).toList(),
                          elevation: 2,
                          onChanged: (ChaptersRecord? value) {
                            setState(() {
                              chapterToLinkTo = value;
                            });

                            // widget.onChanged(value);
                          },
                          //icon: widget.icon,
                          isExpanded: true,
                          //dropdownColor: widget.fillColor,
                          focusColor: Colors.red,
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor:
                                  FlutterFlowTheme.of(context).primaryColor),
                          onPressed: () async {
                            //print(
                            //  '(D29-3)${chapterToLinkTo.ffRef!.path}+${chapterToLinkTo.title}');
                            String linkText = linkController.text;
                            if (linkController.text == '') {
                              linkText = chapterToLinkTo!.title;
                            }
                            controller.insertHtml(before +
                                chapterToLinkTo!.reference.path +
                                middle +
                                linkText +
                                after);
                          },
                          child: const Text(
                            'Insert Link',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      insertImageButton(),
                    ],
                  ),
                ),
              ),
            ])
            //   )
            ));
  }
}
