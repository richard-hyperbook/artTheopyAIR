// Automatic FlutterFlow imports
import 'package:flutter/material.dart';

// import '../../auth/firebase_auth/auth_util.dart';
// import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '../../chapter_edit/chapter_edit_widget.dart';
//import '../../auth/auth_util.dart';
import '../../flutter_flow/flutter_flow_icon_button.dart';
import '../../flutter_flow/random_data_util.dart' as random_data;
import 'permissions.dart';
import 'package:hyperbook/appwrite_interface.dart';


class ButtonCreateChapterWithLinkTitle extends StatefulWidget {
  const ButtonCreateChapterWithLinkTitle({
    super.key,
    this.width,
    this.height,
    this.hyperbook,
    this.chapter,
    this.body,
    this.icon,
    this.tooltipMessage,
    this.hyperbookTitle,
    required this.hyperbookBlurb,
  });

  final double? width;
  final double? height;
  final DocumentReference? hyperbook;
  final DocumentReference? chapter;
  final String? body;
  final Widget? icon;
  final String? tooltipMessage;
  final String? hyperbookTitle;
  final String? hyperbookBlurb;

  @override
  _ButtonCreateChapterWithLinkTitleState createState() =>
      _ButtonCreateChapterWithLinkTitleState();
}

class _ButtonCreateChapterWithLinkTitleState
    extends State<ButtonCreateChapterWithLinkTitle> {
  TextEditingController? titleController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
  }

  Future addLinkFromChapter(
    DocumentReference? sourceChapter,
    String? sourceChapterBody,
    DocumentReference? targetChapter,
    DocumentReference? hyperbook,
    String? title,
  ) async {
    //const String before = '<br><a href="#';
    //const String after = '" target="_blank">LINK</a>';
    //<br><a href="#hyperbooks/CT3ZqDTUNj0xgTWmTqWL/chapters/K5bXnfKhWPa9s1FddmFE" target="_blank">TITLE</a>
    final String h = targetChapter!.path!;
    final String currentUserDisplay = (currentUser == null) ? '' :
     (currentUser!.displayName == null) ? '' : currentUser!.displayName!;
    final String hyperlink = before + h + middle + 'Comment by ' + currentUserDisplay + ': ' + title! + after;
    final String newBody = sourceChapterBody! + hyperlink;
    /*final Map<String, dynamic> chaptersUpdateData = createChaptersRecordData(
      body: newBody,
    );
    await sourceChapter!.update(chaptersUpdateData);*/
    print('(R0)${sourceChapter!.path}++++${newBody}');
    updateDocument(
      collection: chaptersRef,
      document: sourceChapter,
      data: { 'body': newBody},
    );
  }

/*

  hTMLController.insertHtml(before +
  chapterToLinkTo!.reference!.path! +
  middle +
  linkText +
  after);
  print('(N29B)${await hTMLController.getText()}');
  await updateDocument(
  collection: chaptersRef,
  document: widget.chapter,
  data: {
  'body': await hTMLController.getText(),
  'modifiedTime': DateTime.now().toIso8601String(),
  'title': FFAppState().currentChapterTitle,
  });

*/


  Widget titleEntry() {
    return TextFormField(
      controller: titleController,
      decoration: InputDecoration(
        labelText: 'Title of new Chapter',
        labelStyle: FlutterFlowTheme.of(context).bodyText1.override(
              fontFamily: 'Rubik',
              color: const Color(0xFF95A1AC),
            ),
        hintText: 'Enter your title here...',
        hintStyle: FlutterFlowTheme.of(context).bodyText1.override(
              fontFamily: 'Rubik',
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
            fontFamily: 'Rubik',
            color: const Color(0xFF2B343A),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print('(R2)${widget.chapter!.path}++++${widget.body}');
    return FlutterFlowIconButton(
      tooltipMessage: widget.tooltipMessage,
      borderColor: Colors.white, //FlutterFlowTheme.of(context).cultured,
      borderRadius: 30,
      borderWidth: 1,
      buttonSize: 60,
      icon: widget.icon!,
      onPressed: () async {
        final bool confirmDialogResponse = await showDialog<bool>(
              context: context,
              builder: (BuildContext alertDialogContext) {
                return AlertDialog(
                  title: const Text('Add comment?'),
                  content: titleEntry(),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () async {
                        print('(N85)${titleController!.text}');
                       /* final Map<String, dynamic> chaptersCreateData =
                            createChaptersRecordData(
                          title: titleController!.text,
                          body: '',
                          xCoord: random_data.randomDouble(20, 400),
                          yCoord: random_data.randomDouble(20, 500),
                          chapterSymbol: ' ',
                          awaitingApproval: false,
                          author: currentUserReference,
                        );*/
                        //%print('(N91)${chaptersCreateData}');
                 /*       DocumentReference doc = ChaptersRecord.createDoc(
                            FFAppState().currentHyperbook!);*/
                        /*£await doc.set(chaptersCreateData);
                        ChaptersRecord chapterJustCreated =
                            ChaptersRecord.getDocumentFromData(
                                chaptersCreateData, doc);*/

                        // DocumentReference<Object?> chaptersRecordReference =
                        //    await ChaptersRecord.createDoc(widget.hyperbook!);
                        //%print('(N92)${doc}');
                        //  await chaptersRecordReference.set(chaptersCreateData);
                        //  await chaptersRecordReference.update(chaptersCreateData);
                        //  final ChaptersRecord chapterJustCreated =
                        //     ChaptersRecord.getDocumentFromData(
                        //         chaptersCreateData, chaptersRecordReference);
                        //%print('(N93)$chapterJustCreated');


                        ChaptersRecord chapterJustCreated = await createChapter(
                          title: titleController!.text,
                          body: '',
                          xCoord:  random_data.randomDouble(kMinRandomXCoord, kMaxRandomXCoord),
                          yCoord: random_data.randomDouble(kMinRandomYCoord, kMaxRandomXCoord),
                          author: currentUser!.reference,
                          createdTime: DateTime.now(),
                          modifiedTime: DateTime.now(),
                          parent: widget.hyperbook,
                          authorDisplayName: currentUser!.displayName,

                        );
                        setState(() => FFAppState().currentChapter = chapterJustCreated.reference);
                        await addLinkFromChapter(
                          widget.chapter,
                          widget.body,
                          chapterJustCreated.reference,
                          widget.hyperbook,
                          titleController!.text,
                        );
                        print('(R3)${widget.chapter!.path}++++${widget.body}');
                        //%print(
                        //  '(N94)${chapterJustCreated.title}=${chaptersCreateData}');

                        invalidateHyperbookCache();
                        await Navigator.push(
                          context,
                          PageTransition(
                            type: PageTransitionType.fade,
                            duration: const Duration(milliseconds: 300),
                            reverseDuration: const Duration(milliseconds: 300),
                            child: ChapterEditWidget(
                             chapter: chapterJustCreated.reference,
                              title: titleController!.text,
                              body: ' ',
                              hyperbook: widget.hyperbook,
                              hyperbookTitle: widget.hyperbookTitle,
                              user: currentUser!.reference,
                                authorDisplayName: currentUser!.displayName,
                              hyperbookBlurb: widget.hyperbookBlurb,
                            ),
                          ),
                        );

                        Navigator.pop(alertDialogContext, true);
                      },
                      child: const Text('Confirm'),
                    ),
                  ],
                );
              },
            ) ??
            false;

        setState(() {});
      },
    );
  }
}
