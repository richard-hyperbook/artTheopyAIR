// Automatic FlutterFlow imports
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:fwfh_webview/fwfh_webview.dart';

// import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';

import 'button_change_chapter_state.dart';
import 'permissions.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hyperbook/appwrite_interface.dart';
// import 'package:flutter_super_html_viewer/flutter_super_html_viewer.dart';

import 'toast.dart';


class DisplayChapterHtml extends StatefulWidget {
  const DisplayChapterHtml({
    super.key,
    this.width,
    this.height,
    this.body,
    this.hyperbook,
    this.user,
    this.chapter,
  });

  final double? width;
  final double? height;
  final String? body;
  final DocumentReference? hyperbook;
  final DocumentReference? user;
  final DocumentReference? chapter;

  @override
  _DisplayChapterHtmlState createState() => _DisplayChapterHtmlState();
}

// final FirebaseFirestore _firestore = FirebaseFirestore.instance;

class MyWidgetFactory extends WidgetFactory with WebViewFactory {
  // optional: override getter to configure how WebViews are built
  @override
  bool get webViewMediaPlaybackAlwaysAllow => true;
  @override
  String? get webViewUserAgent => 'My app';
}

const String _chars =
    'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

class _DisplayChapterHtmlState extends State<DisplayChapterHtml> {
  @override
  Widget build(BuildContext context) {
    ChaptersRecord? chapter = getChapterFromCache(widget.chapter!);
    return SingleChildScrollView(
        // child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        //GetChapters(
        //   width: 100,
        //  height: 100,
        //  hyperbook: widget.hyperbook!,
        //  user: widget.user!),
        //   Expanded(child:
        child:// HtmlContentViewer(htmlContent:  widget.body!),

        HtmlWidget(
      //widget.body!,
       chapter!.body!,
      onTapUrl: (String value) async {
      //  currentCachedChapterList = List.from(FFAppState().hyperbookcurrentCachedChapterList);
        //readReferenceList = List.from(FFAppState().userReadReferenceList);
        //%print(
        //    '(D44-0)$value');
        String correctedValue = value.replaceAll('#', '/');
        //var doc = DocumentReference()/*£_firestore.doc(correctedValue)*/;
        print(
           '(D44-1)$correctedValue');
        int chapterIndex = -1;
        if ((currentCachedChapterList != null) && (currentCachedChapterList.isNotEmpty)) {
          for (int i = 0; i < currentCachedChapterList.length; i++) {
            print('(D44-2)${i}^${currentCachedChapterList![i].reference!.path}*');
            if (value == ('#${currentCachedChapterList[i].reference!.path}')) {
              chapterIndex = i;
              break;
            }
          }
        }
       // chapterIndex = 1;
        if (chapterIndex != -1) {
          ReadReferencesRecord? readReferenceRecord = getReadReferenceFromChapter(chapter: currentCachedChapterList[chapterIndex].reference,
           user: currentUser!.reference);
          DocumentReference? readReference;
          print('(NG1)${currentCachedChapterList[chapterIndex].reference!.path}****${currentUser!.reference!.path}&&&&${readReferenceRecord!.reference!.path}');
          if(readReferenceRecord != null) readReference = readReferenceRecord.reference;
       //   if(readReferenceRecord!.readStateIndex == 0) {
            changeChapterState(
              context: context,
              chapter: currentCachedChapterList[chapterIndex].reference,
              hyperbook: widget.hyperbook,
              readReference: readReference,
              user: widget.user,
              newState: 1,
              ifExistNoChange: true,
              ifReadNewChapter: true,

            );
         // }
        } else {
          toast(context, 'This chapter has been deleted', ToastKind.warning);
        }
        return true;
      },
      factoryBuilder: () => MyWidgetFactory(),
    )


        // )
        // ])

        );
  }
}
