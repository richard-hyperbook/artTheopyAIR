// Automatic FlutterFlow imports
import 'package:flutter/material.dart';

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '../../flutter_flow/flutter_flow_icon_button.dart';
import 'button_change_chapter_state.dart';

class IconButtonChapterRead extends StatefulWidget {
  const IconButtonChapterRead({
    super.key,
    this.width,
    this.height,
    this.hyperbook,
    this.hyperbookTitle,
    this.chapter,
    this.chapterTitle,
    this.body,
    this.user,
  });

  final double? width;
  final double? height;
  final DocumentReference? hyperbook;
  final String? hyperbookTitle;
  final DocumentReference? chapter;
  final String? chapterTitle;
  final String? body;
  final DocumentReference? user;

  @override
  _IconButtonChapterReadState createState() => _IconButtonChapterReadState();
}

class _IconButtonChapterReadState extends State<IconButtonChapterRead> {
  ReadReferencesRecord? readReferenceFound;

  Widget readIconButton() {
    return FlutterFlowIconButton(
      tooltipMessage: 'Read chapter',
      borderColor: Colors.transparent,
      borderRadius: 30,
      borderWidth: 1,
      buttonSize: 40,
      icon: const Icon(
        FFIcons.keye,
        color: Color(0xD5000000),
        size: 30,
      ),
      onPressed: () async {
        print(
            '(D101-1)${widget.chapter}%${widget.chapterTitle}>$readReferenceFound');

        await changeChapterState(
          context,
          widget.chapter,
          widget.hyperbook,
          null,
          widget.user,
          1,
          true,
          true,
        );

/*

        context,
        DocumentReference? chapter,
        DocumentReference? hyperbook,
        DocumentReference? readReference,
        DocumentReference? user,
        int? newState,
        bool ifExistNoChange,
        bool ifReadNewChapter,
*/

        print(
            '(D101-4)${widget.chapter}%${widget.chapterTitle}>$readReferenceFound');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    print('(D102)${widget.chapter}%${widget.chapterTitle}');

    return readIconButton();
  }
}
