// Automatic FlutterFlow imports
import 'package:flutter/material.dart';

// import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'permissions.dart';
import 'package:hyperbook/appwrite_interface.dart';

class SetIntroductionHyperbook extends StatefulWidget {
  const SetIntroductionHyperbook({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  _SetIntroductionHyperbookState createState() =>
      _SetIntroductionHyperbookState();
}

Future<List<HyperbooksRecord>> populateIntroductionHyperbook() async {
  //%print('(D831)');
  List<HyperbooksRecord> hypebookList = <HyperbooksRecord>[];
 /*£ hypebookList = await queryHyperbooksRecordOnce(
    queryBuilder: (Query<Object?> HyperbooksRecord) =>
        HyperbooksRecord.where('type', isEqualTo: kHyperbookTutorialTypeNumber),
  );*/
  if (hypebookList.isNotEmpty) {
    FFAppState().introductionHyperbook = hypebookList[0].reference;
  } else {
    FFAppState().introductionHyperbook = null;
  }
  return hypebookList;
}

class _SetIntroductionHyperbookState extends State<SetIntroductionHyperbook> {
  @override
  Widget build(BuildContext context) {
    //%print('(D830)');
    chapterList.clear();
    return FutureBuilder<void>(
        future: populateIntroductionHyperbook(),
        builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
          if (snapshot.hasData) {
            //%print('(D833)');
            return SizedBox(
                width: 100,
                height: 500,
                // color: Colors.red,
                child: Text('INTRO'),

                /*GetChapters(
                  width: MediaQuery.of(context).size.width,
                  height: 20,
                  drawMapWhenComplete: true,
                  hyperbookTitle: FFAppState().currentChapterTitle,
                  editHtmlWhenComplete: true,
                  body: 'BBBBB',
                  chapterTitle: 'CCCCC',
                  hyperbook: FFAppState().introductionHyperbook,
                  chapter: FFAppState().currentChapter,
                  isIntroductionMap: true,
                )*/);
          } else {
            return const Center(
              child: SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  color: Colors.amber,
                ),
              ),
            );
          }
        });
  }
}
