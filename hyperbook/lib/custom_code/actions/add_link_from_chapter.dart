// Automatic FlutterFlow imports
// import '/backend/backend.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!
import 'package:hyperbook/appwrite_interface.dart';

import '../widgets/permissions.dart';

Future addLinkFromChapter(
  DocumentReference? sourceChapter,
  String? sourceChapterBody,
  DocumentReference? targetChapter,
  DocumentReference? hyperbook,
) async {
  //const String before = '<br><a href="#';
  //const String after = '" target="_blank">LINK</a>';
  //<br><a href="#hyperbooks/CT3ZqDTUNj0xgTWmTqWL/chapters/K5bXnfKhWPa9s1FddmFE" target="_blank">TITLE</a>
  final String h = targetChapter!.path!;
  final String hyperlink = '$before$h$middle[LINK]$after';
  final String newBody = sourceChapterBody! + hyperlink;
  /*£final Map<String, dynamic> chaptersUpdateData = createChaptersRecordData(
    body: newBody,
  );
  await sourceChapter!.update(chaptersUpdateData);*/
}

// const String before = '<a href="#';
//    const String middle =
//      '" target="_blank"style="background-color:black;color:white;padding:2px;border:2px solid grey;border-radius:5px">';
//  const String after = '</a>';
